package com.github.ephemient.aoc2026

import java.io.File

private val days: Map<String, List<(String) -> Any?>> = mapOf(
    "1" to listOf(Day1::solve),
    "2" to listOf(Day2::part1, Day2::part2),
    "3" to listOf(Day3::part1, Day3::part2),
    "4" to listOf(Day4::part1, Day4::part2),
    "5" to listOf({ with(Day5(it)) { ::part1 to ::part2 } }),
    "6" to listOf({ with(Day6(it)) { ::part1 to run<() -> Any?> { ::part2 } } }),
    "7" to listOf(Day7::part1, Day7::part2),
    "8" to listOf(Day8::part1, Day8::part2),
)

internal fun getDayInput(day: Int): String =
    File(File(System.getenv("AOC2026_DATADIR")?.ifEmpty { null } ?: "."), "day$day.txt").readText()

fun main(vararg args: String) {
    for ([day, parts] in days.filterKeys(args.toSet()::contains).ifEmpty { days }) {
        println("Day $day")
        val input = getDayInput(day.takeWhile(Char::isDigit).toInt())
        for (part in parts) {
            when (val output = part(input)) {
                is Pair<*, *> -> {
                    val [first, second] = output
                    println(if (first is () -> Any?) first() else first)
                    println(if (second is () -> Any?) second() else second)
                }
                else -> println(if (output is () -> Any?) output() else output)
            }
        }
        println()
    }
}
