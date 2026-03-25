import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:notion_app/core/providers/saved_wifi_places_providers.dart';
import 'package:notion_app/core/theme/journal_colors.dart';
import 'package:notion_app/domain/reminder/reminder_payload.dart';
import 'package:notion_app/domain/wifi/current_wifi_network_snapshot.dart';
import 'package:notion_app/domain/wifi/saved_wifi_place.dart';
import 'package:notion_app/domain/wifi/wifi_network_option.dart';

/// Premium Wi‑Fi network selection: current + history + discreet manual fallback.
class WifiReminderPickerSheet extends ConsumerStatefulWidget {
  const WifiReminderPickerSheet({
    super.key,
    required this.initial,
    required this.options,
    required this.wifiSnapshot,
    required this.onApply,
  });

  final WifiReminderPayload initial;
  final List<WifiNetworkOption> options;
  final CurrentWifiNetworkSnapshot wifiSnapshot;
  final ValueChanged<WifiReminderPayload> onApply;

  @override
  ConsumerState<WifiReminderPickerSheet> createState() =>
      _WifiReminderPickerSheetState();
}

class _WifiReminderPickerSheetState extends ConsumerState<WifiReminderPickerSheet> {
  late final TextEditingController _ssidManual;
  late final TextEditingController _bssid;
  late final TextEditingController _label;
  late final TextEditingController _grace;
  late bool _connect;
  late bool _disconnect;
  late String _selectedSsid;
  bool _manualExpanded = false;
  bool _advancedOpen = false;

  @override
  void initState() {
    super.initState();
    final i = widget.initial;
    _selectedSsid = i.ssid.trim();
    _ssidManual = TextEditingController(text: i.ssid);
    _bssid = TextEditingController(text: i.bssid ?? '');
    _label = TextEditingController(text: i.label ?? '');
    _grace = TextEditingController(text: i.gracePeriodMinutes.toString());
    _connect = i.triggerOnConnect;
    _disconnect = i.triggerOnDisconnect;
    final inOptions =
        widget.options.any((o) => o.ssid.trim() == _selectedSsid);
    _manualExpanded = _selectedSsid.isNotEmpty && !inOptions;
    _advancedOpen = (_label.text.trim().isNotEmpty) ||
        (_bssid.text.trim().isNotEmpty);
  }

  @override
  void dispose() {
    _ssidManual.dispose();
    _bssid.dispose();
    _label.dispose();
    _grace.dispose();
    super.dispose();
  }

  void _selectNetwork(String ssid) {
    setState(() {
      _selectedSsid = ssid.trim();
      _ssidManual.text = _selectedSsid;
      _manualExpanded = false;
    });
  }

  void _selectSavedPlace(SavedWifiPlace place) {
    setState(() {
      _selectedSsid = place.ssid.trim();
      _ssidManual.text = _selectedSsid;
      _manualExpanded = false;
      _label.text = place.label;
    });
  }

