class StudyMaterial {
  final String id;
  final String title;
  final String type; // e.g., 'PDF', 'Link'
  final String url;
  final String subjectId;
  final DateTime uploadedAt;
  final String? localPath;

  StudyMaterial({
    required this.id,
    required this.title,
    required this.type,
    required this.url,
    required this.subjectId,
    required this.uploadedAt,
    this.localPath,
  });

  StudyMaterial copyWith({String? localPath}) {
    return StudyMaterial(
      id: id,
      title: title,
      type: type,
      url: url,
      subjectId: subjectId,
      uploadedAt: uploadedAt,
      localPath: localPath ?? this.localPath,
    );
  }
}
