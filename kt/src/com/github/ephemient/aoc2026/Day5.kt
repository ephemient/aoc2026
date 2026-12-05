package com.github.ephemient.aoc2026

class Day5(input: String) {
    private val operations = parse(input)

    private fun solve(maxDepth: Comparable<Int>, maxValue: Comparable<Int>): Int {
        val values = mutableSetOf<Int>()
        val queue = ArrayDeque(listOf(0 to 0))
        while (true) {
            val [value, depth] = queue.removeFirstOrNull() ?: break
            if (!values.add(value) || maxDepth <= depth) continue
            for (operation in operations) {
                val newValue = operation(value)
                if (maxValue >= newValue) {
                    queue.addLast(newValue to depth + 1)
                }
            }
        }
        return values.sum()
    }

    fun part1(): Int = solve(maxDepth = 3, maxValue = Infinity)

    fun part2(): Int = solve(maxDepth = Infinity, maxValue = 9999)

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

    private object Infinity : Comparable<Int> {
        override fun compareTo(other: Int): Int = 1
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
