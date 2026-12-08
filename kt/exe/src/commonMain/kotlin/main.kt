package com.github.ephemient.aoc2026

import kotlin.jvm.JvmName

internal expect fun getDayInput(day: Int): String

fun main(args: Array<out String>) {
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
