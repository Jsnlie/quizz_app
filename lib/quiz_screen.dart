import 'package:flutter/material.dart';
import 'quizz_model.dart';
import 'result_screen.dart';

class QuizScreen extends StatefulWidget {
  const QuizScreen({super.key});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  int _currentQuestionIndex = 0;
  int _score = 0;
  late List<QuizQuestion> questions;
  late List<bool?> _selectedAnswers;

  @override
  void initState() {
    super.initState();
    _initializeQuiz();
  }

  void _initializeQuiz() {
    questions = QuizData.getQuestions();
    _currentQuestionIndex = 0;
    _score = 0;
    _selectedAnswers = List<bool?>.filled(questions.length, null);
  }

  void _answerQuestion(int selectedIndex) {
    if (_selectedAnswers[_currentQuestionIndex] != null) return;
    
    setState(() {
      _selectedAnswers[_currentQuestionIndex] = 
          selectedIndex == questions[_currentQuestionIndex].correctAnswerIndex;
      
      if (selectedIndex == questions[_currentQuestionIndex].correctAnswerIndex) {
        _score++;
      }
    });
  }

  void _nextQuestion() {
    setState(() {
      if (_currentQuestionIndex < questions.length - 1) {
        _currentQuestionIndex++;
      } else {
        // Navigate to results screen
        _navigateToResults();
      }
    });
  }

  void _navigateToResults() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) => ResultScreen(
          score: _score,
          totalQuestions: questions.length,
        ),
      ),
    );
  }

  void _previousQuestion() {
    setState(() {
      if (_currentQuestionIndex > 0) {
        _currentQuestionIndex--;
      }
    });
  }

  Widget _buildOption(int index, String option) {
    bool isSelected = _selectedAnswers[_currentQuestionIndex] != null;
    bool isCorrect = index == questions[_currentQuestionIndex].correctAnswerIndex;
    
    Color getColor() {
      if (!isSelected) return Colors.grey[300]!;
      if (isCorrect) return Colors.green;
      return Colors.red;
    }

    return Card(
      color: isSelected ? getColor().withOpacity(0.3) : Colors.grey[300],
      child: ListTile(
        title: Text(
          option,
          style: TextStyle(
            color: isSelected ? Colors.black : Colors.black87,
            fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
          ),
        ),
        onTap: _selectedAnswers[_currentQuestionIndex] == null
            ? () => _answerQuestion(index)
            : null,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    QuizQuestion currentQuestion = questions[_currentQuestionIndex];
    
    return Scaffold(
      appBar: AppBar(
        title: const Text('Simple Quiz App'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Progress indicator
            LinearProgressIndicator(
              value: (_currentQuestionIndex + 1) / questions.length,
              backgroundColor: Colors.grey[300],
              valueColor: const AlwaysStoppedAnimation<Color>(Colors.blue),
            ),
            const SizedBox(height: 20),
            
            // Question counter
            Text(
              'Question ${_currentQuestionIndex + 1} of ${questions.length}',
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.blue,
              ),
            ),
            const SizedBox(height: 20),
            
            // Question text
            Text(
              currentQuestion.question,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 30),
            
            // Options
            Expanded(
              child: ListView.builder(
                itemCount: currentQuestion.options.length,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(vertical: 4.0),
                    child: _buildOption(index, currentQuestion.options[index]),
                  );
                },
              ),
            ),
            
            // Navigation buttons
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                ElevatedButton(
                  onPressed: _currentQuestionIndex > 0 ? _previousQuestion : null,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.grey,
                    foregroundColor: Colors.white,
                  ),
                  child: const Text('Previous'),
                ),
                
                ElevatedButton(
                  onPressed: _selectedAnswers[_currentQuestionIndex] != null 
                      ? _nextQuestion 
                      : null,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    foregroundColor: Colors.white,
                  ),
                  child: Text(
                    _currentQuestionIndex == questions.length - 1 
                        ? 'Finish' 
                        : 'Next',
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}