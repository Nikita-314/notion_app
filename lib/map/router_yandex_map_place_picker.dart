import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:notion_app/application/map/map_picker_initial_camera_resolver.dart';
import 'package:notion_app/core/map/yandex_mapkit_android_config.dart';
import 'package:notion_app/core/map/yandex_map_place_picker_diagnostics.dart';
import 'package:notion_app/core/routing/root_navigator_key.dart';
import 'package:notion_app/domain/map/map_picker_location_strategy.dart';
import 'package:notion_app/domain/map/map_picker_position_hint_kind.dart';
import 'package:notion_app/domain/map/yandex_map_place_selection.dart';
import 'package:notion_app/map/yandex_map_place_picker_contract.dart';

/// Launches the registered GoRouter placeholder route and awaits a selection.
class RouterYandexMapPlacePicker implements YandexMapPlacePickerContract {
  RouterYandexMapPlacePicker({MapPickerInitialCameraResolver? resolver})
      : _resolver = resolver ?? MapPickerInitialCameraResolver();

  final MapPickerInitialCameraResolver _resolver;

  @override
  Future<YandexMapPlaceSelection?> pickPlace(
    BuildContext context, {
    required double initialLatitude,
    required double initialLongitude,
    required double initialRadiusMeters,
    MapPickerLocationStrategy locationStrategy =
        MapPickerLocationStrategy.useSavedGeofenceCoordinates,
  }) async {
    // Modal bottom sheets (geofence editor) sit above the navigator that owns
    // [context]. Using the GoRouter root navigator avoids routing onto the
    // sheet overlay / wrong navigator and prevents failed or unstable pushes.
    final rootCtx = rootNavigatorKey.currentContext;
    final nav =
        (rootCtx != null && rootCtx.mounted) ? rootCtx : context;
    if (!nav.mounted) return null;

    if (defaultTargetPlatform == TargetPlatform.android) {
      YandexMapPlacePickerDiagnostics.log('preflight:start');
      final ok = await YandexMapKitAndroidConfig.hasConfiguredApiKeyInGradle();
      YandexMapPlacePickerDiagnostics.log(
        'preflight:done',
        detail: 'gradleKeyConfigured=$ok',
      );
      if (!nav.mounted) return null;
      if (!ok) {
        // Native [MainApplication] still sets a non-empty MapKit API key placeholder
        // when Gradle’s value is blank, so opening the route in debug is usually safe.
        // Release builds must ship a real key in gradle.properties (or store).
        if (kReleaseMode) {
          YandexMapPlacePickerDiagnostics.log(
            'preflight:block',
            detail: 'set YANDEX_MAPKIT_API_KEY in android/gradle.properties',
          );
          ScaffoldMessenger.maybeOf(nav)?.showSnackBar(
            const SnackBar(
              content: Text(
                'Карта недоступна: задайте YANDEX_MAPKIT_API_KEY в android/gradle.properties.',
              ),
              duration: Duration(seconds: 5),
            ),
          );
          return null;
        }
        YandexMapPlacePickerDiagnostics.log(
          'preflight:warn',
          detail:
              'empty Gradle key — opening map in debug only; set YANDEX_MAPKIT_API_KEY for release',
        );
      }
    }

    try {
      YandexMapPlacePickerDiagnostics.log('resolveCamera:start');
      final resolved = await _resolver.resolve(
        strategy: locationStrategy,
        formLatitude: initialLatitude,
        formLongitude: initialLongitude,
        formRadiusMeters: initialRadiusMeters,
      );
      YandexMapPlacePickerDiagnostics.log('resolveCamera:done');
      if (!nav.mounted) return null;
      YandexMapPlacePickerDiagnostics.log('pushNamed:start');
      final result = await nav.pushNamed<YandexMapPlaceSelection?>(
        'yandexMapPicker',
        extra: YandexMapPickerRouteArgs(
          initialLatitude: resolved.latitude,
          initialLongitude: resolved.longitude,
          initialRadiusMeters: resolved.radiusMeters,
          hintKind: resolved.hintKind,
        ),
      );
      if (nav.mounted) {
        YandexMapPlacePickerDiagnostics.log(
          'pushNamed:done',
          detail: 'hasSelection=${result != null}',
        );
      }
      return result;
    } catch (e, st) {
      assert(() {
        debugPrint('RouterYandexMapPlacePicker: $e');
        debugPrint('$st');
        return true;
      }());
      return null;
    }
  }
}

/// Passed via [GoRouterState.extra] to the picker screen.
class YandexMapPickerRouteArgs {
  const YandexMapPickerRouteArgs({
    required this.initialLatitude,
    required this.initialLongitude,
    required this.initialRadiusMeters,
    this.hintKind = MapPickerPositionHintKind.none,
  });

  final double initialLatitude;
  final double initialLongitude;
  final double initialRadiusMeters;

  /// Context for a single delicate hint banner (see [MapPickerPositionHintKindRu]).
  final MapPickerPositionHintKind hintKind;
}
