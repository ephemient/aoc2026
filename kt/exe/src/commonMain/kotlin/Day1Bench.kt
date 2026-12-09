package com.github.ephemient.aoc2026

import kotlinx.benchmark.Benchmark
import kotlinx.benchmark.Scope
import kotlinx.benchmark.Setup
import kotlinx.benchmark.State

@State(Scope.Benchmark)
class Day1Bench {
    private lateinit var input: String

    @Setup
    fun setup() {
        input = getDayInput(1)
    }

    @Benchmark
    fun both() = Day1.solve(input)
}
