import 'package:flutter/foundation.dart';

/// Point-in-time logging for MapKit picker flow (debug only; low noise).
class YandexMapPlacePickerDiagnostics {
  YandexMapPlacePickerDiagnostics._();

  static void log(String phase, {String? detail}) {
    if (!kDebugMode) return;
    final t = DateTime.now().toIso8601String();
    final d = detail != null ? ' | $detail' : '';
    debugPrint('[YandexMapPicker $t] $phase$d');
  }
}
