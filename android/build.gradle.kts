import org.gradle.api.Project
import org.gradle.api.tasks.Delete
import java.io.File
import java.util.Properties

allprojects {
    repositories {
        google()
        mavenCentral()
    }
}

fun String.toVersionNumbers(): List<Int> =
    split('.').mapNotNull { it.toIntOrNull() }

fun compareVersionStrings(left: String, right: String): Int {
    val leftParts = left.toVersionNumbers()
    val rightParts = right.toVersionNumbers()
    val maxLength = maxOf(leftParts.size, rightParts.size)
    for (index in 0 until maxLength) {
        val leftPart = leftParts.getOrElse(index) { 0 }
        val rightPart = rightParts.getOrElse(index) { 0 }
        if (leftPart != rightPart) {
            return leftPart - rightPart
        }
    }
    return 0
}

fun sdkDirectory(): File? {
    val localPropertiesFile = rootProject.file("local.properties")
    if (localPropertiesFile.exists()) {
        val properties = Properties()
        localPropertiesFile.inputStream().use { properties.load(it) }
        properties.getProperty("sdk.dir")?.let { return File(it) }
    }
    System.getenv("ANDROID_SDK_ROOT")?.let { return File(it) }
    System.getenv("ANDROID_HOME")?.let { return File(it) }
    return null
}

fun installedNdkVersions(sdkDir: File): List<String> {
    val ndkDirectory = File(sdkDir, "ndk")
    if (!ndkDirectory.exists() || !ndkDirectory.isDirectory) return emptyList()
    return ndkDirectory.listFiles { file -> file.isDirectory }
        ?.map { it.name }
        ?.filter { it.isNotBlank() }
        ?.sortedWith(::compareVersionStrings)
        ?: emptyList()
}

val availableNdkVersions: List<String> = sdkDirectory()?.let { installedNdkVersions(it) } ?: emptyList()

fun configureFallbackNdkVersion(project: Project) {
    if (availableNdkVersions.isEmpty()) return
    val androidExtension = project.extensions.findByName("android") ?: return
    val currentVersion = androidExtension.javaClass.getMethod("getNdkVersion").invoke(androidExtension)
    val configuredVersion = when (currentVersion) {
        is String -> currentVersion
        is org.gradle.api.provider.Provider<*> -> currentVersion.orNull as? String
        else -> currentVersion?.toString()
    }?.takeIf { it.isNotBlank() }

    val fallbackVersion = availableNdkVersions.maxWith(::compareVersionStrings) ?: return
    if (configuredVersion == null || configuredVersion !in availableNdkVersions) {
        project.logger.lifecycle("Using installed NDK version $fallbackVersion for project ${project.path}")
        androidExtension.javaClass.getMethod("setNdkVersion", String::class.java)
            .invoke(androidExtension, fallbackVersion)
    }
}

val newBuildDir: Directory =
    rootProject.layout.buildDirectory
        .dir("../../build")
        .get()
rootProject.layout.buildDirectory.value(newBuildDir)

subprojects {
    plugins.withId("com.android.application") {
        project.afterEvaluate { configureFallbackNdkVersion(this) }
    }
    plugins.withId("com.android.library") {
        project.afterEvaluate { configureFallbackNdkVersion(this) }
    }
    plugins.withId("com.android.test") {
        project.afterEvaluate { configureFallbackNdkVersion(this) }
    }

    val newSubprojectBuildDir: Directory = newBuildDir.dir(project.name)
    project.layout.buildDirectory.value(newSubprojectBuildDir)
}

