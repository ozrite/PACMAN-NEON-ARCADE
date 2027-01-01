plugins {
    id("com.android.application")
}

android {
    namespace = "com.asad.pacman"
    compileSdk = 35

    defaultConfig {
        applicationId = "com.asad.pacman"
        minSdk = 26
        targetSdk = 35
        versionCode = 1
        versionName = "1.0"
    }

    buildTypes {
        release {
            isMinifyEnabled = false
        }
    }

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }
}

// Every Android build includes the latest copy of the single shared game file.
tasks.register("syncSharedGame", Copy::class) {
    from(rootProject.file("../index.html"))
    into("src/main/assets")
    include("index.html")
}

afterEvaluate {
    tasks.named("preBuild") {
        dependsOn("syncSharedGame")
    }
}
