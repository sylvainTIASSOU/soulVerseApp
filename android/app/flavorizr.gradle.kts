import com.android.build.gradle.AppExtension

val android = project.extensions.getByType(AppExtension::class.java)

android.apply {
    flavorDimensions("flavor-type")

    productFlavors {
        create("development") {
            dimension = "flavor-type"
            applicationId = "com.soulverse.co.dev"
            resValue(type = "string", name = "app_name", value = "[DEV] SoulVerse")
        }
        create("staging") {
            dimension = "flavor-type"
            applicationId = "com.soulverse.co.staging"
            resValue(type = "string", name = "app_name", value = "[STG] SoulVerse")
        }
        create("production") {
            dimension = "flavor-type"
            applicationId = "com.soulverse.co"
            resValue(type = "string", name = "app_name", value = "SoulVerse")
        }
    }
}