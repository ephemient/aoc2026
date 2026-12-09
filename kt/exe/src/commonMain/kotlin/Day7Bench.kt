package com.github.ephemient.aoc2026

import kotlinx.benchmark.Benchmark
import kotlinx.benchmark.Scope
import kotlinx.benchmark.Setup
import kotlinx.benchmark.State

@State(Scope.Benchmark)
class Day7Bench {
    private lateinit var input: String

    @Setup
    fun setup() {
        input = getDayInput(7)
    }

    @Benchmark
    fun part1() = Day7.part1(input)

    @Benchmark
    fun part2() = Day7.part2(input)
}
