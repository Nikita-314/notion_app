class JournalBook {
  const JournalBook({
    required this.id,
    required this.title,
    required this.colorArgb,
    required this.isVisible,
    required this.createdAt,
    required this.updatedAt,
  });

  final String id;
  final String title;
  final int colorArgb;
  final bool isVisible;
  final DateTime createdAt;
  final DateTime updatedAt;
}
