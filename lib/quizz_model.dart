class QuizQuestion {
  final String question;
  final List<String> options;
  final int correctAnswerIndex;

  const QuizQuestion({
    required this.question,
    required this.options,
    required this.correctAnswerIndex,
  });
}

class QuizData {
  static List<QuizQuestion> getQuestions() {
    return [
      QuizQuestion(
        question: "What is the capital of France?",
        options: ["London", "Berlin", "Paris", "Madrid"],
        correctAnswerIndex: 2,
      ),
      QuizQuestion(
        question: "Which planet is known as the Red Planet?",
        options: ["Venus", "Mars", "Jupiter", "Saturn"],
        correctAnswerIndex: 1,
      ),
      QuizQuestion(
        question: "What is 2 + 2?",
        options: ["3", "4", "5", "6"],
        correctAnswerIndex: 1,
      ),
      QuizQuestion(
        question: "Which language is used for Flutter development?",
        options: ["Java", "Python", "Dart", "Swift"],
        correctAnswerIndex: 2,
      ),
      QuizQuestion(
        question: "What is the largest mammal in the world?",
        options: ["Elephant", "Blue Whale", "Giraffe", "Polar Bear"],
        correctAnswerIndex: 1,
      ),
    ];
  }
}