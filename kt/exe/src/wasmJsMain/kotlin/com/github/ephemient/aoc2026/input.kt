package com.github.ephemient.aoc2026

import kotlinx.io.buffered
import kotlinx.io.files.Path
import kotlinx.io.files.SystemFileSystem
import kotlinx.io.readString

private fun getenv(name: String): JsString? = js("process.env[name]")

internal actual fun getDayInput(day: Int): String {
    val datadir = getenv("AOC2026_DATADIR")?.toString() ?: "."
    return SystemFileSystem.source(Path(datadir, "day$day.txt")).buffered().readString()
}
