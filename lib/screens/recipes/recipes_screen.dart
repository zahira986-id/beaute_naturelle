import 'package:beaute_naturelle/screens/recommendation_screen.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../services/preferences_services.dart';
import '../liste_recettes_screen.dart';
import 'allergy_screen.dart';

class RecipesScreen extends StatefulWidget {
  const RecipesScreen({super.key});

  @override
  State<RecipesScreen> createState() => _RecipesScreenState();
}

class _RecipesScreenState extends State<RecipesScreen> {
  int _selectedIndex = 0;

  final List<Map<String, String>> allSkins = [
    {'label': 'Normal', 'image': 'assets/images/normal.png'},
    {'label': 'Dry', 'image': 'assets/images/dry.png'},
    {'label': 'Combination', 'image': 'assets/images/combination.png'},
    {'label': 'Oily', 'image': 'assets/images/oily.png'},
  ];

  String? selectedSkin;
  String query = '';
  String? selectedCulture;
  String? selectedOrigine;

  // 🎨 Palette de couleurs inspirée de ton image
  static const Color darkGreen = Color(0xFF67815A);
  static const Color mediumGreen = Color(0xFFA0B793);
  static const Color lightGreen = Color(0xFFEAF1DF);
  static const Color pastelGreen = Color(0xFFB2DD9C);
  static const Color comboGreen = Color(0xFFBEC9B8);

