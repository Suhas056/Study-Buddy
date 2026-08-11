class StudyMaterial {
  final String title;
  final String type;
  final DateTime dateAdded;

  StudyMaterial({
    required this.title,
    required this.type,
    required this.dateAdded,
  });
}

final List<StudyMaterial> mockMaterials = [
  StudyMaterial(title: 'Calculus Notes', type: 'PDF', dateAdded: DateTime.now()),
  StudyMaterial(title: 'World War II Summary', type: 'Doc', dateAdded: DateTime.now().subtract(const Duration(days: 1))),
];
