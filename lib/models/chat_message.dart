class ChatMessage {
  final String text;
  final bool isMe;
  final DateTime timestamp;

  ChatMessage({
    required this.text,
    required this.isMe,
    required this.timestamp,
  });
}

final List<ChatMessage> mockMessages = [
  ChatMessage(text: 'Hello! How can I help you study today?', isMe: false, timestamp: DateTime.now().subtract(const Duration(minutes: 5))),
  ChatMessage(text: 'Can you explain the Pythagorean theorem?', isMe: true, timestamp: DateTime.now().subtract(const Duration(minutes: 4))),
  ChatMessage(text: 'Sure! In a right-angled triangle, the square of the hypotenuse is equal to the sum of the squares of the other two sides: a² + b² = c².', isMe: false, timestamp: DateTime.now().subtract(const Duration(minutes: 3))),
];