  Future<void> _confirmRemoveSavedPlace(SavedWifiPlace place) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Удалить место?'),
        content: Text('«${place.label}» · ${place.ssid}'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Отмена'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Удалить'),
          ),
        ],
      ),
    );
    if (ok == true && mounted) {
      await ref.read(savedWifiPlacesRepositoryProvider).delete(place.id);
    }
  }

  Future<void> _promptSaveCurrentAsPlace() async {
    final ssid = widget.wifiSnapshot.ssid?.trim();
    if (ssid == null || ssid.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Нет активной Wi‑Fi сети')),
      );
      return;
    }
    final controller = TextEditingController();
    final name = await showDialog<String>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Название места'),
        content: TextField(
          controller: controller,
          autofocus: true,
          decoration: const InputDecoration(
            hintText: 'Например, офис',
            border: OutlineInputBorder(),
          ),
          onSubmitted: (v) => Navigator.pop(ctx, v.trim()),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Отмена'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, controller.text.trim()),
            child: const Text('Сохранить'),
          ),
        ],
      ),
    );
    controller.dispose();
    if (!mounted) return;
    if (name == null || name.isEmpty) return;
    await ref.read(savedWifiPlacesRepositoryProvider).addPlace(
          label: name,
          ssid: ssid,
        );
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Место «$name» сохранено')),
      );
    }
  }

  Widget _buildSavedPlacesSection(ThemeData theme) {
    final async = ref.watch(savedWifiPlacesProvider);
    return async.when(
      loading: () => const SizedBox.shrink(),
      error: (_, _) => const SizedBox.shrink(),
      data: (places) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _sectionLabel(theme, 'Сохранённые места'),
            const SizedBox(height: 6),
            if (places.isEmpty)
              Text(
                'Сохраните сеть с понятным именем — в списке будет имя, SSID останется внутри.',
                style: theme.textTheme.bodySmall?.copyWith(
                  color: JournalColors.inkTertiary,
                  height: 1.35,
                ),
              )
            else
              ...places.map(
                (p) => Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: _SavedPlaceTile(
                    place: p,
                    selected:
                        !_manualExpanded && _selectedSsid == p.ssid.trim(),
                    onTap: () => _selectSavedPlace(p),
                    onDelete: () => _confirmRemoveSavedPlace(p),
                  ),
                ),
              ),
            const SizedBox(height: 4),
            Align(
              alignment: Alignment.centerLeft,
              child: TextButton.icon(
                onPressed: _promptSaveCurrentAsPlace,
                icon: Icon(
                  Icons.add_location_alt_outlined,
                  size: 18,
                  color: JournalColors.accentLine.withValues(alpha: 0.9),
                ),
                label: Text(
                  'Сохранить текущую сеть',
                  style: theme.textTheme.labelLarge?.copyWith(
                    color: JournalColors.accentLine.withValues(alpha: 0.95),
                    fontWeight: FontWeight.w600,
                  ),
                ),
                style: TextButton.styleFrom(
                  visualDensity: VisualDensity.compact,
                  padding: EdgeInsets.zero,
                ),
              ),
            ),
            const SizedBox(height: 14),
          ],
        );
      },
    );
  }

  String get _effectiveSsid =>
      (_manualExpanded ? _ssidManual.text : _selectedSsid).trim();

  void _submit() {
    final ssid = _effectiveSsid;
    if (ssid.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Выберите сеть или введите SSID')),
      );
      return;
    }
    final g = int.tryParse(_grace.text.trim());
    if (g == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Укажите интервал ожидания (минуты)')),
      );
      return;
    }
    if (!_connect && !_disconnect) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Включите хотя бы одно условие')),
      );
      return;
    }
    widget.onApply(
      WifiReminderPayload(
        ssid: ssid,
        bssid: _bssid.text.trim().isEmpty ? null : _bssid.text.trim(),
        triggerOnConnect: _connect,
        triggerOnDisconnect: _disconnect,
        gracePeriodMinutes: g,
        label: _label.text.trim().isEmpty ? null : _label.text.trim(),
      ),
    );
  }

  List<Widget> _buildNetworkSections(ThemeData theme) {
    final current = widget.options
        .where((o) => o.kind == WifiNetworkOptionKind.current)
        .toList();
    final recent = widget.options
        .where((o) => o.kind == WifiNetworkOptionKind.recent)
        .toList();
    final out = <Widget>[];

    if (widget.options.isEmpty) {
      out.add(
        Text(
          'Нет сохранённых сетей. Ниже можно ввести SSID вручную.',
          style: theme.textTheme.bodySmall?.copyWith(
            color: JournalColors.inkTertiary,
            height: 1.35,
          ),
        ),
      );
      return out;
    }

    if (current.isNotEmpty) {
      out.add(_sectionLabel(theme, 'Текущая сеть'));
      out.add(const SizedBox(height: 6));
      for (final o in current) {
        out.add(
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: _NetworkTile(
              option: o,
              selected: !_manualExpanded && _selectedSsid == o.ssid,
              onTap: () => _selectNetwork(o.ssid),
            ),
          ),
        );
      }
    }

    if (recent.isNotEmpty) {
      if (current.isNotEmpty) out.add(const SizedBox(height: 8));
      out.add(_sectionLabel(theme, 'Недавние'));
      out.add(const SizedBox(height: 6));
      for (final o in recent) {
        out.add(
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: _NetworkTile(
              option: o,
              selected: !_manualExpanded && _selectedSsid == o.ssid,
              onTap: () => _selectNetwork(o.ssid),
            ),
          ),
        );
      }
    }

    return out;
  }

  Widget _sectionLabel(ThemeData theme, String text) {
    return Text(
      text,
      style: theme.textTheme.labelMedium?.copyWith(
        color: JournalColors.inkTertiary,
        letterSpacing: 0.35,
        fontWeight: FontWeight.w600,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final bottom = MediaQuery.viewInsetsOf(context).bottom;

    return Padding(
      padding: EdgeInsets.only(bottom: bottom),
      child: Container(
        margin: const EdgeInsets.fromLTRB(10, 0, 10, 12),
        constraints: BoxConstraints(
          maxHeight: MediaQuery.sizeOf(context).height * 0.88,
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
              padding: const EdgeInsets.fromLTRB(20, 16, 12, 8),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      'Wi‑Fi',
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
                    if (_effectiveSsid.isNotEmpty) ...[
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 10,
                        ),
                        decoration: BoxDecoration(
                          color: JournalColors.accentSoft.withValues(alpha: 0.12),
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(
                            color: JournalColors.paperMuted.withValues(alpha: 0.75),
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Выбранная сеть',
                              style: theme.textTheme.labelSmall?.copyWith(
                                color: JournalColors.inkTertiary,
                                letterSpacing: 0.2,
                              ),
                            ),
                            const SizedBox(height: 6),
                            Row(
                              children: [
                                Icon(
                                  Icons.wifi_rounded,
                                  size: 20,
                                  color: JournalColors.accentLine.withValues(alpha: 0.95),
                                ),
                                const SizedBox(width: 10),
                                Expanded(
                                  child: Text(
                                    _effectiveSsid,
                                    style: theme.textTheme.titleSmall?.copyWith(
                                      fontWeight: FontWeight.w600,
                                      letterSpacing: -0.15,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 14),
                    ],
                    if (widget.wifiSnapshot.unavailableHintRu != null &&
                        !widget.options.any(
                          (o) => o.kind == WifiNetworkOptionKind.current,
                        )) ...[
                      Text(
                        widget.wifiSnapshot.unavailableHintRu!,
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: JournalColors.inkTertiary,
                          height: 1.4,
                        ),
                      ),
                      const SizedBox(height: 12),
                    ],
                    Text(
                      'Сеть для напоминания',
                      style: theme.textTheme.labelMedium?.copyWith(
                        color: JournalColors.inkTertiary,
                        letterSpacing: 0.3,
                      ),
                    ),
                    const SizedBox(height: 10),
                    _buildSavedPlacesSection(theme),
                    ..._buildNetworkSections(theme),
                    const SizedBox(height: 4),
                    Material(
                      color: JournalColors.paperMuted.withValues(alpha: 0.25),
                      borderRadius: BorderRadius.circular(16),
                      child: InkWell(
                        borderRadius: BorderRadius.circular(16),
                        onTap: () => setState(() {
                          _manualExpanded = !_manualExpanded;
                          if (_manualExpanded) {
                            _ssidManual.text = _selectedSsid;
                          }
                        }),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 12,
                          ),
                          child: Row(
                            children: [
                              Icon(
                                Icons.edit_outlined,
                                size: 20,
                                color: JournalColors.inkSecondary,
                              ),
                              const SizedBox(width: 10),
                              Expanded(
                                child: Text(
                                  _manualExpanded
                                      ? 'Скрыть ручной ввод'
                                      : 'Другая сеть · ввести SSID',
                                  style: theme.textTheme.bodyMedium?.copyWith(
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ),
                              Icon(
                                _manualExpanded
                                    ? Icons.expand_less_rounded
                                    : Icons.expand_more_rounded,
                                color: JournalColors.inkTertiary,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    if (_manualExpanded) ...[
                      const SizedBox(height: 12),
                      TextField(
                        controller: _ssidManual,
                        onChanged: (_) => setState(() {}),
                        decoration: const InputDecoration(
                          labelText: 'SSID',
                          border: OutlineInputBorder(),
                          isDense: true,
                        ),
                      ),
                    ],
                    const SizedBox(height: 18),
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
                          label: const Text('При подключении'),
                          selected: _connect,
                          onSelected: (v) => setState(() => _connect = v),
                          showCheckmark: false,
                          selectedColor:
                              JournalColors.accentSoft.withValues(alpha: 0.22),
                        ),
                        FilterChip(
                          label: const Text('При отключении'),
                          selected: _disconnect,
                          onSelected: (v) => setState(() => _disconnect = v),
                          showCheckmark: false,
                          selectedColor:
                              JournalColors.accentSoft.withValues(alpha: 0.22),
                        ),
                      ],
                    ),
                    const SizedBox(height: 14),
                    TextField(
                      controller: _grace,
                      keyboardType: TextInputType.number,
                      inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                      decoration: const InputDecoration(
                        labelText: 'Пауза, мин',
                        border: OutlineInputBorder(),
                        isDense: true,
                        helperText:
                            'Сколько минут подождать после смены сети перед напоминанием',
                      ),
                    ),
                    const SizedBox(height: 8),
                    Material(
                      color: Colors.transparent,
                      child: InkWell(
                        borderRadius: BorderRadius.circular(12),
                        onTap: () =>
                            setState(() => _advancedOpen = !_advancedOpen),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                            vertical: 6,
                            horizontal: 4,
                          ),
                          child: Row(
                            children: [
                              Icon(
                                Icons.tune_rounded,
                                size: 17,
                                color: JournalColors.inkTertiary,
                              ),
                              const SizedBox(width: 8),
                              Text(
                                'Доп. параметры',
                                style: theme.textTheme.labelSmall?.copyWith(
                                  color: JournalColors.inkTertiary,
                                  letterSpacing: 0.2,
                                ),
                              ),
                              const Spacer(),
                              Icon(
                                _advancedOpen
                                    ? Icons.expand_less_rounded
                                    : Icons.expand_more_rounded,
                                size: 20,
                                color: JournalColors.inkTertiary,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    if (_advancedOpen) ...[
                      const SizedBox(height: 10),
                      TextField(
                        controller: _label,
                        onChanged: (_) => setState(() {}),
                        decoration: const InputDecoration(
                          labelText: 'Подпись (необязательно)',
                          border: OutlineInputBorder(),
                          isDense: true,
                        ),
                      ),
                      const SizedBox(height: 8),
                      TextField(
                        controller: _bssid,
                        onChanged: (_) => setState(() {}),
                        decoration: const InputDecoration(
                          labelText: 'BSSID (редко нужен)',
                          border: OutlineInputBorder(),
                          isDense: true,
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

class _SavedPlaceTile extends StatelessWidget {
  const _SavedPlaceTile({
    required this.place,
    required this.selected,
    required this.onTap,
    required this.onDelete,
  });

  final SavedWifiPlace place;
  final bool selected;
  final VoidCallback onTap;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Material(
      color: selected
          ? JournalColors.accentSoft.withValues(alpha: 0.14)
          : JournalColors.paperMuted.withValues(alpha: 0.28),
      borderRadius: BorderRadius.circular(16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: InkWell(
              borderRadius: BorderRadius.circular(16),
              onTap: onTap,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(
                      Icons.place_outlined,
                      size: 22,
                      color: JournalColors.inkSecondary,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            place.label,
                            style: theme.textTheme.titleSmall?.copyWith(
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            place.ssid,
                            style: theme.textTheme.labelSmall?.copyWith(
                              color: JournalColors.inkTertiary,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          IconButton(
            visualDensity: VisualDensity.compact,
            padding: const EdgeInsets.only(top: 4, right: 4),
            onPressed: onDelete,
            icon: Icon(
              Icons.delete_outline_rounded,
              size: 21,
              color: JournalColors.inkTertiary.withValues(alpha: 0.85),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(top: 10, right: 10),
            child: Icon(
              selected ? Icons.check_circle_rounded : Icons.chevron_right_rounded,
              color: selected
                  ? JournalColors.accentLine
                  : JournalColors.inkTertiary,
              size: 22,
            ),
          ),
        ],
      ),
    );
  }
}

class _NetworkTile extends StatelessWidget {
  const _NetworkTile({
    required this.option,
    required this.selected,
    required this.onTap,
  });

  final WifiNetworkOption option;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isCurrent = option.kind == WifiNetworkOptionKind.current;
    return Material(
      color: selected
          ? JournalColors.accentSoft.withValues(alpha: 0.14)
          : JournalColors.paperMuted.withValues(alpha: 0.28),
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          child: Row(
            children: [
              Icon(
                isCurrent ? Icons.wifi_tethering_rounded : Icons.history_rounded,
                size: 22,
                color: JournalColors.inkSecondary,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            option.displayLabel,
                            style: theme.textTheme.titleSmall?.copyWith(
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                        if (isCurrent)
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 3,
                            ),
                            decoration: BoxDecoration(
                              color: JournalColors.accentLine
                                  .withValues(alpha: 0.12),
                              borderRadius: BorderRadius.circular(999),
                            ),
                            child: Text(
                              'Сейчас',
                              style: theme.textTheme.labelSmall?.copyWith(
                                color: JournalColors.accentLine,
                                fontWeight: FontWeight.w600,
                                fontSize: 10,
                              ),
                            ),
                          ),
                      ],
                    ),
                    if (option.subtitleRu != null) ...[
                      const SizedBox(height: 4),
                      Text(
                        option.subtitleRu!,
                        style: theme.textTheme.labelSmall?.copyWith(
                          color: JournalColors.inkTertiary,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Icon(
                selected ? Icons.check_circle_rounded : Icons.chevron_right_rounded,
                color: selected
                    ? JournalColors.accentLine
                    : JournalColors.inkTertiary,
                size: 22,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
