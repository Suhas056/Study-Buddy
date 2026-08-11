class Subject {
  final String name;
  final int topicCount;
  final double progress;
  final String icon;

  Subject({
    required this.name,
    required this.topicCount,
    required this.progress,
    required this.icon,
  });
}

final List<Subject> mockSubjects = [
  Subject(name: 'Mathematics', topicCount: 12, progress: 0.75, icon: 'math'),
  Subject(name: 'Physics', topicCount: 8, progress: 0.45, icon: 'science'),
  Subject(name: 'History', topicCount: 15, progress: 0.90, icon: 'book'),
  Subject(name: 'Computer Science', topicCount: 10, progress: 0.60, icon: 'computer'),
];
