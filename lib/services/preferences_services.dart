import 'package:shared_preferences/shared_preferences.dart';

class PreferencesService {
  Future<void> savePreferences({
    required String skinType,
    required List<String> allergies,
    List<String>? favorites,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('skinType', skinType);
    await prefs.setStringList('allergies', allergies);
    if (favorites != null) {
      await prefs.setStringList('favorites', favorites);
    }
  }

  Future<Map<String, dynamic>> getPreferences() async {
    final prefs = await SharedPreferences.getInstance();
    final skinType = prefs.getString('skinType') ?? '';
    final allergies = prefs.getStringList('allergies') ?? [];
    return {
      'skinType': skinType,
      'allergies': allergies,
      'favorites': prefs.getStringList('favorites') ?? [],
    };

  }

  Future<void> clearPreferences() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
  }

  Future<void> toggleFavorite(String recetteId) async {
    final prefs = await SharedPreferences.getInstance();
    final favorites = prefs.getStringList('favorites') ?? [];

    if (favorites.contains(recetteId)) {
      favorites.remove(recetteId);
    } else {
      favorites.add(recetteId);
    }

    await prefs.setStringList('favorites', favorites);
  }

  /// 📋 Récupérer uniquement les favoris
  Future<List<String>> getFavorites() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getStringList('favorites') ?? [];
  }
}
