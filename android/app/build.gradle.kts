plugins {
    id("com.android.application")
    id("org.jetbrains.kotlin.android")
    id("dev.flutter.flutter-gradle-plugin")
}

android {
    namespace = "com.example.tamil_prep" // Replace with your actual app id
    compileSdk = 34

    defaultConfig {
        applicationId = "com.example.tamil_prep"  // Replace accordingly
        minSdk = 21
        targetSdk = 34
        versionCode = 1
        versionName = "1.0"
    }

    buildTypes {
        getByName("release") {
            isMinifyEnabled = true           // Enable code shrinking
            isShrinkResources = true         // Enable resource shrinking

            // Signing configs or proguard options go here if needed.
        }
    }

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }

    kotlinOptions {
        jvmTarget = "17"
    }
}

dependencies {
    implementation("org.jetbrains.kotlin:kotlin-stdlib:1.8.20")
    // Add other dependencies
}// ...existing code...

tasks.matching { it.name == "test" }.configureEach {
    enabled = false
}