package com.github.ephemient.aoc2026

import kotlinx.benchmark.Benchmark
import kotlinx.benchmark.Scope
import kotlinx.benchmark.Setup
import kotlinx.benchmark.State

@State(Scope.Benchmark)
class Day5Bench {
    private lateinit var input: String

    @Setup
    fun setup() {
        input = getDayInput(5)
    }

    @Benchmark
    fun part1() = Day5.part1(input)

    @Benchmark
    fun part2() = Day5.part2(input)
}
