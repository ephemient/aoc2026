package com.github.ephemient.aoc2026

import kotlin.test.Test
import kotlin.test.assertEquals

class Day8Test {
    @Test
    fun testPart1() {
        assertEquals("dceacbed", Day8.part1(EXAMPLE))
    }

    @Test
    fun testPart2() {
        assertEquals("edebcaac", Day8.part2(EXAMPLE))
    }

    companion object {
        private const val EXAMPLE =
            """
            Seed: abcde
            Password start: 60
            Password length: 8
            """.trimIndent()
    }
}
