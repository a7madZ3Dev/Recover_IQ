allprojects {
    repositories {
        google()
        mavenCentral()
    }
}

val newBuildDir: Directory =
    rootProject.layout.buildDirectory
        .dir("../../build")
        .get()
rootProject.layout.buildDirectory.value(newBuildDir)

subprojects {
    val newSubprojectBuildDir: Directory = newBuildDir.dir(project.name)
    project.layout.buildDirectory.value(newSubprojectBuildDir)
}
subprojects {
    project.evaluationDependsOn(":app")
}

// Patch: AGP 8+ requires an explicit namespace. Old pub packages (e.g.
// isar_flutter_libs 3.1.0+1) don't declare one, so we inject it from
// the package's declared group identifier. Using plugins.withId avoids
// the "already evaluated" error caused by evaluationDependsOn(":app").
subprojects {
    plugins.withId("com.android.library") {
        val android = extensions.findByName("android")
            as? com.android.build.gradle.LibraryExtension
        if (android != null && android.namespace == null) {
            android.namespace = project.group.toString()
        }
    }
}

// Patch: some pub packages (e.g. health 12.2.1) compile against an older
// Android API than their own dependencies require, which fails the AAR metadata
// check. Raise them to the API level the app compiles against. This affects
// compilation only, not which devices the app runs on.
val minPluginCompileSdk = 36
subprojects {
    plugins.withId("com.android.library") {
        extensions
            .getByType(com.android.build.api.variant.LibraryAndroidComponentsExtension::class.java)
            .finalizeDsl { android ->
                val current = android.compileSdk
                if (current != null && current < minPluginCompileSdk) {
                    android.compileSdk = minPluginCompileSdk
                }
            }
    }
}

tasks.register<Delete>("clean") {
    delete(rootProject.layout.buildDirectory)
}
