import '../models/question.dart';
import '../models/quiz.dart';

class QuizService {
  static final QuizService _instance = QuizService._internal();
  factory QuizService() => _instance;
  QuizService._internal();

  // Données d'exemple pour le quiz
  List<Quiz> getSampleQuizzes() {
    return [
      Quiz(
        id: '1',
        title: 'Culture Générale',
        description: 'Testez vos connaissances en culture générale',
        category: 'Culture',
        difficulty: 'Facile',
        questions: [
          Question(
            id: '1',
            questionText: 'Quelle est la capitale de la France ?',
            options: ['Londres', 'Berlin', 'Paris', 'Madrid'],
            correctAnswerIndex: 2,
            category: 'Géographie',
            difficulty: 'Facile',
            explanation: 'Paris est la capitale de la France depuis le 12ème siècle.',
          ),
          Question(
            id: '2',
            questionText: 'Qui a peint la Joconde ?',
            options: ['Van Gogh', 'Leonard de Vinci', 'Picasso', 'Monet'],
            correctAnswerIndex: 1,
            category: 'Art',
            difficulty: 'Facile',
            explanation: 'Leonard de Vinci a peint la Joconde entre 1503 et 1519.',
          ),
          Question(
            id: '3',
            questionText: 'Combien de planètes dans notre système solaire ?',
            options: ['7', '8', '9', '10'],
            correctAnswerIndex: 1,
            category: 'Sciences',
            difficulty: 'Facile',
            explanation: 'Il y a 8 planètes : Mercure, Vénus, Terre, Mars, Jupiter, Saturne, Uranus, Neptune.',
          ),
          Question(
            id: '4',
            questionText: 'Quel est le plus grand océan du monde ?',
            options: ['Atlantique', 'Indien', 'Arctique', 'Pacifique'],
            correctAnswerIndex: 3,
            category: 'Géographie',
            difficulty: 'Facile',
            explanation: 'L\'océan Pacifique couvre environ 30% de la surface de la Terre.',
          ),
          Question(
            id: '5',
            questionText: 'En quelle année a eu lieu la Révolution française ?',
            options: ['1789', '1799', '1809', '1819'],
            correctAnswerIndex: 0,
            category: 'Histoire',
            difficulty: 'Facile',
            explanation: 'La Révolution française a commencé en 1789 avec la prise de la Bastille.',
          ),
        ],
      ),
      Quiz(
        id: '2',
        title: 'Programmation',
        description: 'Quiz sur les concepts de programmation',
        category: 'Technologie',
        difficulty: 'Intermédiaire',
        questions: [
          Question(
            id: '6',
            questionText: 'Qu\'est-ce qu\'une variable ?',
            options: [
              'Un type de données',
              'Un conteneur pour stocker des données',
              'Une fonction',
              'Une classe'
            ],
            correctAnswerIndex: 1,
            category: 'Programmation',
            difficulty: 'Intermédiaire',
            explanation: 'Une variable est un conteneur qui peut stocker différentes valeurs pendant l\'exécution du programme.',
          ),
          Question(
            id: '7',
            questionText: 'Quel est le paradigme de programmation de Flutter ?',
            options: [
              'Programmation procédurale',
              'Programmation orientée objet',
              'Programmation fonctionnelle',
              'Programmation événementielle'
            ],
            correctAnswerIndex: 1,
            category: 'Programmation',
            difficulty: 'Intermédiaire',
            explanation: 'Flutter utilise principalement la programmation orientée objet avec Dart.',
          ),
          Question(
            id: '8',
            questionText: 'Qu\'est-ce qu\'un widget dans Flutter ?',
            options: [
              'Un composant d\'interface utilisateur',
              'Un type de données',
              'Une fonction',
              'Une variable'
            ],
            correctAnswerIndex: 0,
            category: 'Programmation',
            difficulty: 'Intermédiaire',
            explanation: 'Un widget est un composant d\'interface utilisateur dans Flutter qui peut être stateless ou stateful.',
          ),
        ],
      ),
      Quiz(
        id: '3',
        title: 'Sport',
        description: 'Testez vos connaissances sportives',
        category: 'Sport',
        difficulty: 'Facile',
        questions: [
          Question(
            id: '9',
            questionText: 'Quel sport se joue avec une balle et un filet ?',
            options: ['Football', 'Basketball', 'Tennis', 'Golf'],
            correctAnswerIndex: 2,
            category: 'Sport',
            difficulty: 'Facile',
            explanation: 'Le tennis se joue avec une raquette et une balle sur un terrain avec un filet au milieu.',
          ),
          Question(
            id: '10',
            questionText: 'Combien de joueurs dans une équipe de football ?',
            options: ['9', '10', '11', '12'],
            correctAnswerIndex: 2,
            category: 'Sport',
            difficulty: 'Facile',
            explanation: 'Une équipe de football compte 11 joueurs sur le terrain.',
          ),
        ],
      ),
    ];
  }

  // Filtrer les quiz par catégorie
  List<Quiz> getQuizzesByCategory(String category) {
    return getSampleQuizzes().where((quiz) => quiz.category == category).toList();
  }

  // Filtrer les quiz par difficulté
  List<Quiz> getQuizzesByDifficulty(String difficulty) {
    return getSampleQuizzes().where((quiz) => quiz.difficulty == difficulty).toList();
  }

  // Rechercher dans les quiz
  List<Quiz> searchQuizzes(String query) {
    final quizzes = getSampleQuizzes();
    return quizzes.where((quiz) {
      return quiz.title.toLowerCase().contains(query.toLowerCase()) ||
          quiz.description.toLowerCase().contains(query.toLowerCase()) ||
          quiz.category.toLowerCase().contains(query.toLowerCase());
    }).toList();
  }

  // Obtenir toutes les catégories disponibles
  List<String> getAvailableCategories() {
    final quizzes = getSampleQuizzes();
    final categories = <String>{};
    for (final quiz in quizzes) {
      categories.add(quiz.category);
    }
    return categories.toList()..sort();
  }

  // Obtenir toutes les difficultés disponibles
  List<String> getAvailableDifficulties() {
    final quizzes = getSampleQuizzes();
    final difficulties = <String>{};
    for (final quiz in quizzes) {
      difficulties.add(quiz.difficulty);
    }
    return difficulties.toList()..sort();
  }

  // Calculer le score d'un quiz
  int calculateScore(List<int> userAnswers, Quiz quiz) {
    int score = 0;
    for (int i = 0; i < userAnswers.length && i < quiz.questions.length; i++) {
      if (quiz.questions[i].isCorrect(userAnswers[i])) {
        score++;
      }
    }
    return score;
  }

  // Obtenir le pourcentage de réussite
  double getSuccessRate(int score, int totalQuestions) {
    if (totalQuestions == 0) return 0.0;
    return (score / totalQuestions) * 100;
  }
}
