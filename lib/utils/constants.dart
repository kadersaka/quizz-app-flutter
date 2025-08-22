class AppConstants {
  // Couleurs de l'application
  static const int primaryColorValue = 0xFF6750A4;
  static const int secondaryColorValue = 0xFF625B71;
  static const int tertiaryColorValue = 0xFF7D5260;
  
  // Dimensions
  static const double defaultPadding = 16.0;
  static const double smallPadding = 8.0;
  static const double largePadding = 24.0;
  static const double extraLargePadding = 32.0;
  
  // Rayons de bordure
  static const double defaultBorderRadius = 12.0;
  static const double smallBorderRadius = 8.0;
  static const double largeBorderRadius = 16.0;
  static const double extraLargeBorderRadius = 20.0;
  
  // Durées d'animation
  static const Duration shortAnimationDuration = Duration(milliseconds: 200);
  static const Duration mediumAnimationDuration = Duration(milliseconds: 300);
  static const Duration longAnimationDuration = Duration(milliseconds: 500);
  static const Duration extraLongAnimationDuration = Duration(milliseconds: 1000);
  
  // Tailles de police
  static const double smallFontSize = 12.0;
  static const double mediumFontSize = 14.0;
  static const double largeFontSize = 16.0;
  static const double extraLargeFontSize = 18.0;
  static const double titleFontSize = 20.0;
  static const double headlineFontSize = 24.0;
  
  // Limites
  static const int maxQuizQuestions = 50;
  static const int minQuizQuestions = 5;
  static const int maxQuizTime = 3600; // 1 heure en secondes
  
  // Messages
  static const String appName = 'Quiz App';
  static const String appVersion = '1.0.0';
  static const String appDescription = 'Application de quiz interactive et éducative';
  
  // URLs (pour les futures fonctionnalités)
  static const String privacyPolicyUrl = 'https://example.com/privacy';
  static const String termsOfServiceUrl = 'https://example.com/terms';
  static const String supportUrl = 'https://example.com/support';
  
  // Clés de stockage
  static const String userProgressKey = 'user_progress';
  static const String userSettingsKey = 'user_settings';
  static const String favoriteQuizzesKey = 'favorite_quizzes';
  static const String appThemeKey = 'app_theme';
  
  // Catégories par défaut
  static const List<String> defaultCategories = [
    'Culture',
    'Sciences',
    'Histoire',
    'Géographie',
    'Sport',
    'Technologie',
    'Art',
    'Littérature',
    'Musique',
    'Cinéma',
  ];
  
  // Difficultés par défaut
  static const List<String> defaultDifficulties = [
    'Facile',
    'Intermédiaire',
    'Difficile',
  ];
  
  // Langues supportées
  static const List<Map<String, String>> supportedLanguages = [
    {'code': 'fr', 'name': 'Français', 'flag': '🇫🇷'},
    {'code': 'en', 'name': 'English', 'flag': '🇺🇸'},
    {'code': 'es', 'name': 'Español', 'flag': '🇪🇸'},
    {'code': 'de', 'name': 'Deutsch', 'flag': '🇩🇪'},
    {'code': 'it', 'name': 'Italiano', 'flag': '🇮🇹'},
    {'code': 'pt', 'name': 'Português', 'flag': '🇵🇹'},
  ];
  
  // Paramètres par défaut
  static const Map<String, dynamic> defaultSettings = {
    'soundEnabled': true,
    'vibrationEnabled': true,
    'darkMode': false,
    'language': 'fr',
    'notificationsEnabled': true,
    'autoSave': true,
    'showExplanations': true,
    'showTimer': true,
  };
  
  // Messages d'erreur
  static const String networkErrorMessage = 'Erreur de connexion réseau';
  static const String generalErrorMessage = 'Une erreur est survenue';
  static const String dataLoadErrorMessage = 'Impossible de charger les données';
  static const String saveErrorMessage = 'Impossible de sauvegarder les données';
  
  // Messages de succès
  static const String dataSavedMessage = 'Données sauvegardées avec succès';
  static const String quizCompletedMessage = 'Quiz terminé avec succès';
  static const String progressUpdatedMessage = 'Progression mise à jour';
  
  // Formats de date
  static const String dateFormat = 'dd/MM/yyyy';
  static const String timeFormat = 'HH:mm';
  static const String dateTimeFormat = 'dd/MM/yyyy HH:mm';
}
