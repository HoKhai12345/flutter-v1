class QuizQuestion {
  const QuizQuestion(this.text, this.answers, this.point);

  final String text;
  final int point;
  /// Phần tử đầu tiên luôn là đáp án đúng.
  final List<String> answers;

  List<String> getShuffledAnswers() {
    final shuffledAnswers = List.of(answers);
    shuffledAnswers.shuffle();
    return shuffledAnswers;
  }
}
