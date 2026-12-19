{
  description = "Haskell bindings to libcurl";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
    hs-bindgen.url = "github:well-typed/hs-bindgen/release-1.0.0.0";
    hs-bindgen.inputs.nixpkgs.follows = "nixpkgs";
    git-hooks.url = "github:cachix/git-hooks.nix";
    git-hooks.inputs.nixpkgs.follows = "nixpkgs";
    # Keep the rev in step with the tag in cabal.project.
    binding-combinators.url = "github:well-typed/binding-combinators/befec8a75d2d71144c45a6dd7ce8fe9b364168c7";
    binding-combinators.flake = false;
  };

  outputs =
    {
      self,
      nixpkgs,
      hs-bindgen,
      git-hooks,
      binding-combinators,
    }:
    let
      inherit (nixpkgs) lib;

      workspace = [
        "libcurl-bindings"
        "libcurl-hs"
        "libcurl-examples"
        "libcurl-low"
        "libcurl-settings"
        "libcurl-utils"
      ];
      systems = [
        "x86_64-linux"
        "aarch64-linux"
        "aarch64-darwin"
      ];
      minCurl = "8.18.0";

      withCurl =
        pick: final: prev:
        let
          inherit (final) lib;
          inherit (final.haskell.lib.compose) overrideCabal;

          picked = pick final;
          curl =
            lib.throwIfNot (lib.versionAtLeast picked.version minCurl)
              "libcurl-hs needs curl ${minCurl} or newer, not ${picked.version}"
              picked;

          # Left alone, the libcurl pkg-config dependency resolves to the
          # Haskell curl package.
          linkCurl = drv: drv.override { inherit curl; };

          generated =
            final.runCommandCC "libcurl-bindings-src"
              {
                nativeBuildInputs = with final; [
                  hs-bindgen-cli
                  hsBindgenHook
                  pkg-config
                ];
                buildInputs = [ curl ];
              }
              ''
                cp -r --no-preserve=mode ${./libcurl-bindings} $out
                cd $out && rm -rf src/Generated && bash ./generate-bindings
              '';

          # A test reads the setting keys from libcurl-settings's source.
          libcurlHsSrc = lib.fileset.toSource {
            root = ./.;
            fileset = lib.fileset.unions [
              ./libcurl-hs
              ./libcurl-settings/src/Curl/Internal/Key.hs
            ];
          };

          sources = final.haskell.lib.packageSourceOverrides (
            lib.genAttrs workspace (name: ./${name}) // { inherit binding-combinators; }
          );

          tweaks = _: hprev: {
            libcurl-bindings = overrideCabal {
              src = generated;
              configureFlags = [ "-fregenerated" ];
            } (linkCurl hprev.libcurl-bindings);
            libcurl-low = linkCurl hprev.libcurl-low;
            libcurl-hs = overrideCabal {
              src = libcurlHsSrc;
              postUnpack = "sourceRoot+=/libcurl-hs";
            } hprev.libcurl-hs;
            # The doctests need cabal's environment file, and the test suites
            # alone install nothing.
            libcurl-examples = overrideCabal {
              testTargets = [ "cookbook-library" ];
              postInstall = "mkdir -p $out";
            } hprev.libcurl-examples;
          };
        in
        {
          haskell = prev.haskell // {
            packageOverrides = lib.composeManyExtensions [
              prev.haskell.packageOverrides
              sources
              tweaks
            ];
          };
        };

      perSystem =
        system:
        let
          pkgs = import nixpkgs {
            inherit system;
            overlays = [
              self.overlays.default
              hs-bindgen.overlays.default
            ];
          };
          hp = pkgs.haskell.packages.ghc912;

          bindings = pkgs.runCommand "libcurl-bindings-match" { } ''
            diff -r ${./libcurl-bindings} ${hp.libcurl-bindings.src}
            touch $out
          '';

          pre-commit = git-hooks.lib.${system}.run {
            src = ./.;
            hooks.cabal-gild.enable = true;
            hooks.fourmolu = {
              enable = true;
              excludes = [
                "^libcurl-bindings/"
                "\\.lhs$"
              ];
            };
          };

          tools = with pkgs; [
            hs-bindgen-cli
            hsBindgenHook
            just
            nixfmt
            openssh
            perl
            pkg-config
            hp.cabal-install
            hp.haskell-language-server
          ];
          profilers = with pkgs.haskellPackages; [
            eventlog2html
            ghc-prof-flamegraph
            ghcid
            hp2pretty
            profiteur
            threadscope
          ];
        in
        {
          packages = lib.getAttrs workspace hp;
          checks = { inherit bindings pre-commit; };
          formatter = pkgs.nixfmt;
          devShells.default = hp.shellFor {
            # cabal builds binding-combinators from its repository, so this only
            # adds its dependencies.
            packages = lib.attrVals (workspace ++ [ "binding-combinators" ]);
            withHoogle = true;
            nativeBuildInputs = tools ++ profilers ++ pre-commit.enabledPackages;
            inherit (pre-commit) shellHook;
          };
        };

      bySystem = lib.genAttrs systems perSystem;
    in
    {
      overlays = {
        inherit withCurl;
        default = withCurl (pkgs: pkgs.curlFull);
      };
    }
    // lib.genAttrs [ "packages" "checks" "formatter" "devShells" ] (
      output: lib.mapAttrs (_: outputs: outputs.${output}) bySystem
    );
}
