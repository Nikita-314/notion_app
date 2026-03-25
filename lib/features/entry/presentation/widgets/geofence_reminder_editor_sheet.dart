import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:notion_app/core/providers/saved_geofence_places_providers.dart';
import 'package:notion_app/core/theme/journal_colors.dart';
import 'package:notion_app/domain/map/saved_geofence_place.dart';
import 'package:notion_app/domain/map/yandex_map_place_selection.dart';
import 'package:notion_app/domain/reminder/reminder_payload.dart';

/// Geofence editor: map-first, saved places, enter/exit delays, manual tuning tucked away.
class GeofenceReminderEditorSheet extends ConsumerStatefulWidget {
  const GeofenceReminderEditorSheet({
    super.key,
    required this.initial,
    required this.onApply,
    required this.onPickFromMap,
  });

  final GeofenceReminderPayload initial;
  final ValueChanged<GeofenceReminderPayload> onApply;

  /// Uses the latest coordinates from the sheet as map entry hints.
  final Future<YandexMapPlaceSelection?> Function(
    double initialLatitude,
    double initialLongitude,
    double initialRadiusMeters,
  ) onPickFromMap;

  @override
  ConsumerState<GeofenceReminderEditorSheet> createState() =>
      _GeofenceReminderEditorSheetState();
}

