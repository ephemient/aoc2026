package com.github.ephemient.aoc2026

import kotlinx.io.buffered
import kotlinx.io.files.Path
import kotlinx.io.files.SystemFileSystem
import kotlinx.io.readString

internal actual fun getDayInput(day: Int): String =
    SystemFileSystem.source(Path("day$day.txt")).buffered().readString()
