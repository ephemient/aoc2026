package com.github.ephemient.aoc2026

object Day4 {
    fun part1(input: String): Int = input.lines().sumOf { solve1(it) }

    fun part2(input: String): Int = solve1(input.filter { it != '\n' })

    private fun solve1(input: String): Int =
        (1..input.length).firstOrNull { x ->
            val chunks = input.chunked(x)
            (0..<x).all { x ->
                buildSet {
                    chunks.mapNotNullTo(this) {
                        it.getOrNull(x)?.takeUnless('?'::equals)
                    }
                }.size <= 1
            }
        } ?: 0
}
