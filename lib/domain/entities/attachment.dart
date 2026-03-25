import 'package:notion_app/domain/enums/attachment_kind.dart';

class Attachment {
  const Attachment({
    required this.id,
    required this.entryId,
    required this.kind,
    required this.title,
    required this.localUri,
    required this.remoteUri,
    required this.mimeType,
    required this.bytesSize,
    required this.sortOrder,
    required this.createdAt,
    required this.updatedAt,
  });

  final String id;
  final String entryId;
  final AttachmentKind kind;
  final String? title;
  final String? localUri;
  final String? remoteUri;
  final String? mimeType;
  final int? bytesSize;
  final int sortOrder;
  final DateTime createdAt;
  final DateTime updatedAt;
}
