import '../models/vtop_student.dart';
import '../models/vtop_subject.dart';
import '../models/study_material.dart';

abstract class VtopService {
  Future<bool> login(String registerNumber, String password);
  Future<VtopStudent?> getStudentProfile();
  Future<List<VtopSubject>> getSubjects();
  Future<List<StudyMaterial>> getMaterials(String subjectId);
  Future<void> logout();
}
