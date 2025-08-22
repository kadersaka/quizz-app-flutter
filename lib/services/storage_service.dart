import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/user_progress.dart';

class StorageService {
  static const String _progressKey = 'user_progress';
  static const String _settingsKey = 'user_settings';
  static const String _favoritesKey = 'favorite_quizzes';

  // Sauvegarder la progression utilisateur
  Future<void> saveUserProgress(UserProgress progress) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final progressList = await getUserProgressList();
      
      // Vérifier si une progression existe déjà pour ce quiz
      final existingIndex = progressList.indexWhere((p) => p.quizId == progress.quizId);
      
      if (existingIndex != -1) {
        // Remplacer si le nouveau score est meilleur
        if (progress.score > progressList[existingIndex].score) {
          progressList[existingIndex] = progress;
        }
      } else {
        // Ajouter la nouvelle progression
        progressList.add(progress);
      }
      
      // Sauvegarder la liste mise à jour
      final progressJson = progressList.map((p) => p.toJson()).toList();
      await prefs.setString(_progressKey, jsonEncode(progressJson));
    } catch (e) {
      debugPrint('Erreur lors de la sauvegarde de la progression: $e');
    }
  }

  // Récupérer la liste des progressions utilisateur
  Future<List<UserProgress>> getUserProgressList() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final progressString = prefs.getString(_progressKey);
      
      if (progressString != null) {
        final progressList = jsonDecode(progressString) as List;
        return progressList
            .map((json) => UserProgress.fromJson(json))
            .toList();
      }
    } catch (e) {
      debugPrint('Erreur lors de la récupération de la progression: $e');
    }
    
    return [];
  }

  // Récupérer la progression pour un quiz spécifique
  Future<UserProgress?> getUserProgress(String quizId) async {
    final progressList = await getUserProgressList();
    try {
      return progressList.firstWhere((progress) => progress.quizId == quizId);
    } catch (e) {
      return null;
    }
  }

  // Sauvegarder les paramètres utilisateur
  Future<void> saveUserSettings(Map<String, dynamic> settings) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_settingsKey, jsonEncode(settings));
    } catch (e) {
      debugPrint('Erreur lors de la sauvegarde des paramètres: $e');
    }
  }

  // Récupérer les paramètres utilisateur
  Future<Map<String, dynamic>> getUserSettings() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final settingsString = prefs.getString(_settingsKey);
      
      if (settingsString != null) {
        return Map<String, dynamic>.from(jsonDecode(settingsString));
      }
    } catch (e) {
      debugPrint('Erreur lors de la récupération des paramètres: $e');
    }
    
    // Paramètres par défaut
    return {
      'soundEnabled': true,
      'vibrationEnabled': true,
      'darkMode': false,
      'language': 'fr',
      'notificationsEnabled': true,
    };
  }

  // Sauvegarder les quiz favoris
  Future<void> saveFavoriteQuizzes(List<String> quizIds) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_favoritesKey, jsonEncode(quizIds));
    } catch (e) {
      debugPrint('Erreur lors de la sauvegarde des favoris: $e');
    }
  }

  // Récupérer les quiz favoris
  Future<List<String>> getFavoriteQuizzes() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final favoritesString = prefs.getString(_favoritesKey);
      
      if (favoritesString != null) {
        return List<String>.from(jsonDecode(favoritesString));
      }
    } catch (e) {
      debugPrint('Erreur lors de la récupération des favoris: $e');
    }
    
    return [];
  }

  // Ajouter un quiz aux favoris
  Future<void> addToFavorites(String quizId) async {
    final favorites = await getFavoriteQuizzes();
    if (!favorites.contains(quizId)) {
      favorites.add(quizId);
      await saveFavoriteQuizzes(favorites);
    }
  }

  // Retirer un quiz des favoris
  Future<void> removeFromFavorites(String quizId) async {
    final favorites = await getFavoriteQuizzes();
    favorites.remove(quizId);
    await saveFavoriteQuizzes(favorites);
  }

  // Vérifier si un quiz est dans les favoris
  Future<bool> isFavorite(String quizId) async {
    final favorites = await getFavoriteQuizzes();
    return favorites.contains(quizId);
  }

  // Obtenir les statistiques globales
  Future<Map<String, dynamic>> getGlobalStats() async {
    final progressList = await getUserProgressList();
    
    if (progressList.isEmpty) {
      return {
        'totalQuizzes': 0,
        'averageScore': 0.0,
        'bestScore': 0,
        'totalQuestions': 0,
        'correctAnswers': 0,
      };
    }

    final totalQuizzes = progressList.length;
    final totalQuestions = progressList.fold(0, (sum, progress) => sum + progress.totalQuestions);
    final correctAnswers = progressList.fold(0, (sum, progress) => sum + progress.score);
    final averageScore = totalQuestions > 0 ? (correctAnswers / totalQuestions) * 100 : 0.0;
    final bestScore = progressList.fold(0, (max, progress) => 
        progress.score > max ? progress.score : max);

    return {
      'totalQuizzes': totalQuizzes,
      'averageScore': averageScore,
      'bestScore': bestScore,
      'totalQuestions': totalQuestions,
      'correctAnswers': correctAnswers,
    };
  }

  // Effacer toutes les données
  Future<void> clearAllData() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove(_progressKey);
      await prefs.remove(_settingsKey);
      await prefs.remove(_favoritesKey);
    } catch (e) {
      debugPrint('Erreur lors de l\'effacement des données: $e');
    }
  }
}
