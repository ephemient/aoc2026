plugins {
    kotlin("multiplatform")
}

kotlin {
    jvm()
    linuxArm64()
    linuxX64()
    macosArm64()
    wasmJs {
        browser()
        nodejs()
        d8()
    }
    wasmWasi {
        wasmtime()
    }

    sourceSets {
        commonMain.dependencies {
            implementation("org.jetbrains:annotations:26.1.0")
        }
        commonTest.dependencies {
            implementation(kotlin("test"))
        }
    }
}
