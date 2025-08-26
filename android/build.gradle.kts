allprojects {
    repositories {
        google()
        mavenCentral()
    }
}

// đặt lại build dir về ngoài /android
val newBuildDir = rootProject.layout.buildDirectory.dir("../../build").get()
rootProject.layout.buildDirectory.set(newBuildDir)

subprojects {
    // mỗi module con build về cùng thư mục cha
    val newSubprojectBuildDir = newBuildDir.dir(project.name)
    project.layout.buildDirectory.set(newSubprojectBuildDir)

    // đảm bảo app build trước (nếu có phụ thuộc)
    evaluationDependsOn(":app")
}

tasks.register<Delete>("clean") {
    delete(rootProject.layout.buildDirectory)
}
