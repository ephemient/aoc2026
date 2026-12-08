package com.github.ephemient.aoc2026

import kotlin.test.Test
import kotlin.test.assertEquals

class Day6Test {
    @Test
    fun testPart1() {
        assertEquals(6, Day6(EXAMPLE).part1())
    }

    @Test
    fun testPart2() {
        assertEquals(
            "12,22", Day6(EXAMPLE).part2(
                point1 = 11 to 20,
                point2 = 10 to 22,
                point3 = 12 to 20,
                target = 7,
            )
        )
    }

    companion object {
        private const val EXAMPLE =
            """
            7-8
            6-9,8
            1-4,6
            5-7,6,2
            9-2,4
            3-1
            8-3
            """.trimIndent()
    }
}
