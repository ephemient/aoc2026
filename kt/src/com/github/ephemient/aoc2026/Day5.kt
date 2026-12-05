package com.github.ephemient.aoc2026

class Day5(input: String) {
    private val operations = parse(input)

    fun part1(): Int {
        val allValues = mutableSetOf(0)
        var lastValues = setOf(0)
        repeat(3) {
            lastValues = buildSet {
                for (operation in operations) for (value in lastValues) add(operation(value))
            }
            allValues += lastValues
        }
        return allValues.sum()
    }

    fun part2(): Int {
        val allValues = mutableSetOf(0)
        var lastValues = setOf(0)
        do {
            lastValues = buildSet {
                for (operation in operations) {
                    for (value in lastValues) {
                        val newValue = operation(value)
                        if (newValue < 10000) add(newValue)
                    }
                }
            }
        } while (allValues.addAll(lastValues))
        return allValues.sum()
    }

    private sealed interface Operation : (Int) -> Int

    private data class Append(val operand: Int) : Operation {
        override fun invoke(x: Int): Int = 10 * x + operand
    }

    private data class Multiply(val operand: Int) : Operation {
        override fun invoke(x: Int): Int = x * operand
    }

    private data class Divide(val operand: Int) : Operation {
        override fun invoke(x: Int): Int = x / operand
    }

    private data class Replace(val old: Char, val new: Char) : Operation {
        override fun invoke(x: Int): Int = x.toString().replace(old, new).toInt()
    }

    private data object Oct : Operation {
        override fun invoke(x: Int): Int = x.toString(8).toInt()
    }

    companion object {
        @Suppress("RegExpRepeatedSpace")
        private val parser =
            """
            \[ (?:
                (?<append> [0-9]) |
                \* (?<multiply> [0-9]) |
                / (?<divide> [0-9]) |
                (?<old> [0-9]) -> (?<new> [0-9]) |
                (?<oct> oct) |
                (?<bksp> bksp)
            ) ]
            """.toRegex(RegexOption.COMMENTS)

        private fun parse(input: String): List<Operation> = parser.findAll(input).mapNotNull { r ->
            r.groups["append"]?.let { Append(it.value.toInt()) }
                ?: r.groups["multiply"]?.let { Multiply(it.value.toInt()) }
                ?: r.groups["divide"]?.let { Divide(it.value.toInt()) }
                ?: r.groups["old"]?.let { old ->
                    r.groups["new"]?.let { new ->
                        Replace(old.value.single(), new.value.single())
                    }
                }
                ?: r.groups["oct"]?.let { Oct }
                ?: r.groups["bksp"]?.let { Divide(10) }
        }.toList()
    }
}
