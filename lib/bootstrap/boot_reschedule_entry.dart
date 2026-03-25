import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:notion_app/bootstrap/android_boot_reschedule.dart';

/// Headless Dart entry executed from [BootRescheduleRunner] (Android) after [BOOT_COMPLETED].
@pragma('vm:entry-point')
void bootRescheduleMain() {
  WidgetsFlutterBinding.ensureInitialized();
  scheduleMicrotask(() async {
    try {
      await runAndroidBootReschedule();
    } catch (e, st) {
      debugPrint('bootRescheduleMain error: $e $st');
    } finally {
      try {
        const ch = MethodChannel('notion_app/boot');
        await ch.invokeMethod<void>('finish');
      } catch (_) {}
    }
  });
}
