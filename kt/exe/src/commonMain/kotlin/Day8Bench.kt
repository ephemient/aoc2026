package com.github.ephemient.aoc2026

import kotlinx.benchmark.Benchmark
import kotlinx.benchmark.Scope
import kotlinx.benchmark.Setup
import kotlinx.benchmark.State

@State(Scope.Benchmark)
class Day8Bench {
    private lateinit var input: String

    @Setup
    fun setup() {
        input = getDayInput(8)
    }

    @Benchmark
    fun part1() = Day8.part1(input)

    @Benchmark
    fun part2() = Day8.part2(input)
}