  void _onItemTapped(int index) {
    setState(() => _selectedIndex = index);

    // Navigation simple selon l’icône
    switch (index) {
      case 0:
        break; // Home (écran actuel)
      case 1:
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const ListeRecettesScreen()),
        );
        break;
      case 2:
      // Page future (ex : culture)
        break;
      case 3:
      // Profil ou paramètres
        break;
    }
  }

  /// 🌿 Élément du navbar avec animation
  Widget _buildNavItem(IconData icon, int index) {
    final bool isSelected = _selectedIndex == index;
    return GestureDetector(
      onTap: () => _onItemTapped(index),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        padding: EdgeInsets.symmetric(
            horizontal: isSelected ? 18 : 10, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? darkGreen : Colors.transparent,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Icon(
          icon,
          color: isSelected ? Colors.white : darkGreen,
          size: 28,
        ),
      ),
    );
  }

  /// 🌿 Dropdown commun
  Widget _buildDropdown(String label, String? value, List<String> items,
      ValueChanged<String?> onChanged) {
    return Expanded(
      child: Container(
        height: 40,
        margin: const EdgeInsets.symmetric(horizontal: 5),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.4),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: mediumGreen),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 12),
        child: DropdownButtonHideUnderline(
          child: DropdownButton<String>(
            dropdownColor: lightGreen,
            value: value,
            hint: Text(
              label,
              style: GoogleFonts.poppins(
                color: Colors.white,
                fontSize: 15,
                fontWeight: FontWeight.w500,
              ),
            ),
            items: items
                .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                .toList(),
            onChanged: onChanged,
            icon: const Icon(Icons.keyboard_arrow_down_rounded,
                color: Colors.white),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final filteredSkins = allSkins
        .where((skin) =>
        skin['label']!.toLowerCase().contains(query.toLowerCase()))
        .toList();

    // Remplacement du ScaffoldWithNavBar incorrect par le Scaffold standard
    return Scaffold(
      backgroundColor: Colors.white,

      // 🌿 Barre de navigation animée
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: mediumGreen,
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(30),
            topRight: Radius.circular(30),
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 8,
              offset: const Offset(0, -2),
            ),
          ],
        ),
        padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 10),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            _buildNavItem(Icons.home_rounded, 0),
            _buildNavItem(Icons.menu_book_rounded, 1),
            _buildNavItem(Icons.public_rounded, 2),
            _buildNavItem(Icons.person_outline_rounded, 3),
          ],
        ),
      ),

      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// 🌿 IMAGE DE FOND
              Stack(
                children: [
                  ClipRRect(
                    borderRadius: const BorderRadius.only(
                      bottomLeft: Radius.circular(25),
                      bottomRight: Radius.circular(25),
                    ),
                    child: Image.asset(
                      'assets/images/face_mask.jpg',
                      height: 370,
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

                  /// 🔍 Barre de recherche + filtres
                  Positioned(
                    bottom: 200,
                    left: 20,
                    right: 20,
                    child: Column(
                      children: [
                        // Champ de recherche
                        Container(
                          height: 42,
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.4),
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(color: mediumGreen, width: 1),
                            boxShadow: [
                              BoxShadow(
                                color: darkGreen.withOpacity(0.15),
                                blurRadius: 4,
                                offset: const Offset(0, 2),
                              ),
                            ],
                          ),
                          child: TextField(
                            onChanged: (value) => setState(() => query = value),
                            style: GoogleFonts.poppins(
                              fontSize: 16,
                              color: darkGreen,
                            ),
                            decoration: const InputDecoration(
                              hintText: 'Research by location',
                              hintStyle: TextStyle(
                                color: Colors.white70,
                                fontSize: 16,
                                fontWeight: FontWeight.w500,
                              ),
                              border: InputBorder.none,
                              prefixIcon:
                              Icon(Icons.location_on, color: Colors.white),
                              suffixIcon:
                              Icon(Icons.search, color: Colors.white),
                              contentPadding: EdgeInsets.symmetric(
                                  vertical: 10, horizontal: 10),
                            ),
                          ),
                        ),
                        const SizedBox(height: 10),

                        // Filtres Culture & Origine
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            _buildDropdown("Culture", selectedCulture,
                                ["Marocaine", "Française", "Asiatique"], (v) {
                                  setState(() => selectedCulture = v);
                                }),
                            _buildDropdown("Origine", selectedOrigine,
                                ["Naturelle", "Synthétique"], (v) {
                                  setState(() => selectedOrigine = v);
                                }),
                          ],
                        ),
                      ],
                    ),
                  ),

                  /// 🌸 Décorations SVG
                  Positioned(
                    bottom: 80,
                    left: 70,
                    child: Transform.rotate(
                      angle: 15,
                      child: SvgPicture.asset(
                        'assets/images/Vector.svg',
                        width: 25,
                        height: 30,
                        color: comboGreen,
                        // Ensure color property is correct if SVG is monochrome
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: 65,
                    left: 33,
                    child: Transform.rotate(
                      angle: -1.9,
                      child: SvgPicture.asset(
                        'assets/images/Vector-1.svg',
                        width: 40,
                        height: 40,
                        color: comboGreen,
                        // Ensure color property is correct if SVG is monochrome
                      ),
                    ),
                  ),

                  /// 🌸 Titres Skin / Allergy / View All
                  Positioned(
                    bottom: 30,
                    left: 20,
                    right: 20,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Skin Type',
                          style: GoogleFonts.poppins(
                            fontWeight: FontWeight.w600,
                            color: Colors.white,
                            fontSize: 20,
                            fontStyle: FontStyle.italic,
                            decoration: TextDecoration.underline,
                            decorationColor: Colors.white,
                          ),
                        ),
                        GestureDetector(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => const AllergyScreen(),
                              ),
                            );
                          },
                          child: Text(
                            'Allergy Type',
                            style: GoogleFonts.poppins(
                              color: Colors.white,
                              fontWeight: FontWeight.w600,
                              fontSize: 20,
                              fontStyle: FontStyle.italic,
                            ),
                          ),
                        ),
                        GestureDetector(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => const ListeRecettesScreen(),
                              ),
                            );
                          },
                          child: Text(
                            'View ALL',
                            style: GoogleFonts.poppins(
                              color: Colors.white,
                              fontWeight: FontWeight.w600,
                              fontSize: 20,
                              fontStyle: FontStyle.italic,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 25),

              /// 🧴 CARTES TYPES DE PEAU
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                child: GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 15,
                    mainAxisSpacing: 25,
                    childAspectRatio: 0.9,
                  ),
                  itemCount: filteredSkins.length,
                  itemBuilder: (context, index) {
                    final skin = filteredSkins[index];
                    final Map<String, Color> skinColors = {
                      'Normal': lightGreen,
                      'Dry': mediumGreen,
                      'Combination': comboGreen,
                      'Oily': pastelGreen,
                    };

                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        GestureDetector(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => RecommendationsScreen(selectedSkin: skin['label']!),
                              ),
                            );
                          },
                          child: Container(
                            height: 150,
                            width: 180,
                            decoration: BoxDecoration(
                              color: skinColors[skin['label']] ?? Colors.white,
                              borderRadius: BorderRadius.circular(16),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.1),
                                  blurRadius: 6,
                                  offset: const Offset(2, 2),
                                ),
                              ],
                            ),
                            child: Center(
                              child: CircleAvatar(
                                radius: 40,
                                backgroundColor: Colors.white,
                                backgroundImage:
                                AssetImage(skin['image']!),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 10),
                        Text(
                          skin['label']!,
                          style: GoogleFonts.poppins(
                            fontSize: 20,
                            fontWeight: FontWeight.w700,
                            fontStyle: FontStyle.italic,
                            color: Colors.black87,
                          ),
                        ),
                        Text(
                          "Skin",
                          style: GoogleFonts.poppins(
                            fontSize: 18,
                            fontWeight: FontWeight.w400,
                            color: Colors.black54,
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ),

              const SizedBox(height: 100),
            ],
          ),
        ),
      ),
    );
  }
}