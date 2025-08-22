class UserProgress {
  final String quizId;
  final int score;
  final int totalQuestions;
  final List<int> userAnswers;
  final DateTime completedAt;
  final int timeSpent; // en secondes

  UserProgress({
    required this.quizId,
    required this.score,
    required this.totalQuestions,
    required this.userAnswers,
    required this.completedAt,
    required this.timeSpent,
  });

  factory UserProgress.fromJson(Map<String, dynamic> json) {
    return UserProgress(
      quizId: json['quizId'],
      score: json['score'],
      totalQuestions: json['totalQuestions'],
      userAnswers: List<int>.from(json['userAnswers']),
      completedAt: DateTime.parse(json['completedAt']),
      timeSpent: json['timeSpent'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'quizId': quizId,
      'score': score,
      'totalQuestions': totalQuestions,
      'userAnswers': userAnswers,
      'completedAt': completedAt.toIso8601String(),
      'timeSpent': timeSpent,
    };
  }

  double get percentage => (score / totalQuestions) * 100;

  String get grade {
    if (percentage >= 90) return 'A';
    if (percentage >= 80) return 'B';
    if (percentage >= 70) return 'C';
    if (percentage >= 60) return 'D';
    return 'F';
  }

  String get performance {
    if (percentage >= 90) return 'Excellent';
    if (percentage >= 80) return 'Très bien';
    if (percentage >= 70) return 'Bien';
    if (percentage >= 60) return 'Moyen';
    return 'À améliorer';
  }
}