class _GeofenceReminderEditorSheetState
    extends ConsumerState<GeofenceReminderEditorSheet> {
  late final TextEditingController _label;
  late final TextEditingController _address;
  late final TextEditingController _lat;
  late final TextEditingController _lng;
  late final TextEditingController _radius;
  late final TextEditingController _enterDelay;
  late final TextEditingController _exitDelay;
  late bool _enter;
  late bool _exit;
  bool _manualOpen = false;

  @override
  void initState() {
    super.initState();
    final i = widget.initial;
    _label = TextEditingController(text: i.placeLabel);
    _address = TextEditingController(text: i.addressLine ?? '');
    _lat = TextEditingController(text: i.latitude.toString());
    _lng = TextEditingController(text: i.longitude.toString());
    _radius = TextEditingController(text: i.radiusMeters.round().toString());
    _enterDelay = TextEditingController(text: i.enterDelayMinutes.toString());
    _exitDelay = TextEditingController(text: i.exitDelayMinutes.toString());
    _enter = i.triggerOnEnter;
    _exit = i.triggerOnExit;
  }

  @override
  void dispose() {
    _label.dispose();
    _address.dispose();
    _lat.dispose();
    _lng.dispose();
    _radius.dispose();
    _enterDelay.dispose();
    _exitDelay.dispose();
    super.dispose();
  }

  Future<void> _pickMap() async {
    final lat = double.tryParse(_lat.text.replaceAll(',', '.')) ??
        widget.initial.latitude;
    final lng = double.tryParse(_lng.text.replaceAll(',', '.')) ??
        widget.initial.longitude;
    final r = double.tryParse(
          _radius.text.replaceAll(',', '.').replaceAll(' ', ''),
        ) ??
        widget.initial.radiusMeters;
    final place = await widget.onPickFromMap(lat, lng, r);
    if (!mounted) return;
    if (place == null) return;
    setState(() {
      _label.text = place.placeLabel ?? _label.text;
      _address.text = place.addressLine ?? _address.text;
      _lat.text = place.latitude.toString();
      _lng.text = place.longitude.toString();
      _radius.text = place.radiusMeters.round().toString();
    });
  }

  Future<void> _applySavedPlace(SavedGeofencePlace p) async {
    setState(() {
      _label.text = p.label;
      if (p.addressLine != null && p.addressLine!.trim().isNotEmpty) {
        _address.text = p.addressLine!;
      }
      _lat.text = p.latitude.toString();
      _lng.text = p.longitude.toString();
      _radius.text = p.radiusMeters.round().toString();
    });
  }

  Future<void> _saveCurrentAsPlace() async {
    final lat = double.tryParse(_lat.text.replaceAll(',', '.'));
    final lng = double.tryParse(_lng.text.replaceAll(',', '.'));
    final r = double.tryParse(
      _radius.text.replaceAll(',', '.').replaceAll(' ', ''),
    );
    if (lat == null || lng == null || r == null) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Сначала задайте точку на карте')),
      );
      return;
    }
    final name = _label.text.trim().isEmpty ? 'Место' : _label.text.trim();
    await ref.read(savedGeofencePlacesProvider.notifier).addFromCurrent(
          label: name,
          latitude: lat,
          longitude: lng,
          radiusMeters: r,
          addressLine:
              _address.text.trim().isEmpty ? null : _address.text.trim(),
        );
    if (!mounted) return;
    HapticFeedback.lightImpact();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        behavior: SnackBarBehavior.floating,
        content: Text('«$name» сохранено'),
      ),
    );
  }

  Future<void> _removeSaved(String id) async {
    await ref.read(savedGeofencePlacesProvider.notifier).remove(id);
    if (!mounted) return;
    HapticFeedback.selectionClick();
  }

  void _submit() {
    final lat = double.tryParse(_lat.text.replaceAll(',', '.'));
    final lng = double.tryParse(_lng.text.replaceAll(',', '.'));
    final r = double.tryParse(
      _radius.text.replaceAll(',', '.').replaceAll(' ', ''),
    );
    if (lat == null || lng == null || r == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Проверьте координаты и радиус')),
      );
      return;
    }
    if (!_enter && !_exit) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Выберите вход и/или выход из зоны')),
      );
      return;
    }
    final ed = int.tryParse(_enterDelay.text.trim()) ?? 0;
    final xd = int.tryParse(_exitDelay.text.trim()) ?? 0;
    widget.onApply(
      GeofenceReminderPayload(
        placeLabel: _label.text.trim().isEmpty ? 'Место' : _label.text.trim(),
        latitude: lat,
        longitude: lng,
        radiusMeters: r,
        triggerOnEnter: _enter,
        triggerOnExit: _exit,
        addressLine:
            _address.text.trim().isEmpty ? null : _address.text.trim(),
        enterDelayMinutes: ed.clamp(0, 24 * 60),
        exitDelayMinutes: xd.clamp(0, 24 * 60),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final bottom = MediaQuery.viewInsetsOf(context).bottom;
    final savedAsync = ref.watch(savedGeofencePlacesProvider);

    return Padding(
      padding: EdgeInsets.only(bottom: bottom),
      child: Container(
        margin: const EdgeInsets.fromLTRB(10, 0, 10, 12),
        constraints: BoxConstraints(
          maxHeight: MediaQuery.sizeOf(context).height * 0.9,
        ),
        decoration: BoxDecoration(
          color: JournalColors.paperSurface,
          borderRadius: BorderRadius.circular(24),
          boxShadow: [
            BoxShadow(
              color: JournalColors.shadow.withValues(alpha: 0.16),
              blurRadius: 28,
              offset: const Offset(0, 14),
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SizedBox(height: 10),
            Center(
              child: Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: JournalColors.paperMuted,
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 16, 12, 4),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      'Место',
                      style: theme.textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  IconButton(
                    onPressed: () => Navigator.pop(context),
                    icon: Icon(
                      Icons.close_rounded,
                      color: JournalColors.inkTertiary,
                    ),
                  ),
                ],
              ),
            ),
            Flexible(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(
                      'Карта — основной способ задать точку; сохранённые места можно выбрать без карты.',
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: JournalColors.inkTertiary,
                        height: 1.4,
                      ),
                    ),
                    const SizedBox(height: 14),
                    Material(
                      color: JournalColors.paperMuted.withValues(alpha: 0.35),
                      borderRadius: BorderRadius.circular(16),
                      child: InkWell(
                        borderRadius: BorderRadius.circular(16),
                        onTap: _pickMap,
                        child: Padding(
                          padding: const EdgeInsets.all(14),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Icon(
                                Icons.map_outlined,
                                color: JournalColors.accentLine
                                    .withValues(alpha: 0.95),
                                size: 26,
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Выбранная точка',
                                      style: theme.textTheme.labelMedium
                                          ?.copyWith(
                                        color: JournalColors.inkTertiary,
                                      ),
                                    ),
                                    const SizedBox(height: 6),
                                    Text(
                                      _label.text.trim().isEmpty
                                          ? 'Нажмите, чтобы выбрать на карте'
                                          : _label.text.trim(),
                                      style: theme.textTheme.titleSmall
                                          ?.copyWith(
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      '${_lat.text.trim()} · ${_lng.text.trim()} · '
                                      '${_radius.text.trim()} м',
                                      style: theme.textTheme.bodySmall?.copyWith(
                                        color: JournalColors.inkSecondary,
                                      ),
                                    ),
                                    if (_address.text.trim().isNotEmpty) ...[
                                      const SizedBox(height: 4),
                                      Text(
                                        _address.text.trim(),
                                        style: theme.textTheme.labelSmall
                                            ?.copyWith(
                                          color: JournalColors.inkTertiary,
                                          height: 1.3,
                                        ),
                                      ),
                                    ],
                                  ],
                                ),
                              ),
                              Icon(
                                Icons.chevron_right_rounded,
                                color: JournalColors.inkTertiary,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    savedAsync.when(
                      data: (places) {
                        if (places.isEmpty) {
                          return const SizedBox.shrink();
                        }
                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Text(
                              'Сохранённые места',
                              style: theme.textTheme.labelMedium?.copyWith(
                                color: JournalColors.inkTertiary,
                                letterSpacing: 0.3,
                              ),
                            ),
                            const SizedBox(height: 8),
                            ...places.map(
                              (p) => Padding(
                                padding: const EdgeInsets.only(bottom: 8),
                                child: Material(
                                  color: JournalColors.paperMuted
                                      .withValues(alpha: 0.28),
                                  borderRadius: BorderRadius.circular(14),
                                  child: InkWell(
                                    borderRadius: BorderRadius.circular(14),
                                    onTap: () => _applySavedPlace(p),
                                    child: Padding(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 12,
                                        vertical: 10,
                                      ),
                                      child: Row(
                                        children: [
                                          Icon(
                                            Icons.bookmark_outline_rounded,
                                            size: 20,
                                            color: JournalColors.inkSecondary,
                                          ),
                                          const SizedBox(width: 10),
                                          Expanded(
                                            child: Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Text(
                                                  p.label,
                                                  style: theme
                                                      .textTheme.titleSmall
                                                      ?.copyWith(
                                                    fontWeight: FontWeight.w600,
                                                  ),
                                                ),
                                                if (p.addressLine != null &&
                                                    p.addressLine!
                                                        .trim()
                                                        .isNotEmpty)
                                                  Text(
                                                    p.addressLine!.trim(),
                                                    maxLines: 1,
                                                    overflow:
                                                        TextOverflow.ellipsis,
                                                    style: theme
                                                        .textTheme.labelSmall
                                                        ?.copyWith(
                                                      color: JournalColors
                                                          .inkTertiary,
                                                    ),
                                                  ),
                                              ],
                                            ),
                                          ),
                                          IconButton(
                                            tooltip: 'Удалить',
                                            onPressed: () => _removeSaved(p.id),
                                            icon: Icon(
                                              Icons.delete_outline_rounded,
                                              size: 20,
                                              color: JournalColors.inkTertiary,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        );
                      },
                      loading: () => const SizedBox.shrink(),
                      error: (e, st) => const SizedBox.shrink(),
                    ),
                    Align(
                      alignment: Alignment.centerLeft,
                      child: TextButton.icon(
                        onPressed: _saveCurrentAsPlace,
                        icon: Icon(
                          Icons.add_location_alt_outlined,
                          size: 18,
                          color: JournalColors.accentLine.withValues(alpha: 0.9),
                        ),
                        label: const Text('Сохранить текущую точку'),
                        style: TextButton.styleFrom(
                          foregroundColor: JournalColors.accentLine,
                        ),
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Вход или выход',
                      style: theme.textTheme.labelMedium?.copyWith(
                        color: JournalColors.inkTertiary,
                        letterSpacing: 0.3,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: [
                        FilterChip(
                          label: const Text('При входе'),
                          selected: _enter,
                          onSelected: (v) => setState(() => _enter = v),
                          showCheckmark: false,
                          selectedColor:
                              JournalColors.accentSoft.withValues(alpha: 0.22),
                        ),
                        FilterChip(
                          label: const Text('При выходе'),
                          selected: _exit,
                          onSelected: (v) => setState(() => _exit = v),
                          showCheckmark: false,
                          selectedColor:
                              JournalColors.accentSoft.withValues(alpha: 0.22),
                        ),
                      ],
                    ),
                    const SizedBox(height: 14),
                    Row(
                      children: [
                        Expanded(
                          child: TextField(
                            controller: _enterDelay,
                            keyboardType: TextInputType.number,
                            inputFormatters: [
                              FilteringTextInputFormatter.digitsOnly,
                            ],
                            onChanged: (_) => setState(() {}),
                            decoration: InputDecoration(
                              labelText: 'Задержка после входа, мин',
                              border: const OutlineInputBorder(),
                              isDense: true,
                              helperText: _enter
                                  ? 'Через сколько минут напомнить после входа'
                                  : 'Включите «При входе»',
                              helperMaxLines: 2,
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: TextField(
                            controller: _exitDelay,
                            keyboardType: TextInputType.number,
                            inputFormatters: [
                              FilteringTextInputFormatter.digitsOnly,
                            ],
                            onChanged: (_) => setState(() {}),
                            decoration: InputDecoration(
                              labelText: 'Задержка после выхода, мин',
                              border: const OutlineInputBorder(),
                              isDense: true,
                              helperText: _exit
                                  ? 'Через сколько минут напомнить после выхода'
                                  : 'Включите «При выходе»',
                              helperMaxLines: 2,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Material(
                      color: JournalColors.paperMuted.withValues(alpha: 0.2),
                      borderRadius: BorderRadius.circular(16),
                      child: InkWell(
                        borderRadius: BorderRadius.circular(16),
                        onTap: () => setState(() => _manualOpen = !_manualOpen),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 12,
                          ),
                          child: Row(
                            children: [
                              Icon(
                                Icons.tune_rounded,
                                size: 20,
                                color: JournalColors.inkSecondary,
                              ),
                              const SizedBox(width: 10),
                              Expanded(
                                child: Text(
                                  _manualOpen
                                      ? 'Скрыть ручной ввод'
                                      : 'Точная настройка · координаты, радиус, адрес',
                                  style: theme.textTheme.bodyMedium?.copyWith(
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ),
                              Icon(
                                _manualOpen
                                    ? Icons.expand_less_rounded
                                    : Icons.expand_more_rounded,
                                color: JournalColors.inkTertiary,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    if (_manualOpen) ...[
                      const SizedBox(height: 14),
                      TextField(
                        controller: _label,
                        onChanged: (_) => setState(() {}),
                        decoration: const InputDecoration(
                          labelText: 'Название места',
                          border: OutlineInputBorder(),
                          isDense: true,
                        ),
                      ),
                      const SizedBox(height: 10),
                      TextField(
                        controller: _address,
                        onChanged: (_) => setState(() {}),
                        decoration: const InputDecoration(
                          labelText: 'Адрес (вручную)',
                          border: OutlineInputBorder(),
                          isDense: true,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Row(
                        children: [
                          Expanded(
                            child: TextField(
                              controller: _lat,
                              onChanged: (_) => setState(() {}),
                              keyboardType:
                                  const TextInputType.numberWithOptions(
                                signed: true,
                                decimal: true,
                              ),
                              decoration: const InputDecoration(
                                labelText: 'Широта',
                                border: OutlineInputBorder(),
                                isDense: true,
                              ),
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: TextField(
                              controller: _lng,
                              onChanged: (_) => setState(() {}),
                              keyboardType:
                                  const TextInputType.numberWithOptions(
                                signed: true,
                                decimal: true,
                              ),
                              decoration: const InputDecoration(
                                labelText: 'Долгота',
                                border: OutlineInputBorder(),
                                isDense: true,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      TextField(
                        controller: _radius,
                        onChanged: (_) => setState(() {}),
                        keyboardType: TextInputType.number,
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly,
                        ],
                        decoration: const InputDecoration(
                          labelText: 'Радиус, м',
                          border: OutlineInputBorder(),
                          isDense: true,
                          helperText: 'Зона вокруг точки',
                        ),
                      ),
                    ],
                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 16),
              child: FilledButton(
                onPressed: _submit,
                child: const Text('Готово'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
