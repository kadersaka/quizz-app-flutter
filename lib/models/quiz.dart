import 'question.dart';

class Quiz {
  final String id;
  final String title;
  final String description;
  final List<Question> questions;
  final String category;
  final String difficulty;
  final int timeLimit; // en secondes, 0 = pas de limite

  Quiz({
    required this.id,
    required this.title,
    required this.description,
    required this.questions,
    required this.category,
    required this.difficulty,
    this.timeLimit = 0,
  });

  factory Quiz.fromJson(Map<String, dynamic> json) {
    return Quiz(
      id: json['id'],
      title: json['title'],
      description: json['description'],
      questions: (json['questions'] as List)
          .map((q) => Question.fromJson(q))
          .toList(),
      category: json['category'],
      difficulty: json['difficulty'],
      timeLimit: json['timeLimit'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'questions': questions.map((q) => q.toJson()).toList(),
      'category': category,
      'difficulty': timeLimit,
      'timeLimit': timeLimit,
    };
  }

  int get questionCount => questions.length;

  Quiz filterByDifficulty(String difficulty) {
    return Quiz(
      id: id,
      title: title,
      description: description,
      questions: questions.where((q) => q.difficulty == difficulty).toList(),
      category: category,
      difficulty: difficulty,
      timeLimit: timeLimit,
    );
  }

  Quiz filterByCategory(String category) {
    return Quiz(
      id: id,
      title: title,
      description: description,
      questions: questions.where((q) => q.category == category).toList(),
      category: category,
      difficulty: difficulty,
      timeLimit: timeLimit,
    );
  }
}
