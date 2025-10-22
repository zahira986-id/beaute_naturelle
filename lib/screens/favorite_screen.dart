import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../models/recette_model.dart';
import '../services/preferences_services.dart';
import '../services/recette-service.dart';
import 'detail_recette_screen.dart';

class FavoriteScreen extends StatefulWidget {
  const FavoriteScreen({super.key});

  @override
  State<FavoriteScreen> createState() => _FavoriteScreenState();
}

class _FavoriteScreenState extends State<FavoriteScreen> {
  final _service = RecetteService();
  final _prefs = PreferencesService();
  late Future<List<Recette>> _favoritesFuture;

  @override
  void initState() {
    super.initState();
    _favoritesFuture = _loadFavorites();
  }

  Future<List<Recette>> _loadFavorites() async {
    final prefs = await _prefs.getPreferences();
    final favoriteIds = List<String>.from(prefs['favorites'] ?? []);
    final allRecettes = await _service.fetchRecettes();
    return allRecettes.where((r) => favoriteIds.contains(r.id)).toList();
  }

  @override
  Widget build(BuildContext context) {
    const Color lightGreen = Color(0xFFF9F9F9);
    const Color softGreen = Color(0xFFAEC9A6);
    const Color mediumGreen = Color(0xFF8CA87D);
    const Color darkText = Color(0xFF4A5C4D);

    return Scaffold(
      backgroundColor: lightGreen,
      appBar: AppBar(
        title: Text(
          'My Favorites ❤️',
          style: GoogleFonts.poppins(
            color: Colors.white,
            fontWeight: FontWeight.w600,
          ),
        ),
        backgroundColor: softGreen,
        elevation: 0,
      ),

      body: Column(
        children: [
          // 🌿 Image d'en-tête
          ClipRRect(
            borderRadius: const BorderRadius.only(
              bottomLeft: Radius.circular(25),
              bottomRight: Radius.circular(25),
            ),
            child: Image.asset(
              'assets/images/face_mask.jpg',
              height: 300,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),

          const SizedBox(height: 5),

          // 💚 Liste des favoris
          Expanded(
            child: FutureBuilder<List<Recette>>(
              future: _favoritesFuture,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                } else if (snapshot.hasError) {
                  return Center(child: Text('Erreur : ${snapshot.error}'));
                } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
                  return const Center(child: Text('Aucun favori trouvé.'));
                }

                final favorites = snapshot.data!;
                return ListView.builder(
                  itemCount: favorites.length,
                  padding: const EdgeInsets.all(16),
                  itemBuilder: (context, index) {
                    final recette = favorites[index];
                    return Card(
                      color: const Color(0xFFDDE8D5),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                      margin: const EdgeInsets.only(bottom: 16),
                      child: ListTile(
                        leading: ClipRRect(
                          borderRadius: BorderRadius.circular(10),
                          child: Image.network(
                            recette.imageUrl,
                            width: 60,
                            height: 60,
                            fit: BoxFit.cover,
                          ),
                        ),
                        title: Text(
                          recette.titre,
                          style: GoogleFonts.poppins(
                            fontWeight: FontWeight.w600,
                            color: darkText,
                          ),
                        ),
                        subtitle: Text(
                          recette.skinType,
                          style: GoogleFonts.poppins(color: Colors.grey[600]),
                        ),
                        trailing: const Icon(Icons.favorite, color: Colors.red),
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => RecetteDetailleeScreen(recette: recette),
                            ),
                          );
                        },
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
