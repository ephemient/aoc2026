package com.github.ephemient.aoc2026

import kotlin.test.Test
import kotlin.test.assertEquals

class Day5Test {
    @Test
    fun testPart1() {
        assertEquals(4268, Day5(EXAMPLE).part1())
    }

    @Test
    fun testPart2() {
        assertEquals(35332647, Day5(EXAMPLE).part2())
    }

    companion object {
        private const val EXAMPLE =
            """
            [9] [*9] [/2] [1->9] [oct] [bksp]
            """.trimIndent()
    }
}
