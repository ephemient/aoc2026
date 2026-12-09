import org.jetbrains.kotlin.gradle.plugin.mpp.KotlinNativeTarget

plugins {
    kotlin("multiplatform")
    kotlin("plugin.allopen") version "2.5.0"
    id("org.jetbrains.kotlinx.benchmark") version "0.6.0-rc2"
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
            implementation("org.jetbrains.kotlinx:kotlinx-benchmark-runtime:0.6.0-rc2")
        }
    }
}

allOpen {
    annotation("org.openjdk.jmh.annotations.State")
}

benchmark {
    targets {
        register("jvm")
        register("linuxAmd64")
        register("linuxX64")
        register("macosArm64")
        register("wasmJs")
    }

    configurations {
        getByName("main") {
            warmups = 1
            iterationTime = 1
            iterationTimeUnit = "s"
            mode = "avgt"
            outputTimeUnit = "us"
            project.findProperty("benchmarkInclude")?.let { include(it.toString()) }
            project.findProperty("benchmarkExclude")?.let { exclude(it.toString()) }
        }
    }
}
