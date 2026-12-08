package com.github.ephemient.aoc2026

import kotlinx.io.buffered
import kotlinx.io.files.Path
import kotlinx.io.files.SystemFileSystem
import kotlinx.io.readString

internal actual fun getDayInput(day: Int): String {
    val datadir = System.getenv("AOC2026_DATADIR")?.ifEmpty { null } ?: "."
    return SystemFileSystem.source(Path(datadir, "day$day.txt")).buffered().readString()
}
