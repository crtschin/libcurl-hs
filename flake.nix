{
  description = "Haskell bindings to libcurl";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
    flake-utils.url = "github:numtide/flake-utils";
    hs-bindgen.url = "github:well-typed/hs-bindgen";
    hs-bindgen.inputs.nixpkgs.follows = "nixpkgs";
    git-hooks.url = "github:cachix/git-hooks.nix";
    git-hooks.inputs.nixpkgs.follows = "nixpkgs";
    # Keep the rev in step with the tag in cabal.project.
    binding-combinators.url =
      "github:well-typed/binding-combinators/befec8a75d2d71144c45a6dd7ce8fe9b364168c7";
    binding-combinators.flake = false;
  };

  outputs =
    { self, nixpkgs, flake-utils, hs-bindgen, git-hooks, binding-combinators, }:
    let
      workspace = [
        "libcurl-bindings"
        "libcurl-hs"
        "libcurl-examples"
        "libcurl-low"
        "libcurl-settings"
        "libcurl-utils"
      ];

      out = system:
        let
          pkgs = import nixpkgs {
            inherit system;
            overlays = [ self.overlays.default hs-bindgen.overlays.default ];
          };

          haskellPackages = pkgs.haskell.packages.ghc912;

          libs = with pkgs; [ pkg-config hsBindgenHook hs-bindgen-cli ];
          # openssh: the SSH tests start an unprivileged sshd.
          tools = with pkgs; [ just perl openssh ];
          haskellTools = with pkgs.haskellPackages; [
            cabal-gild
            eventlog2html
            fourmolu
            ghc-prof-flamegraph
            ghcid
            hp2pretty
            nixfmt
            profiteur
            threadscope
            # HLS must match the project's GHC.
            haskellPackages.haskell-language-server
          ];

          pre-commit = git-hooks.lib.${system}.run {
            src = ./.;
            hooks.fourmolu = {
              enable = true;
              package = pkgs.haskellPackages.fourmolu;
              # fourmolu can't parse literate Haskell.
              excludes = [ "^libcurl-bindings/" "\\.lhs$" ];
            };
            hooks.cabal-gild = {
              enable = true;
              package = pkgs.haskellPackages.cabal-gild;
            };
          };
        in {
          packages =
            pkgs.lib.genAttrs workspace (name: haskellPackages.${name});

          checks.pre-commit = pre-commit;

          formatter = pkgs.lib.getBin pkgs.haskellPackages.nixfmt;

          devShells.default = haskellPackages.shellFor {
            # cabal builds binding-combinators from its repository, so this only adds
            # its dependencies.
            packages = p:
              map (name: p.${name}) workspace ++ [ p.binding-combinators ];
            withHoogle = true;
            nativeBuildInputs = libs ++ tools ++ haskellTools
              ++ [ haskellPackages.cabal-install ]
              ++ pre-commit.enabledPackages;
            shellHook = pre-commit.shellHook;
          };
        };
    in flake-utils.lib.eachDefaultSystem out // {
      overlays.default = final: prev: {
        haskell = prev.haskell // {
          packageOverrides =
            final.lib.composeExtensions prev.haskell.packageOverrides
            (hfinal: hprev:
              let
                # Left alone, the libcurl pkg-config dependency resolves to the
                # Haskell curl package, and the default curl lacks WebSockets.
                withCurlFull = name:
                  hfinal.callCabal2nix name ./${name} {
                    curl = final.curlFull;
                  };
              in final.lib.genAttrs workspace
              (name: hfinal.callCabal2nix name ./${name} { }) // {
                binding-combinators =
                  hfinal.callCabal2nix "binding-combinators" binding-combinators
                  { };
                libcurl-bindings = withCurlFull "libcurl-bindings";
                libcurl-low = withCurlFull "libcurl-low";
                # A test reads the setting keys from libcurl-settings's source.
                libcurl-hs = final.haskell.lib.compose.overrideCabal (_: {
                  src = final.lib.fileset.toSource {
                    root = ./.;
                    fileset = final.lib.fileset.unions [
                      ./libcurl-hs
                      ./libcurl-settings/src/Curl/Internal/Key.hs
                    ];
                  };
                  postUnpack = "sourceRoot+=/libcurl-hs";
                }) (hfinal.callCabal2nix "libcurl-hs" ./libcurl-hs { });
                # Skips the doctests, as they need cabal's environment file.
                # With only test suites, the package installs nothing to $out.
                libcurl-examples = final.haskell.lib.compose.overrideCabal (_: {
                  testTargets = [ "cookbook-library" ];
                  postInstall = "mkdir -p $out";
                }) (hfinal.callCabal2nix "libcurl-examples" ./libcurl-examples
                  { });
              });
        };
      };
    };
}
