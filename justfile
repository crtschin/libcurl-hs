[working-directory: 'libcurl-bindings']
@generate:
  ./generate-bindings

build:
  cabal build all

test:
  cabal test all

compare:
  cabal bench libcurl-compare

residency:
  cabal bench libcurl-residency
