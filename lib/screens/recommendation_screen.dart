import 'package:beaute_naturelle/screens/result_screen.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:beaute_naturelle/screens/liste_recettes_screen.dart';
import 'package:beaute_naturelle/screens/recipes/recipes_screen.dart';
import 'package:beaute_naturelle/models/recette_model.dart';
import 'package:beaute_naturelle/screens/detail_recette_screen.dart';
import '../services/recette-service.dart';
// import 'package:beaute_naturelle/widgets/bottom_nav_bar.dart'; // Assume this path for BottomNavBar

// To make this file runnable, I'm including a placeholder for BottomNavBar
// You must ensure the real BottomNavBar is imported in your project.
// --- START: Placeholder BottomNavBar for reference ---
import 'dart:ui';
import 'package:flutter_svg/flutter_svg.dart';

class BottomNavBar extends StatefulWidget {
  final String selectedNav;
  final Function(String) onNavChange;

  const BottomNavBar({
    Key? key,
    required this.selectedNav,
    required this.onNavChange,
  }) : super(key: key);

  @override
  State<BottomNavBar> createState() => _BottomNavBarState();
}

class _BottomNavBarState extends State<BottomNavBar> {
  // Navigation items structure used for logic:
  final List<Map<String, String>> navItems = [
    {'label': "Home", 'iconPath': 'assets/images/icone-home.png'},
    {'label': "Recipes", 'iconPath': 'assets/images/icone-recette.svg'},
    {'label': "Passport", 'iconPath': 'assets/images/icone-passport.png'},
    {'label': "Profile", 'iconPath': 'assets/images/icone-profil.png'},
  ];

  static const Color navBarColor = Color(0xFF8CA87D);

  Widget _buildNavItem({required String label, required String iconPath}) {
    final bool isActive = widget.selectedNav == label;
    final bool isSvg = iconPath.toLowerCase().endsWith('.svg');

    return GestureDetector(
      onTap: () => widget.onNavChange(label),
      child: SizedBox(
        width: 75,
        height: 60,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(
              height: 26,
              width: 26,
              child: isSvg
                  ? SvgPicture.asset(
                iconPath,
                colorFilter: ColorFilter.mode(
                  isActive ? Colors.white : Colors.white70,
                  BlendMode.srcIn,
                ),
              )
                  : ColorFiltered(
                colorFilter: ColorFilter.mode(
                  isActive ? Colors.white : Colors.white70,
                  BlendMode.srcIn,
                ),
                child: Image.asset(iconPath, fit: BoxFit.contain),
              ),
            ),
            const SizedBox(height: 4),
            AnimatedOpacity(
              opacity: isActive ? 1.0 : 0.0,
              duration: const Duration(milliseconds: 150),
              child: Text(
                label,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                  height: 1.2,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: const BorderRadius.only(
        topLeft: Radius.circular(25),
        topRight: Radius.circular(25),
      ),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
        child: Container(
          color: navBarColor.withOpacity(0.9),
          padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 6),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: navItems.map((item) => _buildNavItem(
              label: item['label']!,
              iconPath: item['iconPath']!,
            )).toList(),
          ),
        ),
      ),
    );
  }
}
// --- END: Placeholder BottomNavBar ---


class RecommendationsScreen extends StatefulWidget {
  const RecommendationsScreen({super.key, required this.selectedSkin});
  final String selectedSkin;

  @override
  State<RecommendationsScreen> createState() => _RecommendationsScreenState();
}

class _RecommendationsScreenState extends State<RecommendationsScreen> {
  // 1. Change to String to match BottomNavBar's logic. Set 'Recipes' as default as this screen is recipe-focused.
  String _selectedNav = "Recipes";

  final RecetteService _recetteService = RecetteService();
  late Future<List<Recette>> _recettes;
  final Set<String> _favoris = {};

  static const Color textGray = Color(0xFF5A5A5A);
  // Removed static const Color mediumGreen = Color(0xFF9CAF88); as it's no longer needed for the nav bar.

  @override
  void initState() {
    super.initState();
    _recettes = _recetteService.fetchRecettes();
  }

