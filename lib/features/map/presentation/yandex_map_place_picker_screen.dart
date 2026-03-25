import 'package:flutter/foundation.dart' show kDebugMode;
import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:go_router/go_router.dart';
import 'package:notion_app/core/map/yandex_map_place_picker_diagnostics.dart';
import 'package:notion_app/core/map/yandex_mapkit_android_config.dart';
import 'package:notion_app/core/theme/journal_colors.dart';
import 'package:notion_app/domain/map/map_picker_position_hint_kind.dart';
import 'package:notion_app/domain/map/yandex_map_place_selection.dart';
import 'package:notion_app/map/router_yandex_map_place_picker.dart';
import 'package:yandex_mapkit/yandex_mapkit.dart';

/// Full-screen Yandex MapKit picker: pan to choose center, slider for radius.
///
/// Requires native API key initialization (see Android [MainApplication]).
///
/// Camera updates no longer call [setState] on every frame — only when the camera
/// movement [finished], to avoid rebuilding the platform [YandexMap] hundreds of
/// times per gesture (a common source of jank / ANR with MapKit).
class YandexMapPlacePickerScreen extends StatefulWidget {
  const YandexMapPlacePickerScreen({
    super.key,
    required this.args,
  });

  final YandexMapPickerRouteArgs args;

  @override
  State<YandexMapPlacePickerScreen> createState() =>
      _YandexMapPlacePickerScreenState();
}

class _YandexMapPlacePickerScreenState extends State<YandexMapPlacePickerScreen> {
  static const _circleId = MapObjectId('geofence_radius_preview');

  late Point _center;
  late double _radiusMeters;
  List<MapObject> _mapObjects = const [];
  YandexMapController? _mapController;
  bool _locatingDevice = false;
  bool _positionHintDismissed = false;

  /// Ignores [onCameraPositionChanged] while the native map still reports its default
  /// camera — avoids a visible jump of the geofence circle before [moveCamera] completes.
  bool _ignoreCameraUntilInitialMove = true;

  @override
  void initState() {
    super.initState();
    YandexMapPlacePickerDiagnostics.log('screen:initState');
    _center = Point(
      latitude: widget.args.initialLatitude,
      longitude: widget.args.initialLongitude,
    );
    _radiusMeters = widget.args.initialRadiusMeters.clamp(20, 2000);
    _mapObjects = [_buildCircle()];
    WidgetsBinding.instance.addPostFrameCallback((_) => _loadKeyDiagnostics());
  }

  Future<void> _loadKeyDiagnostics() async {
    final d = await YandexMapKitAndroidConfig.fetchKeyDiagnostics();
    if (!mounted) return;
    if (kDebugMode) {
      d?.debugLog();
    }
  }

  CircleMapObject _buildCircle() {
    return CircleMapObject(
      mapId: _circleId,
      circle: Circle(center: _center, radius: _radiusMeters),
      strokeWidth: 2,
      strokeColor: JournalColors.accentLine.withValues(alpha: 0.95),
      fillColor: JournalColors.accentSoft.withValues(alpha: 0.18),
      isGeodesic: false,
    );
  }

  void _onCameraPositionChanged(
    CameraPosition position,
    CameraUpdateReason reason,
    bool finished,
  ) {
    if (_ignoreCameraUntilInitialMove) {
      return;
    }
    _center = position.target;
    if (!finished) {
      return;
    }
    setState(() {
      _mapObjects = [_buildCircle()];
    });
  }

  Future<void> _onMapCreated(YandexMapController controller) async {
    _mapController = controller;
    YandexMapPlacePickerDiagnostics.log('onMapCreated');
    if (!mounted) return;
    YandexMapPlacePickerDiagnostics.log('moveCamera:start');
    try {
      // No [MapAnimation] — native MapKit applies the position in one step (see plugin
      // Android [YandexMapController.move]: null animation => map.move(position)).
      await controller.moveCamera(
        CameraUpdate.newCameraPosition(
          CameraPosition(
            target: Point(
              latitude: widget.args.initialLatitude,
              longitude: widget.args.initialLongitude,
            ),
            zoom: 15,
          ),
        ),
      );
    } catch (_) {
      // Rare platform failure — still unlock camera callbacks and circle.
    } finally {
      if (mounted) {
        YandexMapPlacePickerDiagnostics.log('moveCamera:done');
        setState(() {
          _ignoreCameraUntilInitialMove = false;
          _center = Point(
            latitude: widget.args.initialLatitude,
            longitude: widget.args.initialLongitude,
          );
          _mapObjects = [_buildCircle()];
        });
      }
    }
  }

  void _confirm() {
    if (!context.mounted) return;
    context.pop(
      YandexMapPlaceSelection(
        latitude: _center.latitude,
        longitude: _center.longitude,
        radiusMeters: _radiusMeters,
        placeLabel: 'Точка на карте',
        addressLine: null,
      ),
    );
  }

