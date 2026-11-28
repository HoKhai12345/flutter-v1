import 'package:first_app/answer_button.dart';
import 'package:first_app/data/questions.dart';
import 'package:first_app/quiz.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('Start Quiz opens questions and finishes after 10 answers', (
    tester,
  ) async {
    await tester.pumpWidget(const Quiz());

    expect(find.text('Learn Flutter the fun way!'), findsOneWidget);
    expect(find.text('Start Quiz'), findsOneWidget);

    await tester.tap(find.text('Start Quiz'));
    await tester.pump();

    expect(find.text(questions.first.text), findsOneWidget);
    expect(find.text('Question 1 of 10'), findsOneWidget);

    for (var i = 0; i < 10; i++) {
      await tester.tap(find.byType(AnswerButton).first);
      await tester.pump();
    }

    expect(
      find.textContaining('out of 10 questions correctly'),
      findsOneWidget,
    );
    expect(find.text('Restart Quiz'), findsOneWidget);
  });
}
