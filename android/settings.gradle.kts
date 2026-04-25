pluginManagement {
    val flutterSdkPath =
        run {
            val properties = java.util.Properties()
            file("local.properties").inputStream().use { properties.load(it) }
            val flutterSdkPath = properties.getProperty("flutter.sdk")
            require(flutterSdkPath != null) { "flutter.sdk not set in local.properties" }
            flutterSdkPath
        }

    includeBuild("$flutterSdkPath/packages/flutter_tools/gradle")

    repositories {
        google()
        mavenCentral()
        gradlePluginPortal()
    }
}

plugins {
    id("dev.flutter.flutter-plugin-loader") version "1.0.0"
    // Cambiado de 8.11.1 a 8.0.2
    id("com.android.application") version "8.0.2" apply false
    // Cambiado de 2.2.20 a 1.9.22 (compatible con Flutter 3.41.7)
    id("org.jetbrains.kotlin.android") version "1.9.22" apply false
}

include(":app")

