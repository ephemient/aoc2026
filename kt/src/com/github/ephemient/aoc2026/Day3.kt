package com.github.ephemient.aoc2026

object Day3 {
    fun part1(input: String): Int {
        val lines = input.lines()
        var count = 0
        for (y in 0..<lines.lastIndex) {
            val line0 = lines[y]
            for (x in 0..<line0.lastIndex) {
                if (line0[x] != '#') continue
                for (d in 1..<minOf(line0.length - x, lines.size - y)) {
                    if (line0[x + d] != '#') continue
                    val line1 = lines[y + d]
                    if (line1.getOrNull(x) == '#' && line1.getOrNull(x + d) == '#') count++
                }
            }
        }
        return count
    }

    fun part2(input: String): Int {
        val lines = input.lines()
        var count = 0
        for (y in 0..<lines.lastIndex) {
            val line0 = lines[y]
            for (x in 0..<line0.lastIndex) {
                if (line0[x] != '#') continue
                for (dy in 0..minOf(x, lines.lastIndex - y)) {
                    val line1 = lines[y + dy]
                    for (dx in 1..<minOf(line1.length - x, lines.size - y - dy)) {
                        if (line1.getOrNull(x + dx) == '#' &&
                            lines[y + dx].getOrNull(x - dy) == '#' &&
                            lines[y + dy + dx].getOrNull(x + dx - dy) == '#'
                        ) count++
                    }
                }
            }
        }
        return count
    }
}
