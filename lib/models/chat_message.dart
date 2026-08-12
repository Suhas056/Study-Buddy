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
  ChatMessage(
    text: r'''Let's break down DNF and PDNF step-by-step.

## The Basics: What is DNF?

DNF stands for Disjunctive Normal Form.

- Disjunction = OR
- Conjunction = AND

A formula is in DNF if it is an OR of ANDs.

Example:

$$
(A \land B) \lor (\neg A \land C)
$$

Another example:

$$
(A \lor B) \land C
$$

Make sure both equations render as mathematical notation rather than raw LaTeX.''',
    isMe: false,
    timestamp: DateTime.now(),
  ),
];
