import 'package:flutter/foundation.dart';

/// Snapshot of how the MapKit API key is wired on Android (no secret material).
class MapKitAndroidKeyDiagnostics {
  const MapKitAndroidKeyDiagnostics({
    required this.rawPresent,
    required this.rawLength,
    required this.effectiveLength,
    required this.usesPlaceholderFallback,
    required this.source,
    required this.buildType,
    required this.isDebugBuild,
  });

  final bool rawPresent;
  final int rawLength;
  final int effectiveLength;

  /// True when [BuildConfig] had blank string and [MainApplication] used placeholder.
  final bool usesPlaceholderFallback;

  /// Human-readable wiring path (Gradle → BuildConfig).
  final String source;
  final String buildType;
  final bool isDebugBuild;

  static MapKitAndroidKeyDiagnostics? tryParse(Object? raw) {
    if (raw == null) return null;
    if (raw is! Map) return null;
    final m = Map<String, Object?>.from(raw);
    return MapKitAndroidKeyDiagnostics(
      rawPresent: m['rawPresent'] as bool? ?? false,
      rawLength: (m['rawLength'] as num?)?.toInt() ?? 0,
      effectiveLength: (m['effectiveLength'] as num?)?.toInt() ?? 0,
      usesPlaceholderFallback: m['usesPlaceholderFallback'] as bool? ?? false,
      source: m['source'] as String? ?? '',
      buildType: m['buildType'] as String? ?? '',
      isDebugBuild: m['debug'] as bool? ?? false,
    );
  }

  void debugLog() {
    if (!kDebugMode) return;
    debugPrint(
      '[MapKitKey] rawPresent=$rawPresent rawLen=$rawLength effectiveLen=$effectiveLength '
      'placeholderFallback=$usesPlaceholderFallback buildType=$buildType debug=$isDebugBuild '
      'source=$source',
    );
  }
}
