package com.github.ephemient.aoc2026

object Day4 {
    fun part1(input: String): Int = input.lines().sumOf { solve1(it) }

    fun part2(input: String): Int = solve1(input.filter { it != '\n' })

    @OptIn(ExperimentalStdlibApi::class)
    private fun solve1(input: String): Int =
        (1..input.length).firstOrNull { x ->
            (0..<x).all { i ->
                (i..<input.lastIndex step x)
                    .mapNotNull { input[it].takeUnless('?'::equals) }
                    .allEqual()
            }
        } ?: 0
}
