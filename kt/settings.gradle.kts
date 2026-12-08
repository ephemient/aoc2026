enableFeaturePreview("TYPESAFE_PROJECT_ACCESSORS")

pluginManagement {
    repositories {
        mavenCentral()
        gradlePluginPortal()
    }
}

dependencyResolutionManagement {
    repositories {
        mavenCentral()
    }
}

rootProject.name = "aoc2026"

include(":aoc2026-exe", ":aoc2026-lib")
project(":aoc2026-exe").projectDir = file("exe")
project(":aoc2026-lib").projectDir = file("lib")
