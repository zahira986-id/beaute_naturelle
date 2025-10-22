import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../models/recette_model.dart';
import '../services/recette-service.dart';
import '../services/preferences_services.dart';
import 'detail_recette_screen.dart';
import 'favorite_screen.dart';
import 'recipes/recipes_screen.dart';

class ListeRecettesScreen extends StatefulWidget {
  const ListeRecettesScreen({super.key});

  @override
  State<ListeRecettesScreen> createState() => _ListeRecettesScreenState();
}

class _ListeRecettesScreenState extends State<ListeRecettesScreen> {
  final RecetteService _service = RecetteService();
  late Future<List<Recette>> _futureRecettes;
  String query = '';

  String? skinType;
  List<String> allergies = [];
  Set<String> favoriteIds = {};

  @override
  void initState() {
    super.initState();
    _loadPreferences();
    _futureRecettes = _service.fetchRecettes();
  }

  Future<void> _loadPreferences() async {
    final prefs = await PreferencesService().getPreferences();
    setState(() {
      skinType = prefs['skinType'];
      allergies = List<String>.from(prefs['allergies'] ?? []);
      favoriteIds = Set<String>.from(prefs['favorites'] ?? []);
    });
  }

  Future<void> _saveFavorites() async {
    final prefs = await PreferencesService().getPreferences();
    await PreferencesService().savePreferences(
      skinType: prefs['skinType'],
      allergies: List<String>.from(prefs['allergies'] ?? []),
      favorites: favoriteIds.toList(),
    );
  }

  void toggleFavorite(String id) async {
    setState(() {
      if (favoriteIds.contains(id)) {
        favoriteIds.remove(id);
      } else {
        favoriteIds.add(id);
      }
    });
    await _saveFavorites();
  }

