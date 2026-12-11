import 'package:flutter_test/flutter_test.dart';
import 'package:study_buddy/main.dart';

void main() {
  testWidgets('app launches into the branded splash screen', (tester) async {
    await tester.pumpWidget(const AIStudyBuddyApp());

    expect(find.text('AI Study Buddy'), findsOneWidget);
    expect(find.text('Empowering your learning journey'), findsOneWidget);
  });
}
