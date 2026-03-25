package com.example.notion_app

import android.app.Application
import android.util.Log
import com.yandex.mapkit.MapKitFactory

/**
 * MapKit Mobile SDK requires [MapKitFactory.setApiKey] before
 * [MapKitFactory.initialize] (the Flutter plugin calls initialize in
 * [io.flutter.embedding.engine.plugins.FlutterPlugin.onAttachedToEngine]).
 *
 * If the API key string is empty, we still pass a non-empty placeholder so
 * initialization order stays valid — [MapKitFactory.setApiKey] is always invoked.
 */
class MainApplication : Application() {
  override fun onCreate() {
    super.onCreate()
    val keyFromGradle = BuildConfig.YANDEX_MAPKIT_API_KEY
    if (BuildConfig.DEBUG) {
      Log.i(
        TAG,
        "BuildConfig.YANDEX_MAPKIT_API_KEY: empty=${keyFromGradle.isBlank()} " +
          "length=${keyFromGradle.length} " +
          "source=project.findProperty(YANDEX_MAPKIT_API_KEY) in gradle.properties " +
          "→ app/build.gradle.kts buildConfigField → BuildConfig",
      )
    }
    val apiKey = keyFromGradle.ifBlank { PLACEHOLDER_MAPKIT_KEY }
    MapKitFactory.setApiKey(apiKey)
    MapKitFactory.setLocale("ru_RU")
    if (BuildConfig.DEBUG) {
      Log.i(
        TAG,
        "MapKitFactory.setApiKey applied: effectiveLength=${apiKey.length} " +
          "usedPlaceholderFallback=${keyFromGradle.isBlank()} " +
          "(never logs key material)",
      )
    }
  }

  companion object {
    private const val TAG = "NotionMapKit"

    private const val PLACEHOLDER_MAPKIT_KEY =
      "REPLACE_WITH_YANDEX_MAPKIT_KEY_IN_GRADLE_PROPERTIES"
  }
}
