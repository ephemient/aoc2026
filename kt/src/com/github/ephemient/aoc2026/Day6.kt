package com.github.ephemient.aoc2026

class Day6(input: String) {
    private val edges: Map<Int, Set<Int>>
    private val corners: Set<Int>
    private val sides: Set<Int>

    init {
        val edges = mutableMapOf<Int, MutableList<Int>>()
        for (line in input.lines()) {
            if ('-' !in line) continue
            val parts = line.split('-', limit = 2)
            val a = parts[0].toInt()
            val bs = parts[1].split(',').map { it.toInt() }
            val adj = edges.getOrPut(a) { mutableListOf() }
            adj.addAll(bs)
            for (b in bs) edges.getOrPut(b) { mutableListOf() }.add(a)
        }
        this.edges = edges.mapValues { [_, v] -> v.toSet() }
        val corners = mutableListOf<Int>()
        val sides = mutableListOf<Int>()
        this.edges.forEach { [a, bs] ->
            when (bs.size) {
                2 -> corners.add(a)
                3 -> sides.add(a)
                4 -> {}
                else -> throw IllegalArgumentException()
            }
        }
        this.corners = corners.toSet()
        this.sides = sides.toSet()
    }

    fun part1(): Int {
        val cornerDistances = corners.map { corner ->
            val queue = ArrayDeque(listOf(corner to 0))
            buildMap {
                while (true) {
                    val [n, d] = queue.removeFirstOrNull() ?: break
                    if (n in this) continue
                    this[n] = d
                    edges[n]?.mapTo(queue) { it to d + 1 }
                }
            }
        }
        return edges.keys.minBy { n -> cornerDistances.maxOf { it[n]!! } }
    }

    fun part2(): String? = part2(47 to 30, 29 to 59, 56 to 35, 2026)

    fun part2(
        point1: Pair<Int, Int>,
        point2: Pair<Int, Int>,
        point3: Pair<Int, Int>,
        target: Int,
    ): String? {
        val corner = corners.iterator().apply { if (!hasNext()) return null }.next()
        val axes = edges[corner]!!.map { start ->
            val queue = ArrayDeque(listOf(corner to 0, start to 0))
            var last = corner
            var cur = start
            while (cur in sides) {
                if (cur !in sides) break
                val next = edges[cur]!!.single { it != last && (it in sides || it in corners) }
                queue.add(next to 0)
                last = cur
                cur = next
            }
            buildMap {
                while (true) {
                    val [n, d] = queue.removeFirstOrNull() ?: break
                    if (n in this) continue
                    this[n] = d
                    edges[n]?.mapTo(queue) { it to d + 1 }
                }
            }
        }
        if (!axes.all { 1 in it && 2 in it && 3 in it && target in it }) return null
        for ([x, y] in arrayOf(axes, axes.reversed())) {
            for (mx in intArrayOf(1, -1)) {
                for (my in intArrayOf(1, -1)) {
                    val dx = point1.first - mx * x[1]!!
                    val dy = point1.second - mx * y[1]!!
                    if (mx * x[2]!! + dx == point2.first &&
                        my * y[2]!! + dy == point2.second &&
                        mx * x[3]!! + dx == point3.first &&
                        my * y[3]!! + dy == point3.second) {
                        return "${mx * x[target]!! + dx},${my * y[target]!! + dy}"
                    }
                }
            }
        }
        return null
    }
}
