import 'package:flutter/material.dart';
import 'data/questions.dart';
import 'dart:developer' as developer;

class ResultsScreen extends StatelessWidget {
  const ResultsScreen({
    super.key,
    required this.chosenAnswers,
    required this.onRestart,
  });

  final List<String> chosenAnswers;
  final void Function() onRestart;

  @override
  Widget build(BuildContext context) {
    developer.log('Chosen answers: $chosenAnswers');
    developer.log('===== Correct answers =====: $questions');
    var correctCount = 0;
    for (var i = 0; i < chosenAnswers.length; i++) {
      if (chosenAnswers[i] == questions[i].answers[0]) {
        correctCount++;
      }
    }

    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(24, 56, 24, 24),
      child: Column(
        children: [
          Text(
            'You answered $correctCount out of ${questions.length} questions correctly!',
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: Color.fromARGB(255, 237, 223, 252),
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
          RichText(
  textAlign: TextAlign.center,
  text: TextSpan(
    style: const TextStyle(
      fontSize: 30,
      fontWeight: FontWeight.bold,
    ),
    children: [
      TextSpan(
        text: 'Point: ${questions.fold(0, (sum, question) => sum + question.point)}/',
        style: const TextStyle(
          color: Color.fromARGB(255, 5, 228, 135), // Màu xanh hiện tại của bạn
        ),
      ),
      const TextSpan(
        text: '100',
        style: TextStyle(
          color: Colors.red, // Đổi màu đỏ cho số 100 ở đây
        ),
      ),
    ],
  ),
),
          const SizedBox(height: 30),
          for (var i = 0; i < questions.length; i++)
            _ResultItem(
              index: i + 1,
              question: questions[i].text,
              userAnswer: chosenAnswers[i],
              correctAnswer: questions[i].answers[0],
            ),
          const SizedBox(height: 16),
          TextButton.icon(
            onPressed: onRestart,
            style: TextButton.styleFrom(foregroundColor: Colors.white),
            icon: const Icon(Icons.refresh),
            label: const Text('Restart Quiz'),
          ),
        ],
      ),
    );
  }
}

class _ResultItem extends StatelessWidget {
  const _ResultItem({
    required this.index,
    required this.question,
    required this.userAnswer,
    required this.correctAnswer,
  });

  final int index;
  final String question;
  final String userAnswer;
  final String correctAnswer;

  @override
  Widget build(BuildContext context) {
    final isCorrect = userAnswer == correctAnswer;
    developer.log('Result for question $correctAnswer - $userAnswer');
return Container(
      margin: const EdgeInsets.only(bottom: 16), // Khoảng cách giữa các cục câu hỏi (thay cho Padding cũ)
      padding: const EdgeInsets.all(16), // Khoảng cách từ viền nền vào nội dung bên trong
      decoration: BoxDecoration(
        // Gợi ý 1: Màu nền mờ nhẹ cùng tông tím (trông rất hiện đại)
        color: Colors.white.withOpacity(0.1), 
        
        // Gợi ý 2: Hoặc đổi màu nền theo kết quả Đúng / Sai
        // color: isCorrect 
        //     ? const Color.fromARGB(40, 150, 198, 241) 
        //     : const Color.fromARGB(40, 249, 133, 241),

        borderRadius: BorderRadius.circular(12), // Bo tròn 4 góc
        border: Border.all(
          color: Colors.white.withOpacity(0.2), // Viền mỏng nhẹ (tùy chọn, không thích có thể xóa dòng này)
          width: 1,
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            radius: 16,
            backgroundColor: isCorrect
                ? const Color.fromARGB(255, 150, 198, 241)
                : const Color.fromARGB(255, 249, 133, 241),
            child: Text(
              index.toString(),
              style: const TextStyle(
                color: Color.fromARGB(255, 22, 2, 56),
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  question,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  userAnswer,
                  style: const TextStyle(
                    color: Color.fromARGB(255, 202, 171, 252),
                  ),
                ),
                Text(
                  correctAnswer,
                  style: const TextStyle(
                    color: Color.fromARGB(255, 181, 254, 246),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
