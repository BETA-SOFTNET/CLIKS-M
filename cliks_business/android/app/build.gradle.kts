import java.util.Properties
import java.io.FileInputStream
import org.gradle.api.GradleException

val keystoreProperties = Properties()
val keystorePropertiesFile = rootProject.file("key.properties")
if (keystorePropertiesFile.exists()) {
    keystoreProperties.load(FileInputStream(keystorePropertiesFile))
}

fun signingProp(propName: String, envName: String): String {
    val fromFile = keystoreProperties.getProperty(propName)?.trim()
    if (!fromFile.isNullOrEmpty()) return fromFile
    return System.getenv(envName)?.trim() ?: ""
}

val releaseStoreFilePath = signingProp("storeFile", "ANDROID_KEYSTORE_PATH")
val releaseStorePassword = signingProp("storePassword", "ANDROID_KEYSTORE_PASSWORD")
val releaseKeyAlias = signingProp("keyAlias", "ANDROID_KEY_ALIAS")
val releaseKeyPassword = signingProp("keyPassword", "ANDROID_KEY_PASSWORD")

val isReleaseTaskRequested = gradle.startParameter.taskNames.any { task ->
    task.contains("Release", ignoreCase = true)
}

plugins {
    id("com.android.application")
    // The Flutter Gradle Plugin must be applied after the Android and Kotlin Gradle plugins.
    id("dev.flutter.flutter-gradle-plugin")
}

android {
    namespace = "com.cliks.betasoftnet"
    compileSdk = 36
    ndkVersion = flutter.ndkVersion

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }

    defaultConfig {
        // Registered Play Store applicationId; do not change without Play Console verification.
        applicationId = "com.Cliks"
        minSdk = flutter.minSdkVersion
        targetSdk = 36
        versionCode = flutter.versionCode
        versionName = flutter.versionName
    }

    val releaseKeystoreFile = if (releaseStoreFilePath.isNotEmpty()) {
        file(releaseStoreFilePath)
    } else {
        null
    }
    val hasValidReleaseSigning =
        releaseKeystoreFile != null &&
            releaseKeystoreFile.exists() &&
            releaseStorePassword.isNotEmpty() &&
            releaseKeyAlias.isNotEmpty() &&
            releaseKeyPassword.isNotEmpty()

    if (isReleaseTaskRequested && !hasValidReleaseSigning) {
        throw GradleException(
            "Release signing configuration is missing or incomplete. " +
                "Configure android/key.properties (storeFile, storePassword, keyAlias, keyPassword) " +
                "or ANDROID_KEYSTORE_* environment variables, and ensure the keystore file exists."
        )
    }

    signingConfigs {
        if (hasValidReleaseSigning) {
            create("release") {
                keyAlias = releaseKeyAlias
                keyPassword = releaseKeyPassword
                storeFile = releaseKeystoreFile
                storePassword = releaseStorePassword
            }
        }
    }

    buildTypes {
        release {
            // Never fall back to debug signing for production release builds.
            if (hasValidReleaseSigning) {
                signingConfig = signingConfigs.getByName("release")
            }
        }
    }
}

kotlin {
    compilerOptions {
        jvmTarget = org.jetbrains.kotlin.gradle.dsl.JvmTarget.JVM_17
    }
}

flutter {
    source = "../.."
}
