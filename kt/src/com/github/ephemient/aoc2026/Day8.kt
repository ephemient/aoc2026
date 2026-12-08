package com.github.ephemient.aoc2026

import kotlin.math.sqrt

object Day8 {
    fun part1(input: String): String = solve(input, -1)

    fun part2(input: String): String = solve(input, 99999999999999)

    private fun solve(input: String, offset: Long): String {
        val [line1, line2, line3] = input.lines()
        val seed = line1.substringAfter(": ")
        val start = line2.substringAfter(": ").toLong() + offset
        val length = line3.substringAfter(": ").toInt()
        return buildString(length) {
            for (i in start..<start + length) {
                var i = i
                while (i >= seed.length) {
                    val n = (sqrt(0.25 + 2 * (i - seed.length)) - 0.5).toLong()
                    val k = i - (seed.length + n * (n + 1) / 2)
                    i = 2 * n - k
                }
                append(seed[i.toInt()])
            }
        }
    }
}
