package com.github.ephemient.aoc2026

val days: Map<String, List<(String) -> Any?>> = mapOf(
    "1" to listOf(Day1::solve),
    "2" to listOf(Day2::part1, Day2::part2),
    "3" to listOf(Day3::part1, Day3::part2),
    "4" to listOf(Day4::part1, Day4::part2),
    "5" to listOf(Day5::part1, Day5::part2),
    "6" to listOf({ with(Day6(it)) { ::part1 to run<() -> Any?> { ::part2 } } }),
    "7" to listOf(Day7::part1, Day7::part2),
    "8" to listOf(Day8::part1, Day8::part2),
    "9" to listOf(Day9::part1),
)
