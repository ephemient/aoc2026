package com.github.ephemient.aoc2026

import kotlin.test.Test
import kotlin.test.assertEquals

class Day1Test {
    @Test
    fun test() {
        val [part1, part2] = Day1.solve(EXAMPLE)
        assertEquals(186276, part1)
        assertEquals(193050, part2)
    }

    companion object {
        private const val EXAMPLE =
            """
            57
            57
            55
            57
            76
            78
            57
            45
            43
            78
            43
            76
            43
            78
            57
            45
            57
            76
            43
            43
            76
            """.trimIndent()
    }
}
