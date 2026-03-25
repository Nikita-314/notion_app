import 'package:notion_app/domain/enums/reminder_rule_kind.dart';

class ReminderRule {
  const ReminderRule({
    required this.id,
    required this.entryId,
    required this.kind,
    required this.payloadJson,
    required this.isEnabled,
    required this.sortOrder,
    required this.createdAt,
    required this.updatedAt,
  });

  final String id;
  final String entryId;
  final ReminderRuleKind kind;

  /// Versioned JSON — see `ReminderPayloadCodec` in data layer.
  final String payloadJson;
  final bool isEnabled;
  final int sortOrder;
  final DateTime createdAt;
  final DateTime updatedAt;
}
