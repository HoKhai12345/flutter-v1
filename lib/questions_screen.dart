import 'package:flutter/material.dart';
import 'dart:developer' as developer;
import 'answer_button.dart';
import 'data/questions.dart';

class QuestionsScreen extends StatelessWidget {
  const QuestionsScreen({
    super.key,
    required this.onSelectAnswer,
    required this.questionIndex,
  });

  final void Function(String answer) onSelectAnswer;
  final int questionIndex;

  @override
  Widget build(BuildContext context) {
    final currentQuestion = questions[questionIndex];
    final shuffledAnswers = currentQuestion.getShuffledAnswers();
    developer.log('Current Question: ${currentQuestion.text}');
    return SizedBox(
      width: double.infinity,
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 40),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'Question ${questionIndex + 1} of ${questions.length}',
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: Color.fromARGB(180, 237, 223, 252),
                fontSize: 14,
              ),
            ),
            const SizedBox(height: 50),
            Text(
              currentQuestion.text,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: Color.fromARGB(255, 3, 230, 79),
                fontSize: 22,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 30),
            for (final answer in shuffledAnswers)
              Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: AnswerButton(
                  answerText: answer,
                  onTap: () {
                    onSelectAnswer(answer);
                  },
                ),
              ),
          ],
        ),
      ),
    );
  }
}
