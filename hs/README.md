# [Advent of Code 2026](https://adventofcode.com/2026)
### my answers in [Haskell](https://www.haskell.org/)

This project builds with [The Haskell Cabal](https://www.haskell.org/cabal/).

Setup:

```sh
curl --proto '=https' --tlsv1.2 -sSf https://get-ghcup.haskell.org | sh
ghcup install cabal latest
ghcup install ghc 9.14.1
cabal configure --with-compiler ghc-9.14 --enable-tests
```

Run the [Hspec](https://hspec.github.io/) test suite:

```sh
cabal test test:aoc2026-test
```

Run [criterion](http://www.serpentine.com/criterion/) benchmarks ([results online](https://ephemient.github.io/aoc2026/aoc2026-bench.html)):

```sh
cabal bench bench:aoc2026-bench
```

Print solutions for the inputs provided in local data files:

```sh
cabal run exe:aoc2026
```

Run [hlint](https://github.com/ndmitchell/hlint) source code suggestions:

```sh
cabal install hlint
hlint app src test bench
```

Run [ormolu](https://github.com/tweag/ormolu) formatting:

```sh
cabal install ormolu
git ls-files -coz '*.hs' | xargs -0 ormolu --mode inplace
```

Run [cabal-gild](https://github.com/tfausak/cabal-gild) formatting:

```sh
cabal install cabal-gild
cabal-gild -i aoc2026.cabal -o aoc2026.cabal
```
