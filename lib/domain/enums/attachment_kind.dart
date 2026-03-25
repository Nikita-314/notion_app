enum AttachmentKind {
  photo(0),
  video(1),
  document(2),
  link(3);

  const AttachmentKind(this.value);
  final int value;

  static AttachmentKind fromValue(int v) {
    return AttachmentKind.values.firstWhere(
      (e) => e.value == v,
      orElse: () => AttachmentKind.link,
    );
  }
}
