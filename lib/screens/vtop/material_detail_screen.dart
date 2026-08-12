import 'package:flutter/material.dart';
import '../../models/study_material.dart';
import '../../services/document_service.dart';
import '../../services/ai_service.dart';
import '../../theme/app_theme.dart';
import '../../widgets/materials/ai_material_actions.dart';
import '../ai/ai_chat_screen.dart';

class MaterialDetailScreen extends StatefulWidget {
  final StudyMaterial material;

  const MaterialDetailScreen({super.key, required this.material});

  @override
  State<MaterialDetailScreen> createState() => _MaterialDetailScreenState();
}

class _MaterialDetailScreenState extends State<MaterialDetailScreen> {
  final _documentService = DocumentService();
  final _aiService = AIService();
  bool _isDownloading = false;
  bool _isAiLoading = false;
  String? _localPath;

  @override
  void initState() {
    super.initState();
    _localPath = widget.material.localPath;
  }

  Future<void> _handleDownload() async {
    setState(() => _isDownloading = true);
    final path = await _documentService.downloadFile(
      widget.material.url,
      "${widget.material.id}.pdf",
    );
    if (mounted) {
      setState(() {
        _isDownloading = false;
        _localPath = path;
      });
      if (path != null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Download complete!'), backgroundColor: Colors.green),
        );
      }
    }
  }

  Future<void> _handleOpen() async {
    if (_localPath != null) {
      await _documentService.openFile(_localPath!);
    } else {
      await _handleDownload();
      if (_localPath != null) {
        await _documentService.openFile(_localPath!);
      }
    }
  }

  Future<void> _handleAiAction(String task) async {
    if (task == 'ASK_AI') {
      Navigator.of(context).push(
        MaterialPageRoute(builder: (_) => const AIChatScreen()),
      );
      return;
    }

    setState(() => _isAiLoading = true);
    
    if (_localPath == null) {
      await _handleDownload();
    }

    if (_localPath == null) {
      if (mounted) setState(() => _isAiLoading = false);
      return;
    }

    final text = await _documentService.extractTextFromPdf(_localPath!);
    final response = await _aiService.studyDocument(text, task);

    if (mounted) {
      setState(() => _isAiLoading = false);
      
      showModalBottomSheet(
        context: context,
        isScrollControlled: true,
        backgroundColor: AppTheme.background,
        useSafeArea: true,
        shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(32))),
        builder: (context) => DraggableScrollableSheet(
          initialChildSize: 0.9,
          minChildSize: 0.5,
          maxChildSize: 0.95,
          expand: false,
          builder: (context, scrollController) => Container(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(task.replaceAll('_', ' '), style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: AppTheme.primary)),
                    IconButton(icon: const Icon(Icons.close_rounded, color: AppTheme.textSecondary), onPressed: () => Navigator.pop(context)),
                  ],
                ),
                const Divider(height: 32, color: Colors.white10),
                Expanded(
                  child: SingleChildScrollView(
                    controller: scrollController,
                    child: Text(response, style: const TextStyle(fontSize: 16, height: 1.6, color: AppTheme.textPrimary)),
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('MATERIAL'), backgroundColor: AppTheme.background),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Column(
                children: [
                  Container(
                    padding: const EdgeInsets.all(32),
                    decoration: BoxDecoration(
                      color: Colors.red.withValues(alpha: 0.05),
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.red.withValues(alpha: 0.1)),
                    ),
                    child: const Icon(Icons.picture_as_pdf_rounded, size: 80, color: Colors.redAccent),
                  ),
                  const SizedBox(height: 28),
                  Text(
                    widget.material.title,
                    textAlign: TextAlign.center,
                    style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: AppTheme.textPrimary),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'PDF DOCUMENT • 2.4 MB',
                    style: TextStyle(color: AppTheme.textSecondary, fontSize: 12, letterSpacing: 1.0),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 48),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: _isDownloading ? null : _handleDownload,
                    style: OutlinedButton.styleFrom(
                      side: BorderSide(color: Colors.white.withValues(alpha: 0.1)),
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                    ),
                    icon: _isDownloading 
                        ? const SizedBox(width: 18, height: 18, child: CircularProgressIndicator(strokeWidth: 2, color: AppTheme.primary))
                        : Icon(_localPath != null ? Icons.check_circle_rounded : Icons.download_rounded, color: AppTheme.primary),
                    label: Text(_localPath != null ? 'Downloaded' : 'Download', style: const TextStyle(color: AppTheme.textPrimary)),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: _handleOpen,
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                    ),
                    icon: const Icon(Icons.open_in_new_rounded, color: Colors.black),
                    label: const Text('Open File'),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 48),
            AiMaterialActions(
              onActionSelected: _handleAiAction,
              isLoading: _isAiLoading,
            ),
          ],
        ),
      ),
    );
  }
}