  Future<void> _centerOnDeviceLocation() async {
    final controller = _mapController;
    if (controller == null) return;
    setState(() => _locatingDevice = true);
    try {
      final svc = await Geolocator.isLocationServiceEnabled();
      if (!svc) {
        if (!mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Включите службы геолокации в настройках устройства'),
          ),
        );
        return;
      }
      var perm = await Geolocator.checkPermission();
      if (perm == LocationPermission.denied) {
        perm = await Geolocator.requestPermission();
      }
      if (perm == LocationPermission.denied) {
        if (!mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Нужен доступ к геолокации')),
        );
        return;
      }
      if (perm == LocationPermission.deniedForever) {
        if (!mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Разрешите геолокацию в настройках приложения'),
          ),
        );
        return;
      }
      final pos = await Geolocator.getCurrentPosition();
      await controller.moveCamera(
        CameraUpdate.newCameraPosition(
          CameraPosition(
            target: Point(
              latitude: pos.latitude,
              longitude: pos.longitude,
            ),
            zoom: 15,
          ),
        ),
      );
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Не удалось определить местоположение'),
        ),
      );
    } finally {
      if (mounted) setState(() => _locatingDevice = false);
    }
  }

  IconData _hintIcon(MapPickerPositionHintKind kind) {
    switch (kind) {
      case MapPickerPositionHintKind.none:
        return Icons.place_outlined;
      case MapPickerPositionHintKind.savedPlace:
        return Icons.edit_location_alt_outlined;
      case MapPickerPositionHintKind.deviceLocation:
        return Icons.near_me_rounded;
      case MapPickerPositionHintKind.locationUnavailable:
        return Icons.location_off_outlined;
    }
  }

  Widget? _buildPositionHintBanner(ThemeData theme) {
    if (_positionHintDismissed) return null;
    final kind = widget.args.hintKind;
    final text = kind.shortMessageRu;
    if (text == null || text.isEmpty) return null;
    final isFallback = kind == MapPickerPositionHintKind.locationUnavailable;
    return Material(
      color: isFallback
          ? const Color(0xFFFFF5F0).withValues(alpha: 0.96)
          : JournalColors.paperMuted.withValues(alpha: 0.92),
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(12, 10, 8, 10),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(
              _hintIcon(kind),
              color: isFallback
                  ? JournalColors.inkSecondary
                  : JournalColors.accentLine,
              size: 20,
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                text,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: JournalColors.inkSecondary,
                  height: 1.35,
                  fontWeight: kind == MapPickerPositionHintKind.savedPlace
                      ? FontWeight.w400
                      : null,
                ),
              ),
            ),
            IconButton(
              onPressed: () => setState(() => _positionHintDismissed = true),
              icon: const Icon(Icons.close_rounded, size: 20),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    YandexMapPlacePickerDiagnostics.log('screen:build');
    final theme = Theme.of(context);
    final Widget? positionHintBanner = _buildPositionHintBanner(theme);
    return Scaffold(
      backgroundColor: JournalColors.paperBackground,
      body: Stack(
        fit: StackFit.expand,
        children: [
          YandexMap(
            onMapCreated: _onMapCreated,
            onCameraPositionChanged: _onCameraPositionChanged,
            mapObjects: _mapObjects,
            nightModeEnabled: theme.brightness == Brightness.dark,
          ),
          SafeArea(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                ?positionHintBanner,
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 4),
                  child: Row(
                    children: [
                      IconButton(
                        onPressed: () {
                          if (!context.mounted) return;
                          context.pop();
                        },
                        style: IconButton.styleFrom(
                          backgroundColor: JournalColors.paperSurface.withValues(
                            alpha: 0.92,
                          ),
                        ),
                        icon: const Icon(Icons.close_rounded),
                      ),
                      const Spacer(),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Positioned(
            right: 12,
            bottom: MediaQuery.paddingOf(context).bottom + 200,
            child: Material(
              color: JournalColors.paperSurface.withValues(alpha: 0.96),
              elevation: 8,
              shadowColor: JournalColors.shadow.withValues(alpha: 0.18),
              borderRadius: BorderRadius.circular(16),
              child: InkWell(
                borderRadius: BorderRadius.circular(16),
                onTap: _locatingDevice ? null : _centerOnDeviceLocation,
                child: SizedBox(
                  width: 52,
                  height: 52,
                  child: _locatingDevice
                      ? const Padding(
                          padding: EdgeInsets.all(14),
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : Icon(
                          Icons.my_location_rounded,
                          color: JournalColors.accentLine.withValues(alpha: 0.95),
                        ),
                ),
              ),
            ),
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: SafeArea(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
                child: Material(
                  color: JournalColors.paperSurface.withValues(alpha: 0.96),
                  elevation: 10,
                  shadowColor: JournalColors.shadow.withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(20),
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(18, 14, 18, 14),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Text(
                          'Точка и радиус',
                          style: theme.textTheme.titleSmall?.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          '${_center.latitude.toStringAsFixed(5)}, '
                          '${_center.longitude.toStringAsFixed(5)}',
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: JournalColors.inkSecondary,
                            fontFeatures: const [FontFeature.tabularFigures()],
                          ),
                        ),
                        const SizedBox(height: 12),
                        Row(
                          children: [
                            Text(
                              '${_radiusMeters.round()} м',
                              style: theme.textTheme.labelLarge?.copyWith(
                                color: JournalColors.inkTertiary,
                              ),
                            ),
                            Expanded(
                              child: Slider(
                                min: 20,
                                max: 2000,
                                divisions: 99,
                                value: _radiusMeters.clamp(20, 2000),
                                onChanged: (v) {
                                  setState(() {
                                    _radiusMeters = v;
                                    _mapObjects = [_buildCircle()];
                                  });
                                },
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Перемещайте карту — центр круга — ваша точка. Адрес можно уточнить позже.',
                          style: theme.textTheme.labelSmall?.copyWith(
                            color: JournalColors.inkTertiary,
                            height: 1.35,
                          ),
                        ),
                        const SizedBox(height: 12),
                        FilledButton(
                          onPressed: _confirm,
                          child: const Text('Подтвердить точку'),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
