import 'dart:convert';
import 'dart:io' show Platform;
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:http/http.dart' as http;

class UserService {
  late final String baseUrl;

  UserService() {
    if (kIsWeb) {
      baseUrl = 'http://localhost:5000/api/users';
    } else if (Platform.isAndroid) {
      baseUrl = 'http://10.0.2.2:5000/api/users'; // ✅ spécial pour l’émulateur Android
    } else {
      baseUrl = 'http://127.0.0.1:5000/api/users';
    }
  }

  /// 🔹 Met à jour les préférences d’un utilisateur (type de peau + allergies)
  Future<void> updatePreferences(
      String userId, String skinType, List<String> allergies) async {
    try {
      final url = Uri.parse('$baseUrl/$userId/preferences');

      final response = await http.put(
        url,
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'skinType': skinType,
          'allergies': allergies,
        }),
      );

      if (response.statusCode == 200) {
        print('✅ Préférences mises à jour avec succès !');
      } else {
        print('⚠️ Erreur backend : ${response.statusCode} → ${response.body}');
        throw Exception('Erreur de mise à jour : ${response.body}');
      }
    } catch (e) {
      print('❌ Erreur lors de la requête HTTP : $e');
      rethrow;
    }
  }

  /// 🔹 (Optionnel) Récupère les préférences d’un utilisateur
  Future<Map<String, dynamic>> getPreferences(String userId) async {
    try {
      final url = Uri.parse('$baseUrl/$userId/preferences');
      final response = await http.get(url);

      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      } else {
        throw Exception('Erreur de récupération : ${response.body}');
      }
    } catch (e) {
      print('❌ Erreur lors de la récupération : $e');
      rethrow;
    }
  }
}
