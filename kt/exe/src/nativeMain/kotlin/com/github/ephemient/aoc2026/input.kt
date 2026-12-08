@file:OptIn(ExperimentalForeignApi::class)

package com.github.ephemient.aoc2026

import kotlinx.cinterop.ExperimentalForeignApi
import kotlinx.cinterop.toKString
import kotlinx.io.buffered
import kotlinx.io.files.Path
import kotlinx.io.files.SystemFileSystem
import kotlinx.io.readString
import platform.posix.getenv

internal actual fun getDayInput(day: Int): String {
    val datadir = getenv("AOC2026_DATADIR")?.toKString()?.ifEmpty { null } ?: "."
    return SystemFileSystem.source(Path(datadir, "day$day.txt")).buffered().readString()
}
