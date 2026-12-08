package com.github.ephemient.aoc2026

object Day1 {
    fun solve(input: String): Pair<Long, Long> {
        val counts = input.lineSequence().mapNotNull { it.toIntOrNull() }
            .groupingBy { it }.eachCount().entries.sortedBy { it.value }
        return counts.takeLast(3).fold(1L) { x, y -> x * y.key } to
                counts.take(3).fold(1L) { x, y -> x * y.key }
    }
}