  @override
  Widget build(BuildContext context) {
    const Color darkGreen = Color(0xFF67815A);

    return Scaffold(
      backgroundColor: const Color(0xFFF9F9F9),

      // 🌿 Barre de navigation personnalisée
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: const Color(0xFFA0B793),
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(30),
            topRight: Radius.circular(30),
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.15),
              blurRadius: 8,
              offset: const Offset(0, -3),
            ),
          ],
        ),
        padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 10),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            IconButton(
              onPressed: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (_) => const RecipesScreen()),
                );
              },
              icon: const Icon(Icons.home_rounded, color: Colors.white, size: 28),
            ),
            IconButton(
              onPressed: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (_) => const ListeRecettesScreen()),
                );
              },
              icon: const Icon(Icons.menu_book_rounded, color: Colors.white, size: 28),
            ),
            IconButton(
              onPressed: () {},
              icon: const Icon(Icons.public_rounded, color: Colors.white, size: 28),
            ),
            IconButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const FavoriteScreen()),
                );
              },
              icon: const Icon(Icons.person_outline_rounded, color: Colors.white, size: 28),
            ),
          ],
        ),
      ),

      body: SafeArea(
        child: Column(
          children: [
            // 🟢 HEADER
            Stack(
              children: [
                ClipRRect(
                  borderRadius: const BorderRadius.only(
                    bottomLeft: Radius.circular(25),
                    bottomRight: Radius.circular(25),
                  ),
                  child: Image.asset(
                    'assets/images/face_mask.jpg',
                    height: 400,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),
                /// 🧭 Bouton retour + titre
                Positioned(
                  top: 20,
                  left: 10,
                  child: Row(
                    children: [
                      IconButton(
                        icon: const Icon(Icons.menu,
                            color: Colors.white, size: 50),
                        onPressed: () => Navigator.pop(context),
                      ),
                      Text(
                        'Recipes',
                        style: GoogleFonts.poppins(
                          color: Colors.white,
                          fontSize: 40,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
                Positioned(
                  bottom: 270,
                  left: 20,
                  right: 20,
                  height: 42,
                  child: Container(
                    height: 42,
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.6),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: TextField(
                      onChanged: (value) => setState(() => query = value),
                      decoration: const InputDecoration(
                        hintText: 'Search',
                        border: InputBorder.none,
                        prefixIcon: Icon(Icons.search, color: Colors.white),
                        hintStyle: TextStyle(
                          color: Colors.white70,
                          fontSize: 16,
                          fontWeight: FontWeight.w400,
                        ),

                        contentPadding:
                        EdgeInsets.symmetric(vertical: 10, horizontal: 10),
                      ),
                    ),
                  ),
                ),
                Positioned(
                  bottom: 20,
                  left: 20,
                  right: 20,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      GestureDetector(
                        onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => const RecipesScreen()),
                        ),
                        child: Text(
                          'Skin Type',
                          style: GoogleFonts.poppins(
                            color: Colors.white,
                            fontWeight: FontWeight.w600,
                            fontSize: 20,
                          ),
                        ),
                      ),
                      GestureDetector(
                        onTap: () {},
                        child: Text(
                          'Allergy Type',
                          style: GoogleFonts.poppins(
                            color: Colors.white,
                            fontWeight: FontWeight.w600,
                            fontSize: 20,
                          ),
                        ),
                      ),
                      GestureDetector(
                        onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => const FavoriteScreen()),
                        ),
                        child: Text(
                          'Favorites',
                          style: GoogleFonts.poppins(
                            color: Colors.white,
                            fontWeight: FontWeight.w600,
                            fontSize: 20,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),

            const SizedBox(height: 10),

            // 🧾 LISTE DES RECETTES
            Expanded(
              child: FutureBuilder<List<Recette>>(
                future: _futureRecettes,
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(child: CircularProgressIndicator());
                  } else if (snapshot.hasError) {
                    return Center(child: Text('Erreur : ${snapshot.error}'));
                  } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
                    return const Center(child: Text('Aucune recette trouvée.'));
                  }

                  var recettes = snapshot.data!;
                  recettes = recettes
                      .where((r) =>
                      r.titre.toLowerCase().contains(query.toLowerCase()))
                      .toList();

                  return ListView.builder(
                    itemCount: recettes.length,
                    padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                    itemBuilder: (context, index) {
                      final recette = recettes[index];
                      final isFavorite = favoriteIds.contains(recette.id);

                      return Container(
                        margin: const EdgeInsets.only(bottom: 16),
                        decoration: BoxDecoration(
                          color: const Color(0xFFDDE8D5),
                          borderRadius: BorderRadius.circular(20),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.grey.withOpacity(0.3),
                              blurRadius: 6,
                              offset: const Offset(2, 4),
                            ),
                          ],
                        ),
                        child: Row(
                          children: [
                            ClipRRect(
                              borderRadius: const BorderRadius.only(
                                topLeft: Radius.circular(20),
                                bottomLeft: Radius.circular(20),
                              ),
                              child: Image.network(
                                recette.imageUrl,
                                width: 100,
                                height: 100,
                                fit: BoxFit.cover,
                              ),
                            ),
                            Expanded(
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 10, vertical: 8),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                      children: [
                                        Expanded(
                                          child: Text(
                                            recette.titre,
                                            style: GoogleFonts.poppins(
                                              fontWeight: FontWeight.w600,
                                              fontSize: 14,
                                              color: Colors.black87,
                                            ),
                                          ),
                                        ),
                                        IconButton(
                                          icon: Icon(
                                            isFavorite
                                                ? Icons.favorite
                                                : Icons.favorite_border,
                                            color: isFavorite
                                                ? Colors.red
                                                : Colors.grey.shade600,
                                          ),
                                          onPressed: () =>
                                              toggleFavorite(recette.id),
                                        ),
                                      ],
                                    ),
                                    const SizedBox(height: 5),
                                    ElevatedButton(
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: Colors.grey.shade800,
                                        shape: RoundedRectangleBorder(
                                          borderRadius:
                                          BorderRadius.circular(10),
                                        ),
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 18, vertical: 6),
                                      ),
                                      onPressed: () {
                                        Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                            builder: (_) =>
                                                RecetteDetailleeScreen(
                                                    recette: recette),
                                          ),
                                        );
                                      },
                                      child: Text(
                                        'View',
                                        style: GoogleFonts.poppins(
                                          fontSize: 14,
                                          color: Colors.white,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
