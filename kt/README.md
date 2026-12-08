# [Advent of Code 2026](https://adventofcode.com/2026)
### my answers in [Kotlin](https://www.kotlinlang.org/)

This project builds with [Gradle](https://gradle.org/).

Run the test suite:

```sh
./gradlew :aoc2026-lib:allTests
```

Run [kotlinx.benchmark](https://github.com/Kotlin/kotlinx-benchmark) ([JMH](https://openjdk.java.net/projects/code-tools/jmh/)) benchmarks:

```sh
./gradlew :aoc2026-exe:benchmark
```

Print solutions for the inputs provided in local data files:

```sh
./gradlew :aoc2026-exe:jvmRun :aoc2026-exe:runReleaseExecutable{Linux{X64,Arm64},MacosArm64} :aoc2026-exe:wasmJsNodeProductionRun :aoc2026-exe:wasmWasiWasmtimeProductionRun
```
