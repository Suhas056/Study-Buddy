import 'dart:io';
import 'package:dio/dio.dart';
import 'package:path_provider/path_provider.dart';
import 'package:read_pdf_text/read_pdf_text.dart';
import 'package:open_filex/open_filex.dart';

class DocumentService {
  final Dio _dio = Dio();

  Future<String?> downloadFile(String url, String fileName) async {
    try {
      final appDocDir = await getApplicationDocumentsDirectory();
      final savePath = "${appDocDir.path}/$fileName";
      
      await _dio.download(url, savePath);
      return savePath;
    } catch (e) {
      return null;
    }
  }

  Future<String> extractTextFromPdf(String filePath) async {
    try {
      String text = await ReadPdfText.getPDFtext(filePath);
      return text;
    } catch (e) {
      return "Failed to extract text from PDF.";
    }
  }

  Future<void> openFile(String filePath) async {
    await OpenFilex.open(filePath);
  }

  Future<bool> deleteFile(String filePath) async {
    try {
      final file = File(filePath);
      if (await file.exists()) {
        await file.delete();
        return true;
      }
      return false;
    } catch (e) {
      return false;
    }
  }
}
