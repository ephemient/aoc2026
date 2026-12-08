package com.github.ephemient.aoc2026

object Day7 {
    fun part1(input: String): String = solve(input, "SHOVEL")
    fun part2(input: String): String = solve(input, "X")

    private fun solve(input: String, goal: String): String {
        val rows = input.lines().mapNotNullTo(mutableListOf()) { line ->
            val m = parser.matchEntire(line) ?: return@mapNotNullTo null
            val name = m.groups["name"]!!.value
            m.groups["x"]?.let { x ->
                Row(x.value.toInt(), m.groups["y"]!!.value.toInt(), name to 1)
            } ?: m.groups["dx"]?.let { dx ->
                Row(dx.value.toInt(), m.groups["dy"]!!.value.toInt(), name to 1, m.groups["other"]!!.value to -1)
            } ?: Row(0, 0, name to 2, m.groups["left"]!!.value to -1, m.groups["right"]!!.value to -1)
        }
        var goalIndex = rows.indexOfFirst { goal in it.coeff }
        while (true) {
            val goalRow = rows[goalIndex]
            if (goalRow.coeff.size == 1) {
                val scale = goalRow.coeff.values.iterator().next()
                return "${goalRow.x / scale},${goalRow.y / scale}"
            }
            val key = goalRow.coeff.keys.first { it != goal }
            val keyIndex = rows.indexOfFirst { key in it.coeff && it != goalRow }
            val keyRow = rows.removeAt(keyIndex)
            if (keyIndex < goalIndex) goalIndex--
            rows.replaceAll { it.eliminate(keyRow, key) }
        }
    }

    private data class Row(val x: Int, val y: Int, val coeff: Map<String, Int>) {
        constructor(x: Int, y: Int, vararg pairs: Pair<String, Int>) : this(x, y, mutableMapOf(*pairs))

        fun eliminate(other: Row, key: String): Row {
            var d = coeff[key] ?: return this
            var c = other.coeff[key]!!
            val gcd = gcd(c, d)
            c /= gcd
            d /= gcd
            val x = x * c - other.x * d
            val y = y * c - other.y * d
            val coeff = coeff.entries.associateByTo(mutableMapOf(), { it.key }) { it.value * c }
            for ((key, value) in other.coeff) {
                val value = (coeff[key] ?: 0) - value * d
                if (value != 0) coeff[key] = value else coeff.remove(key)
            }
            return Row(x, y, coeff)
        }
    }

    private fun gcd(x: Int, y: Int): Int {
        var a = x
        var b = y
        while (true) {
            val c = a % b
            if (c == 0) return b
            a = b
            b = c
        }
    }

    @Suppress("RegExpRepeatedSpace")
    private val parser = """
                (?<name> \w+ ) \s+ is \s+
                (?:
                    at \s+ (?<x> [-+]? \d+ ),(?<y> [-+]? \d+ ) |
                    (?<dx> [-+] \d+ ),(?<dy> [-+] \d+ ) \s+ from \s+ (?<other> \w+ ) |
                    between \s+ (?<left> \w+ ) \s+ and \s+ (?<right> \w+ )
                )
            """.toRegex(RegexOption.COMMENTS)
}
