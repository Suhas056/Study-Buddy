import 'vtop_service.dart';
import '../models/vtop_student.dart';
import '../models/vtop_subject.dart';
import '../models/study_material.dart';

class MockVtopService implements VtopService {
  bool _isLoggedIn = false;

  @override
  Future<bool> login(String registerNumber, String password) async {
    await Future.delayed(const Duration(seconds: 1));
    _isLoggedIn = true;
    return true;
  }

  @override
  Future<VtopStudent?> getStudentProfile() async {
    if (!_isLoggedIn) return null;
    return VtopStudent(
      registerNumber: '22BCE1234',
      name: 'Suhas',
      program: 'B.Tech Computer Science and Engineering',
      semester: 3,
      school: 'SCOPE',
    );
  }

  @override
  Future<List<VtopSubject>> getSubjects() async {
    if (!_isLoggedIn) return [];
    return [
      VtopSubject(id: '1', code: 'CSE2001', name: 'Data Structures', type: 'Theory', credits: 4),
      VtopSubject(id: '2', code: 'MAT1011', name: 'Discrete Mathematics', type: 'Theory', credits: 4),
      VtopSubject(id: '3', code: 'CSE1003', name: 'Digital Logic', type: 'Theory', credits: 3),
      VtopSubject(id: '4', code: 'CSE2005', name: 'Computer Organization', type: 'Theory', credits: 3),
      VtopSubject(id: '5', code: 'CSE3001', name: 'Operating Systems', type: 'Theory', credits: 4),
    ];
  }

  @override
  Future<List<StudyMaterial>> getMaterials(String subjectId) async {
    if (!_isLoggedIn) return [];
    return [
      StudyMaterial(
        id: 'm1',
        title: 'Unit 1 — Introduction',
        type: 'PDF',
        url: 'https://example.com/unit1.pdf',
        subjectId: subjectId,
        uploadedAt: DateTime.now().subtract(const Duration(days: 10)),
      ),
      StudyMaterial(
        id: 'm2',
        title: 'Unit 2 — Arrays and Strings',
        type: 'PDF',
        url: 'https://example.com/unit2.pdf',
        subjectId: subjectId,
        uploadedAt: DateTime.now().subtract(const Duration(days: 5)),
      ),
      StudyMaterial(
        id: 'm3',
        title: 'Unit 3 — Linked Lists',
        type: 'PDF',
        url: 'https://example.com/unit3.pdf',
        subjectId: subjectId,
        uploadedAt: DateTime.now().subtract(const Duration(days: 2)),
      ),
    ];
  }

  @override
  Future<void> logout() async {
    _isLoggedIn = false;
  }
}
