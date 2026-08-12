import 'package:flutter/material.dart';
import '../../services/vtop_service.dart';
import '../../models/vtop_subject.dart';
import '../../models/study_material.dart';
import '../../theme/app_theme.dart';
import '../../widgets/materials/material_card.dart';
import 'material_detail_screen.dart';

class VtopMaterialsScreen extends StatefulWidget {
  final VtopService vtopService;
  final VtopSubject subject;

  const VtopMaterialsScreen({super.key, required this.vtopService, required this.subject});

  @override
  State<VtopMaterialsScreen> createState() => _VtopMaterialsScreenState();
}

class _VtopMaterialsScreenState extends State<VtopMaterialsScreen> {
  List<StudyMaterial> _materials = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadMaterials();
  }

  Future<void> _loadMaterials() async {
    final materials = await widget.vtopService.getMaterials(widget.subject.id);
    if (mounted) {
      setState(() {
        _materials = materials;
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppTheme.background,
        title: Column(
          children: [
            Text(widget.subject.name, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            Text(widget.subject.code, style: const TextStyle(fontSize: 11, color: AppTheme.textSecondary)),
          ],
        ),
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator(color: AppTheme.primary))
          : _materials.isEmpty
              ? _buildEmptyState()
              : ListView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                  itemCount: _materials.length,
                  itemBuilder: (context, index) {
                    final material = _materials[index];
                    return MaterialCard(
                      material: material,
                      onTap: () {
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (_) => MaterialDetailScreen(material: material),
                          ),
                        );
                      },
                    );
                  },
                ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.folder_open_rounded, size: 64, color: Colors.white.withValues(alpha: 0.1)),
          const SizedBox(height: 16),
          const Text('No materials found.', style: TextStyle(color: AppTheme.textSecondary)),
        ],
      ),
    );
  }
}
