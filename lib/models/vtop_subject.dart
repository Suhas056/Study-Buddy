class VtopSubject {
  final String id;
  final String code;
  final String name;
  final String type; // e.g., 'Theory', 'Lab'
  final int credits;

  VtopSubject({
    required this.id,
    required this.code,
    required this.name,
    required this.type,
    required this.credits,
  });
}
