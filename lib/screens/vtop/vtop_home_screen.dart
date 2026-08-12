import 'package:flutter/material.dart';
import '../../services/vtop_service.dart';
import '../../models/vtop_student.dart';
import '../../models/vtop_subject.dart';
import '../../theme/app_theme.dart';
import '../../widgets/common/premium_card.dart';
import 'vtop_materials_screen.dart';

class VtopHomeScreen extends StatefulWidget {
  final VtopService vtopService;

  const VtopHomeScreen({super.key, required this.vtopService});

  @override
  State<VtopHomeScreen> createState() => _VtopHomeScreenState();
}

class _VtopHomeScreenState extends State<VtopHomeScreen> {
  VtopStudent? _student;
  List<VtopSubject> _subjects = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    final student = await widget.vtopService.getStudentProfile();
    final subjects = await widget.vtopService.getSubjects();
    if (mounted) {
      setState(() {
        _student = student;
        _subjects = subjects;
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const Scaffold(body: Center(child: CircularProgressIndicator(color: AppTheme.primary)));
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('VIT-AP HUB', style: TextStyle(letterSpacing: 1.5)),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout_rounded, color: AppTheme.textSecondary),
            onPressed: () {
              widget.vtopService.logout();
              Navigator.of(context).pop();
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildProfileHeader(),
            const SizedBox(height: 32),
            const Text(
              'MY SUBJECTS',
              style: TextStyle(color: AppTheme.textSecondary, fontSize: 12, fontWeight: FontWeight.bold, letterSpacing: 1.5),
            ),
            const SizedBox(height: 16),
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: _subjects.length,
              itemBuilder: (context, index) {
                final subject = _subjects[index];
                return _buildSubjectCard(subject);
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileHeader() {
    return PremiumCard(
      hasGlow: true,
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(4),
            decoration: const BoxDecoration(
              gradient: AppTheme.orangeGradient,
              shape: BoxShape.circle,
            ),
            child: CircleAvatar(
              radius: 28,
              backgroundColor: AppTheme.surface,
              child: Text(
                _student?.name.substring(0, 1) ?? '',
                style: const TextStyle(fontSize: 22, color: AppTheme.primary, fontWeight: FontWeight.bold),
              ),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '${_student?.name}',
                  style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: AppTheme.textPrimary),
                ),
                Text(
                  'Semester ${_student?.semester} • ${_student?.program}',
                  style: const TextStyle(fontSize: 12, color: AppTheme.textSecondary),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSubjectCard(VtopSubject subject) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      child: PremiumCard(
        padding: EdgeInsets.zero,
        child: ListTile(
          contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
          leading: Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.05),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(Icons.book_rounded, color: AppTheme.secondary, size: 24),
          ),
          title: Text(subject.name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          subtitle: Text('${subject.code} • ${subject.type}', style: const TextStyle(color: AppTheme.textSecondary, fontSize: 12)),
          trailing: const Icon(Icons.arrow_forward_ios_rounded, size: 14, color: AppTheme.textSecondary),
          onTap: () {
            Navigator.of(context).push(
              MaterialPageRoute(
                builder: (_) => VtopMaterialsScreen(
                  vtopService: widget.vtopService,
                  subject: subject,
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