  // 2. New navigation function using string labels
  void _onNavChange(String newNav) {
    setState(() => _selectedNav = newNav);

    switch (newNav) {
      case "Home":
      // Navigate to the main RecipesScreen (Home)
        Navigator.pushReplacement(
            context, MaterialPageRoute(builder: (_) => const RecipesScreen()));
        break;
      case "Recipes":
      // This is the current screen's context, but usually navigates to the full list.
        Navigator.push(
            context, MaterialPageRoute(builder: (_) => const ListeRecettesScreen()));
        break;
      case "Passport":
      // Placeholder for Passport Screen
        break;
      case "Profile":
      // Placeholder for Profile Screen
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.menu, color: textGray, size: 30),
          onPressed: () {},
        ),
        title: Text(
          'Recommendation',
          style: GoogleFonts.poppins(
            color: textGray,
            fontSize: 22,
            fontWeight: FontWeight.w600,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_none,
                color: textGray, size: 28),
            onPressed: () {},
          ),
          Padding(
            padding: const EdgeInsets.only(right: 15),
            child: Image.asset(
              'assets/images/logo.png',
              height: 30,
              width: 30,
            ),
          ),
        ],
      ),

      body: Column(
        children: [
          Stack(
            alignment: Alignment.center,
            children: [
              Image.asset(
                'assets/images/back.jpg',
                width: double.infinity,
                height: 180,
                fit: BoxFit.cover,
              ),
              Column(
                children: [
                  Text(
                    "NATURALS",
                    style: GoogleFonts.lemon(
                      color: Colors.white,
                      fontSize: 36,
                    ),
                  ),
                  Text(
                    "Recipes",
                    style: GoogleFonts.lemon(
                      color: const Color(0xFF8CA87D),
                      fontSize: 36,
                    ),
                  ),
                ],
              ),
            ],
          ),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Recommended recipes",
                  style: GoogleFonts.poppins(
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                    color: textGray,
                  ),
                ),
                GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (_) => const ListeRecettesScreen()),
                    );
                  },
                  child: Text(
                    "ALL",
                    style: GoogleFonts.itim(
                      fontSize: 18,
                      color: Colors.black,
                    ),
                  ),
                ),
              ],
            ),
          ),

          Expanded(
            child: FutureBuilder<List<Recette>>(
              future: _recettes,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                } else if (snapshot.hasError) {
                  return Center(
                    child: Text("Erreur : ${snapshot.error}",
                        style: const TextStyle(color: Colors.red)),
                  );
                } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
                  return const Center(child: Text("Aucune recette trouvée"));
                }

                final recettes = snapshot.data!;

                // Filter recipes based on selectedSkin here if your Recette model supports it
                final filteredRecettes = recettes.where((r) => r.skinType.toLowerCase() == widget.selectedSkin.toLowerCase()).toList();

                if (filteredRecettes.isEmpty) {
                  return Center(child: Text("No recipes found for ${widget.selectedSkin} skin type."));
                }

                return ListView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  itemCount: filteredRecettes.length,
                  itemBuilder: (context, index) {
                    final r = filteredRecettes[index];
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: _buildRecipeCard(r),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),

      // 3. Replace the custom bottom navigation bar with the new BottomNavBar
      bottomNavigationBar: BottomNavBar(
        selectedNav: _selectedNav,
        onNavChange: _onNavChange,
      ),
    );
  }

  // 🧩 Carte recette avec ❤️ ajouté sur l'image
  Widget _buildRecipeCard(Recette recette) {
    final isFavorite = _favoris.contains(recette.id);

    return GestureDetector(
      onTap: () {
        // Navigate to the ResultScreen with the selected skin type
        // The original code was pointing to ResultScreen, but a typical flow would be DetailScreen first.
        // I'll keep the navigation to ResultScreen as per your last code's intention:
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => ResultScreen(skinType: widget.selectedSkin),
          ),
        );
      },
      child: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
          boxShadow: [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 6,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 🖼️ Image + cœur + titre
            Column(
              children: [
                Stack(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: recette.imageUrl.isNotEmpty
                          ? Image.network(
                        recette.imageUrl,
                        width: 125,
                        height: 90,
                        fit: BoxFit.cover,
                      )
                          : Image.asset(
                        'assets/images/default.jpg',
                        width: 125,
                        height: 90,
                        fit: BoxFit.cover,
                      ),
                    ),
                    Positioned(
                      bottom: 15,
                      right: 5,
                      child: GestureDetector(
                        onTap: () {
                          setState(() {
                            if (isFavorite) {
                              _favoris.remove(recette.id);
                            } else {
                              _favoris.add(recette.id );
                            }
                          });
                        },
                        child: Icon(
                          isFavorite
                              ? Icons.favorite
                              : Icons.favorite_border,
                          color: isFavorite ? Colors.red : Colors.white,
                          size: 22,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  recette.titre,
                  style: GoogleFonts.poppins(
                    color: textGray,
                    fontWeight: FontWeight.w700,
                    fontSize: 13,
                    fontStyle: FontStyle.italic,
                  ),
                ),
              ],
            ),
            const SizedBox(width: 10),

            // 📝 Texte à droite
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    recette.description,
                    style: GoogleFonts.poppins(
                      color: textGray,
                      fontSize: 12,
                      fontWeight: FontWeight.w400,
                      height: 1.3,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    "INSTRUCTIONS FOR USE:",
                    style: GoogleFonts.poppins(
                      color: textGray,
                      fontWeight: FontWeight.w700,
                      fontSize: 11,
                    ),
                  ),
                  Text(
                    recette.etapes.isNotEmpty
                        ? recette.etapes.join(' → ')
                        : "No instructions",
                    style: GoogleFonts.poppins(
                      color: textGray,
                      fontSize: 11,
                      fontWeight: FontWeight.w400,
                      height: 1.3,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

// 4. Removed the old _buildNavItem as it's no longer used.
}