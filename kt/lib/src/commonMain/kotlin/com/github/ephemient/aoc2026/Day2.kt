package com.github.ephemient.aoc2026

object Day2 {
    fun part1(input: String): Int = input.fold(0) { pos, ch ->
        val r = "roygbv".indexOf(ch)
        if (r != -1) (pos + 6 - r) / 6 * 6 + r else pos
    }

    fun part2(input: String): Int {
        var n = 0
        var d = 0
        for (ch in input) {
            val e = "rvbgyo".indexOf(ch)
            if (e != -1) {
                n++
                d = maxOf(d, e)
            }
        }
        return 6 * n - d
    }
}
