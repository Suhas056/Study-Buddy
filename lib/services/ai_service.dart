import 'package:firebase_ai/firebase_ai.dart';
import 'package:flutter/foundation.dart';

class AIService {
  static const String _modelName = 'gemini-3.6-flash';

  late final GenerativeModel _model;
  ChatSession? _chatSession;

  AIService() {
    _initializeModel();
  }

  void _initializeModel() {
    final systemInstruction = Content.system(
      'You are AI Study Buddy, a personal AI study tutor. '
      'Help students understand concepts rather than simply giving answers. '
      'Explain difficult concepts clearly and progressively. '
      'Use examples, analogies, step-by-step explanations, and concise summaries when useful. '
      'Adapt explanations to the student\'s apparent level. '
      'For programming questions, explain the reasoning before or alongside code. '
      'Encourage learning and understanding.'
    );

    _model = FirebaseAI.googleAI().generativeModel(
      model: _modelName,
      systemInstruction: systemInstruction,
    );
  }

  ChatSession _getSession() {
    _chatSession ??= _model.startChat();
    return _chatSession!;
  }

  Future<String> sendMessage(String message) async {
    try {
      final session = _getSession();
      final response = await session.sendMessage(Content.text(message));
      
      final text = response.text;
      if (text == null || text.isEmpty) {
        return 'I\'m sorry, I couldn\'t generate a response. Please try rephrasing your question.';
      }
      return text;
    } catch (e) {
      debugPrint('AI Error: $e');
      if (e.toString().contains('network')) {
        return 'I\'m having trouble connecting to the network. Please check your internet and try again.';
      }
      if (e.toString().contains('firebasevertexai.googleapis.com')) {
        return 'The AI service is not yet enabled in your Firebase console. Please follow the setup instructions.';
      }
      return 'Something went wrong while contacting your AI tutor. Please try again later.';
    }
  }

  // New method for Phase 4: Study with Document Context
  Future<String> studyDocument(String content, String task) async {
    String prompt = "";
    switch (task) {
      case 'SUMMARIZE':
        prompt = "Summarize this academic material for a university student.\n"
            "Identify:\n- key concepts\n- definitions\n- important formulas\n"
            "- important examples\n- exam-relevant points\n\n"
            "Keep the explanation clear and organized.\n\n"
            "Material Content:\n$content";
        break;
      case 'EXPLAIN_SIMPLY':
        prompt = "Explain this material like I am learning the topic for the first time. "
            "Use simple language and examples while preserving technical accuracy.\n\n"
            "Material Content:\n$content";
        break;
      case 'QUESTIONS':
        prompt = "Generate useful university-level practice questions from this material. "
            "Include a mixture of:\n- conceptual questions\n- short-answer questions\n"
            "- application questions\n\nProvide answers separately.\n\n"
            "Material Content:\n$content";
        break;
      case 'FLASHCARDS':
        prompt = "Create concise study flashcards from this material. "
            "Format them as: Question → Answer.\n\n"
            "Material Content:\n$content";
        break;
      default:
        prompt = "Analyze this material and provide study insights:\n\n$content";
    }

    return sendMessage(prompt);
  }

  void clearHistory() {
    _chatSession = null;
  }
}
