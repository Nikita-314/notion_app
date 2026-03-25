import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:notion_app/core/map/mapkit_key_diagnostics.dart';

/// Android bridge for MapKit API key wiring checks.
class YandexMapKitAndroidConfig {
  YandexMapKitAndroidConfig._();

  static const _channel = MethodChannel('notion_app/yandex_mapkit');

  /// `true` when `android/gradle.properties` has non-empty `YANDEX_MAPKIT_API_KEY`.
  /// On non-Android platforms always returns `true`.
  static Future<bool> hasConfiguredApiKeyInGradle() async {
    if (kIsWeb) return true;
    if (defaultTargetPlatform != TargetPlatform.android) return true;
    try {
      final v =
          await _channel.invokeMethod<bool>('isYandexMapKitApiKeyConfigured');
      return v ?? false;
    } catch (e, st) {
      debugPrint('YandexMapKitAndroidConfig: $e\n$st');
      return false;
    }
  }

  /// Gradle → BuildConfig → MapKit (lengths and flags only; no secret).
  static Future<MapKitAndroidKeyDiagnostics?> fetchKeyDiagnostics() async {
    if (kIsWeb) return null;
    if (defaultTargetPlatform != TargetPlatform.android) return null;
    try {
      final raw = await _channel.invokeMethod<Object?>('getMapKitKeyDiagnostics');
      return MapKitAndroidKeyDiagnostics.tryParse(raw);
    } catch (e, st) {
      debugPrint('YandexMapKitAndroidConfig.fetchKeyDiagnostics: $e\n$st');
      return null;
    }
  }
}
