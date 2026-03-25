package com.example.notion_app

import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

class MainActivity : FlutterActivity() {
  override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
    super.configureFlutterEngine(flutterEngine)
    MethodChannel(
      flutterEngine.dartExecutor.binaryMessenger,
      "notion_app/yandex_mapkit",
    ).setMethodCallHandler { call, result ->
      when (call.method) {
        "isYandexMapKitApiKeyConfigured" ->
          result.success(BuildConfig.YANDEX_MAPKIT_API_KEY.isNotBlank())
        "getMapKitKeyDiagnostics" -> {
          val raw = BuildConfig.YANDEX_MAPKIT_API_KEY
          val placeholder =
            "REPLACE_WITH_YANDEX_MAPKIT_KEY_IN_GRADLE_PROPERTIES"
          val effective = raw.ifBlank { placeholder }
          result.success(
            mapOf(
              "rawPresent" to raw.isNotBlank(),
              "rawLength" to raw.length,
              "effectiveLength" to effective.length,
              "usesPlaceholderFallback" to raw.isBlank(),
              "source" to
                "gradle.properties → app/build.gradle.kts defaultConfig " +
                  "buildConfigField(YANDEX_MAPKIT_API_KEY) ← project.findProperty",
              "buildType" to BuildConfig.BUILD_TYPE,
              "debug" to BuildConfig.DEBUG,
            ),
          )
        }
        else -> result.notImplemented()
      }
    }
  }
}
