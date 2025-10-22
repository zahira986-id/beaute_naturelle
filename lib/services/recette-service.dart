import 'dart:async';
import 'dart:convert';
import 'dart:io' show Platform, SocketException;
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:http/http.dart' as http;
import '../models/recette_model.dart';

class RecetteService {
  late final String baseUrl;

  RecetteService() {
    if (kIsWeb) {
      // Pour le mode Web
      baseUrl = 'http://localhost:5000/api/recettes';
    } else if (Platform.isAndroid) {
      // Pour l’émulateur Android (accès au PC hôte)
      baseUrl = 'http://10.0.2.2:5000/api/recettes';
    } else {
      // Pour iOS ou autres plateformes locales
      baseUrl = 'http://127.0.0.1:5000/api/recettes';
    }
  }

  /// 🔹 Récupère la liste de toutes les recettes
  Future<List<Recette>> fetchRecettes() async {
    try {
      final uri = Uri.parse(baseUrl);
      final response = await http
          .get(uri)
          .timeout(const Duration(seconds: 10)); // Timeout de 10s pour éviter blocage

      if (response.statusCode == 200) {
        final List data = jsonDecode(response.body);
        return data.map((e) => Recette.fromJson(e)).toList();
      } else {
        throw Exception('Erreur lors du chargement (${response.statusCode})');
      }
    } on SocketException {
      throw Exception('Impossible de se connecter au serveur (vérifie le Wi-Fi ou le backend)');
    } on TimeoutException {
      throw Exception('La requête a expiré (aucune réponse du serveur)');
    } catch (e) {
      throw Exception('Erreur inattendue : $e');
    }
  }

  /// 🔹 Récupère une recette spécifique par son ID
  Future<Recette> fetchRecetteById(String id) async {
    final uri = Uri.parse('$baseUrl/$id');
    final response = await http.get(uri);

    if (response.statusCode == 200) {
      return Recette.fromJson(jsonDecode(response.body));
    } else {
      throw Exception('Erreur lors du chargement de la recette (${response.statusCode})');
    }
  }
}
