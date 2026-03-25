import 'package:flutter/foundation.dart' show debugPrint, kDebugMode;

void reminderEventDebugLog(String message) {
  if (kDebugMode) {
    debugPrint('[ReminderEvent] $message');
  }
}
