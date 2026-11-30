{ mkDerivation, aeson, aeson-pretty, array, async, base, binary
, bytestring, Cabal, cabal-add, Cabal-syntax, containers
, data-default, deepseq, Diff, directory, dlist, enummapset
, exceptions, extra, filepath, foldl, fourmolu, fuzzy, ghc
, ghc-boot, ghc-boot-th, ghc-exactprint, ghcide, githash, hashable
, hie-bios, hiedb, hls-graph, hls-plugin-api, hls-test-utils
, implicit-hie, lens, lens-aeson, lib, list-t, lsp, lsp-test
, lsp-types, megaparsec, mod, mtl, network-uri
, optparse-applicative, optparse-simple, ormolu, parser-combinators
, pretty, prettyprinter, process, process-extras, QuickCheck
, random, regex-tdfa, row-types, safe-exceptions, semigroupoids
, shake, shake-bench, sqlite-simple, stm, stm-containers, syb
, table-layout, tasty, tasty-expected-failure, tasty-hunit
, tasty-quickcheck, tasty-rerun, template-haskell, text, text-rope
, time, transformers, unix, unliftio, unliftio-core
, unordered-containers, vector, yaml
}:
mkDerivation {
  pname = "haskell-language-server";
  version = "2.15.0.0";
  sha256 = "0ef0cd32616bdc3ff9524107b942aba9914b53bb7dcd7bf26c05a62831b3eabf";
  revision = "1";
  editedCabalFile = "0wjkh51z4h6jqvmjanl5spb5cdc7v927lvrcbi13mvq3dh45ay3b";
  isLibrary = true;
  isExecutable = true;
  libraryHaskellDepends = [
    aeson aeson-pretty array async base binary bytestring Cabal
    cabal-add Cabal-syntax containers data-default deepseq Diff
    directory dlist exceptions extra filepath foldl fourmolu fuzzy ghc
    ghc-boot ghc-boot-th ghc-exactprint ghcide githash hashable
    hie-bios hiedb hls-graph hls-plugin-api hls-test-utils lens lsp
    lsp-test lsp-types megaparsec mod mtl optparse-applicative
    optparse-simple ormolu parser-combinators pretty prettyprinter
    process process-extras regex-tdfa row-types safe-exceptions
    semigroupoids shake sqlite-simple stm stm-containers syb
    table-layout template-haskell text text-rope time transformers
    unliftio unliftio-core unordered-containers vector yaml
  ];
  executableHaskellDepends = [
    aeson base bytestring containers data-default directory extra
    filepath ghcide hie-bios hls-graph hls-plugin-api hls-test-utils
    lens lsp lsp-test lsp-types optparse-applicative prettyprinter
    process safe-exceptions shake tasty-hunit text transformers unix
    unliftio-core
  ];
  testHaskellDepends = [
    aeson base bytestring Cabal-syntax containers data-default deepseq
    directory enummapset extra filepath ghc ghcide hashable
    hls-plugin-api hls-test-utils lens list-t lsp lsp-test lsp-types
    mtl network-uri ormolu parser-combinators process QuickCheck random
    regex-tdfa shake sqlite-simple stm stm-containers tasty
    tasty-expected-failure tasty-hunit tasty-quickcheck tasty-rerun
    text text-rope transformers unordered-containers vector
  ];
  testToolDepends = [ fourmolu ghcide implicit-hie ormolu ];
  benchmarkHaskellDepends = [
    aeson base containers data-default directory extra filepath
    hls-plugin-api lens lens-aeson shake shake-bench text yaml
  ];
  doHaddock = false;
  doCheck = false;
  homepage = "https://github.com/haskell/haskell-language-server#readme";
  description = "LSP server for GHC";
  license = lib.meta.getLicenseFromSpdxId "Apache-2.0";
}
