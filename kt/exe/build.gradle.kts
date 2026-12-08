import org.jetbrains.kotlin.gradle.plugin.mpp.KotlinNativeTarget

plugins {
    kotlin("multiplatform")
}

kotlin {
    jvm {
        mainRun {
            mainClass = "com.github.ephemient.aoc2026.MainKt"
        }
    }
    linuxArm64()
    linuxX64()
    macosArm64()
    targets.withType<KotlinNativeTarget>().configureEach {
        binaries.executable {
            entryPoint = "com.github.ephemient.aoc2026.main"
        }
    }
    wasmJs {
        nodejs()
        binaries.executable()
    }
    wasmWasi {
        wasmtime {
            wasmtimeRunArgs.add(
                providers.environmentVariable("AOC2026_DATADIR")
                    .orElse(rootDir.toString())
                    .map { "--dir=$it" }
            )
        }
        binaries.executable()
    }

    sourceSets {
        commonMain.dependencies {
            implementation(projects.aoc2026Lib)
            implementation("org.jetbrains.kotlinx:kotlinx-io-core:0.9.3")
        }
    }
}
