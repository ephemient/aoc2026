package com.github.ephemient.aoc2026

import kotlin.test.Test
import kotlin.test.assertEquals

class Day2Test {
    @Test
    fun testPart1() {
        assertEquals(16, Day2.part1("obbvb"))
        assertEquals(11, Day2.part1("roygbv"))
        assertEquals(30, Day2.part1("vbgyor"))
        assertEquals(35, Day2.part1("vvvvvv"))
    }

    @Test
    fun testPart2() {
        assertEquals(32, Day2.part2("rybryb"))
        assertEquals(33, Day2.part2("vrvbvg"))
        assertEquals(55, Day2.part2("groovyyoyo"))
        assertEquals(103, Day2.part2("roygbvroygbvroygbv"))
    }
}
