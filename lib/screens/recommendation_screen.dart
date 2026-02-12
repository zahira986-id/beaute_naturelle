import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'dart:ui';
import 'package:flutter_svg/flutter_svg.dart';
import '../models/recette_model.dart';
import '../services/recette-service.dart';
import '../screens/liste_recettes_screen.dart';
import '../screens/result_screen.dart';
import '../screens/recipes/recipes_screen.dart';
import '../screens/detail_recette_screen.dart';

import 'package:beaute_naturelle/widgets/nav_bar.dart' hide BottomNavBar;
class RecommendationsScreen extends StatefulWidget {
  const RecommendationsScreen({super.key, required this.selectedSkin});
  final String selectedSkin;

  @override
  State<RecommendationsScreen> createState() => _RecommendationsScreenState();
}

class _RecommendationsScreenState extends State<RecommendationsScreen> {
  String _selectedNav = "Recipes";
  final RecetteService _recetteService = RecetteService();
  late Future<List<Recette>> _recettes;
  final Set<String> _favoris = {};

  @override
  void initState() {
    super.initState();
    _recettes = _recetteService.fetchRecettes();
  }

  void _onNavChange(String newNav) {
    setState(() => _selectedNav = newNav);

    switch (newNav) {
      case "Home":
        Navigator.pushReplacement(
            context, MaterialPageRoute(builder: (_) => const RecipesScreen()));
        break;
      case "Recipes":
        Navigator.push(
            context, MaterialPageRoute(builder: (_) => const ListeRecettesScreen()));
        break;
      case "Passport":
        break;
      case "Profile":
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F6F2),
      bottomNavigationBar: BottomNavBar(
        selectedNav: _selectedNav,
        onNavChange: _onNavChange,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              _buildHeader(),
              const SizedBox(height: 10),
              _buildRecettesSection(),
            ],
          ),
        ),
      ),
    );
  }

  // 🔹 HEADER IDENTIQUE AU DESIGN DE TON CAMARADE
  Widget _buildHeader() {
    return Stack(
      children: [
        // Image de fond
        Positioned(
          top: 100,
          left: 0,
          right: 0,
          child: Container(
            height: 400,
            width: double.infinity,
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage("assets/images/back.jpg"),
                fit: BoxFit.cover,
              ),
            ),
          ),
        ),

        // Couche transparente
        Container(
          height: 400,
          width: double.infinity,
          color: Colors.white.withOpacity(0.0),
        ),

        // Ligne du haut : menu, titre, icônes
        Positioned(
          top: 0,
          left: 16,
          right: 16,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  const Icon(Icons.menu, color: Colors.black87),
                  const SizedBox(width: 8),
                  Text(
                    "Recommendations",
                    style: GoogleFonts.itim(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                ],
              ),
              Row(
                children: [
                  const Icon(Icons.notifications_none, color: Colors.black87),
                  const SizedBox(width: 10),
                  Container(
                    width: 36,
                    height: 36,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border:
                      Border.all(color: Colors.grey.shade300, width: 1),
                      image: const DecorationImage(
                        image: AssetImage("assets/images/logo.png"),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),

        // Barre de recherche
        Positioned(
          top: 45,
          left: 16,
          right: 16,
          child: Row(
            children: [
              Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                ),
                child: const Padding(
                  padding: EdgeInsets.all(0.0),
                  child: Icon(Icons.arrow_back_ios_new,
                      size: 20, color: Colors.black87),
                ),
              ),
              const SizedBox(width: 5),
              Expanded(
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: const TextField(
                    decoration: InputDecoration(
                      hintText: "Search",
                      hintStyle: TextStyle(color: Colors.grey),
                      border: InputBorder.none,
                      suffixIcon:
                      Icon(Icons.search, size: 30, color: Colors.grey),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),

        // Bloc NATURALS Recipes
        Positioned(
          top: 200,
          left: 0,
          right: 0,
          child: Center(
            child: Container(
              width: 250,
              padding:
              const EdgeInsets.symmetric(horizontal: 22, vertical: 12),
              decoration: BoxDecoration(
                color: const Color(0xFFDCE8CC).withOpacity(0.9),
                borderRadius: BorderRadius.circular(18),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.15),
                    blurRadius: 6,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                children: [
                  Text(
                    "NATURALS",
                    style: GoogleFonts.itim(
                      fontSize: 38,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  Text(
                    "Recipes",
                    style: GoogleFonts.itim(
                      fontSize: 38,
                      fontWeight: FontWeight.bold,
                      color: const Color(0xFF8CA87D),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  // 🔹 LISTE DES RECETTES (dynamique, même design)
  Widget _buildRecettesSection() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Recommended recipes",
                style: GoogleFonts.itim(
                  fontSize: 22,
                  fontWeight: FontWeight.w600,
                  color: Colors.grey.shade800,
                ),
              ),
              GestureDetector(
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (_) => const ListeRecettesScreen()),
                ),
                child: Text(
                  "ALL",
                  style: GoogleFonts.itim(
                    fontSize: 16,
                    color: Colors.grey.shade700,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),

          // FutureBuilder dynamique
          FutureBuilder<List<Recette>>(
            future: _recettes,
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Center(child: CircularProgressIndicator());
              } else if (snapshot.hasError) {
                return Center(
                    child: Text("Erreur : ${snapshot.error}",
                        style: const TextStyle(color: Colors.red)));
              } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
                return const Center(child: Text("Aucune recette trouvée"));
              }

              final recettes = snapshot.data!
                  .where((r) => r.skinType.toLowerCase() ==
                  widget.selectedSkin.toLowerCase())
                  .toList();

              if (recettes.isEmpty) {
                return Center(
                    child: Text(
                        "No recipes found for ${widget.selectedSkin} skin type."));
              }

              return Column(
                children: recettes.asMap().entries.map((entry) {
                  final index = entry.key;
                  final recette = entry.value;
                  final isEven = index % 2 == 1;
                  final isFavorite = _favoris.contains(recette.id);

                  return Container(
                    margin: const EdgeInsets.only(bottom: 16),
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFCFBF8),
                      borderRadius: BorderRadius.circular(18),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.08),
                          blurRadius: 6,
                          offset: const Offset(0, 3),
                        ),
                      ],
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: isEven
                          ? MainAxisAlignment.end
                          : MainAxisAlignment.start,
                      children: [
                        if (!isEven)
                          _buildImage(recette, isFavorite),
                        const SizedBox(width: 12),
                        Expanded(
                          child: _buildRecetteText(recette, isEven),
                        ),
                        const SizedBox(width: 12),
                        if (isEven)
                          _buildImage(recette, isFavorite),
                      ],
                    ),
                  );
                }).toList(),
              );
            },
          ),
        ],
      ),
    );
  }

  // 🔹 Image + cœur + titre
  Widget _buildImage(Recette recette, bool isFavorite) {
    return Column(
      children: [
        Stack(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(14),
              child: recette.imageUrl.isNotEmpty
                  ? Image.network(
                recette.imageUrl,
                width: 90,
                height: 90,
                fit: BoxFit.cover,
              )
                  : Image.asset(
                "assets/images/default.jpg",
                width: 90,
                height: 90,
                fit: BoxFit.cover,
              ),
            ),
            Positioned(
              bottom: 5,
              right: 5,
              child: GestureDetector(
                onTap: () {
                  setState(() {
                    if (isFavorite) {
                      _favoris.remove(recette.id);
                    } else {
                      _favoris.add(recette.id);
                    }
                  });
                },
                child: Icon(
                  isFavorite ? Icons.favorite : Icons.favorite_border,
                  color: isFavorite ? Colors.red : Colors.white,
                  size: 20,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 6),
        Text(
          recette.titre,
          style: GoogleFonts.itim(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.grey.shade900,
          ),
        ),
      ],
    );
  }

  // 🔹 Texte principal (description + instructions)
  Widget _buildRecetteText(Recette recette, bool isEven) {
    final hasInstructions = recette.etapes.isNotEmpty;

    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
              builder: (_) => ResultScreen(skinType: widget.selectedSkin)),
        );
      },
      child: Column(
        crossAxisAlignment:
        isEven ? CrossAxisAlignment.end : CrossAxisAlignment.start,
        children: [
          Text(
            recette.description,
            style: GoogleFonts.itim(
              fontSize: 14,
              color: Colors.grey.shade800,
              height: 1.4,
            ),
            textAlign: isEven ? TextAlign.right : TextAlign.left,
          ),
          if (hasInstructions) ...[
            const SizedBox(height: 6),
            Text(
              "INSTRUCTIONS FOR USE:",
              style: GoogleFonts.itim(
                fontSize: 13.5,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
              textAlign: isEven ? TextAlign.right : TextAlign.left,
            ),
            const SizedBox(height: 4),
            Text(
              recette.etapes.join(" → "),
              style: GoogleFonts.itim(
                fontSize: 15,
                color: Colors.grey.shade700,
                height: 1.4,
              ),
              textAlign: isEven ? TextAlign.right : TextAlign.left,
            ),
          ],
          const SizedBox(height: 6),
          const Icon(Icons.arrow_forward_ios,
              size: 16, color: Colors.grey),
        ],
      ),
    );
  }
}
