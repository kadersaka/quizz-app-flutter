import 'package:flutter/material.dart';
import 'dart:async';
import '../models/quiz.dart';
import '../models/user_progress.dart';
import '../services/storage_service.dart';
import '../widgets/question_card.dart';
import '../widgets/progress_bar.dart';
import 'results_screen.dart';

class QuizScreen extends StatefulWidget {
  final Quiz quiz;

  const QuizScreen({
    super.key,
    required this.quiz,
  });

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  final StorageService _storageService = StorageService();

  int _currentQuestionIndex = 0;
  List<int> _userAnswers = [];
  bool _showResult = false;
  bool _isQuizCompleted = false;
  Timer? _timer;
  int _timeSpent = 0;
  DateTime _startTime = DateTime.now();

  @override
  void initState() {
    super.initState();
    _startTime = DateTime.now();
    _startTimer();
    _loadExistingProgress();
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _startTimer() {
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (mounted) {
        setState(() {
          _timeSpent++;
        });
      }
    });
  }

  Future<void> _loadExistingProgress() async {
    // Pour un nouveau quiz, on ne charge pas la progression existante
    // Cela évite les conflits lors du redémarrage
    setState(() {
      _userAnswers = [];
      _currentQuestionIndex = 0;
      _isQuizCompleted = false;
    });
  }

  void _onAnswerSelected(int selectedIndex) {
    if (_showResult) return;

    setState(() {
      if (_currentQuestionIndex < _userAnswers.length) {
        _userAnswers[_currentQuestionIndex] = selectedIndex;
      } else {
        _userAnswers.add(selectedIndex);
      }
      _showResult = true;
    });

    // Afficher le résultat pendant 2 secondes avant de passer à la question suivante
    Future.delayed(const Duration(seconds: 2), () {
      if (mounted && !_isQuizCompleted) {
        _nextQuestion();
      }
    });
  }

  void _nextQuestion() {
    if (_currentQuestionIndex < widget.quiz.questions.length - 1) {
      setState(() {
        _currentQuestionIndex++;
        _showResult = false;
      });
    } else {
      _completeQuiz();
    }
  }

  void _previousQuestion() {
    if (_currentQuestionIndex > 0) {
      setState(() {
        _currentQuestionIndex--;
        _showResult = false;
      });
    }
  }

  void _completeQuiz() {
    _timer?.cancel();
    final endTime = DateTime.now();
    final totalTime = endTime.difference(_startTime).inSeconds;

    // Calculer le score
    int score = 0;
    for (int i = 0;
        i < _userAnswers.length && i < widget.quiz.questions.length;
        i++) {
      if (widget.quiz.questions[i].isCorrect(_userAnswers[i])) {
        score++;
      }
    }

    // Créer la progression utilisateur
    final userProgress = UserProgress(
      quizId: widget.quiz.id,
      score: score,
      totalQuestions: widget.quiz.questions.length,
      userAnswers: _userAnswers,
      completedAt: DateTime.now(),
      timeSpent: totalTime,
    );

    // Sauvegarder la progression
    _storageService.saveUserProgress(userProgress);

    setState(() {
      _isQuizCompleted = true;
    });

    // Naviguer vers l'écran des résultats
    if (mounted) {
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(
          builder: (context) => ResultsScreen(
            quiz: widget.quiz,
            userProgress: userProgress,
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_isQuizCompleted) {
      return const Scaffold(
        body: Center(
          child: CircularProgressIndicator(),
        ),
      );
    }

    final currentQuestion = widget.quiz.questions[_currentQuestionIndex];
    final progress = (_currentQuestionIndex + 1) / widget.quiz.questions.length;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.quiz.title,
          style: const TextStyle(
            fontWeight: FontWeight.w800,
            letterSpacing: -0.5,
          ),
        ),
        flexibleSpace: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Theme.of(context).primaryColor,
                const Color(0xFF8B5CF6),
              ],
            ),
          ),
        ),
        foregroundColor: Colors.white,
        elevation: 0,
        actions: [
          // Timer
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            margin: const EdgeInsets.only(right: 16),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.2),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.timer,
                  size: 16,
                  color: Colors.white,
                ),
                const SizedBox(width: 4),
                Text(
                  '${(_timeSpent ~/ 60).toString().padLeft(2, '0')}:${(_timeSpent % 60).toString().padLeft(2, '0')}',
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          // Barre de progression
          ProgressBar(
            currentQuestion: _currentQuestionIndex + 1,
            totalQuestions: widget.quiz.questions.length,
            progress: progress,
          ),

          // Question actuelle
          Expanded(
            child: QuestionCard(
              question: currentQuestion,
              questionIndex: _currentQuestionIndex,
              totalQuestions: widget.quiz.questions.length,
              onAnswerSelected: _onAnswerSelected,
              selectedAnswerIndex: _currentQuestionIndex < _userAnswers.length
                  ? _userAnswers[_currentQuestionIndex]
                  : null,
              showResult: _showResult,
            ),
          ),

          // Boutons de navigation
          if (!_showResult) _buildNavigationButtons(),
        ],
      ),
    );
  }

  Widget _buildNavigationButtons() {
    return Container(
      padding: const EdgeInsets.all(16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Bouton précédent
          ElevatedButton.icon(
            onPressed: _currentQuestionIndex > 0 ? _previousQuestion : null,
            icon: const Icon(Icons.arrow_back),
            label: const Text('Précédent'),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.grey[300],
              foregroundColor: Colors.black87,
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
            ),
          ),

          // Indicateur de progression
          Text(
            '${_currentQuestionIndex + 1} / ${widget.quiz.questions.length}',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: Theme.of(context).primaryColor,
                ),
          ),

          // Bouton suivant
          ElevatedButton.icon(
            onPressed: _currentQuestionIndex < _userAnswers.length
                ? _nextQuestion
                : null,
            icon: const Icon(Icons.arrow_forward),
            label: const Text('Suivant'),
            style: ElevatedButton.styleFrom(
              backgroundColor: Theme.of(context).primaryColor,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
            ),
          ),
        ],
      ),
    );
  }
}
