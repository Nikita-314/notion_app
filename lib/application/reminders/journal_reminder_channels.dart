/// Android notification channel + iOS presentation grouping for journal reminders.
abstract final class JournalReminderChannels {
  static const String androidId = 'journal_tasks_v1';
  static const String androidName = 'Задачи и напоминания';
  static const String androidDescription =
      'Напоминания по дате и времени для записей дневника';

  /// Short confirmations after tray actions (snooze) — low-noise channel.
  static const String androidFeedbackId = 'journal_feedback_v1';
  static const String androidFeedbackName = 'Подтверждения';
  static const String androidFeedbackDescription =
      'Краткие ответы на действия из уведомлений';
}
