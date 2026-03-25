import 'dart:io';

import 'package:flutter/foundation.dart';

/// Short, honest UX copy for platform limits on **event** reminders.
abstract final class ReminderPlatformCapabilities {
  static String eventMonitoringFootnoteRu() {
    if (kIsWeb) return '';
    if (Platform.isIOS) {
      return 'На iOS напоминания по Wi‑Fi и месту надёжны, пока приложение может '
          'работать на переднем плане; в фоне действуют ограничения системы.';
    }
    if (Platform.isAndroid) {
      return 'На Android напоминания по времени восстанавливаются после перезагрузки. '
          'События Wi‑Fi и геозоны пока отслеживаются в основном при активном приложении.';
    }
    return '';
  }
}
