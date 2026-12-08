package com.github.ephemient.aoc2026

import kotlin.test.Test
import kotlin.test.assertEquals

class Day4Test {
    @Test
    fun testPart1() {
        assertEquals(16, Day4.part1(EXAMPLE_1))
    }

    @Test
    fun testPart2() {
        assertEquals(16, Day4.part2(EXAMPLE_2))
    }

    companion object {
        private const val EXAMPLE_1 =
            """
            rgbrgbrgbr
            ?rv
            o??v???y
            ??bg?v??
            ??b?????
            ???
            """.trimIndent()

        private const val EXAMPLE_2 =
            """
            rro??
            ?g
            ?g???
            ??r?????
            ??g?
            ??
            yy?v?o
            ???v
            b?g??
            ?y??v?or
            ????r?o
            ??
            ?????
            ?r??v?r
            """.trimIndent()
    }
}
