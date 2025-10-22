import 'package:beaute_naturelle/models/recette_model.dart';
import 'package:beaute_naturelle/screens/detail_recette_screen.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:beaute_naturelle/screens/liste_recettes_screen.dart';
import 'package:beaute_naturelle/screens/recipes/recipes_screen.dart';
// Assuming BottomNavBar is in a separate file, but we will define it below for completeness.

// ---------------------------------------------------
// The BottomNavBar definition is included here for context, but in a real Flutter app,
// it should be in its own file (e.g., widgets/bottom_nav_bar.dart)
// ---------------------------------------------------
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
  String hoveredNav = "";
  // Define the consistent color for the Navbar background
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
          color: navBarColor.withOpacity(0.9), // Adjusted opacity for better blur effect
          padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 6),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _buildNavItem(
                label: "Home",
                iconPath: 'assets/images/icone-home.png',
              ),
              _buildNavItem(
                label: "Recipes",
                iconPath: 'assets/images/icone-recette.svg',
              ),
              _buildNavItem(
                label: "Passport",
                iconPath: 'assets/images/icone-passport.png',
              ),
              _buildNavItem(
                label: "Profile",
                iconPath: 'assets/images/icone-profil.png',
              ),
            ],
          ),
        ),
      ),
    );
  }
}
// ---------------------------------------------------
// End of BottomNavBar definition
// ---------------------------------------------------


class ResultScreen extends StatefulWidget {
  const ResultScreen({super.key, required this.skinType});
  final String skinType;

  @override
  State<ResultScreen> createState() => _ResultScreenState();
}

class _ResultScreenState extends State<ResultScreen> {
  // Use a string to track the selected navigation item, matching the label in BottomNavBar
  String _selectedNav = "Recipes"; // 'Recipes' or 'Home' might be a better default for this result screen

  static const Color softBackground = Color(0xFFF5F5F3);
  static const Color darkGreen = Color(0xFF67815A); // Used for consistency

  // Removed unused color constants (mediumGreen, lightGreen, pastelGreen, comboGreen)

  void _onNavChange(String newNav) {
    setState(() => _selectedNav = newNav);

    // Navigation logic based on the string label from the BottomNavBar
    switch (newNav) {
      case "Home":
      // Assuming 'Home' is the RecipesScreen based on your previous code
        Navigator.pushReplacement(
            context, MaterialPageRoute(builder: (_) => const RecipesScreen()));
        break;
      case "Recipes":
      // Navigate to the full list of recipes
        Navigator.push(
            context, MaterialPageRoute(builder: (_) => const ListeRecettesScreen()));
        break;
      case "Passport":
      // Add navigation for Passport Screen
      // Navigator.push(context, MaterialPageRoute(builder: (_) => const PassportScreen()));
        break;
      case "Profile":
      // Add navigation for Profile Screen
      // Navigator.push(context, MaterialPageRoute(builder: (_) => const ProfileScreen()));
        break;
    }
  }

  // 🌿 STYLE AMÉLIORÉ POUR LES RECOMMANDATIONS (Kept from original code)
  Widget _buildRecommendationItem(dynamic content) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.only(top: 3.0),
            child: Text(
              "•",
              style: TextStyle(fontSize: 18, color: Color(0xFF5A5A5A)),
            ),
          ),
          const SizedBox(width: 6),
          Expanded(
            child: content is String
                ? Text(
              content,
              style: GoogleFonts.poppins(
                color: const Color(0xFF5A5A5A),
                fontSize: 15,
                fontWeight: FontWeight.w500,
                fontStyle: FontStyle.italic,
                height: 1.4,
              ),
            )
                : DefaultTextStyle.merge(
              style: GoogleFonts.poppins(
                color: const Color(0xFF5A5A5A),
                fontSize: 15,
                fontWeight: FontWeight.w500,
                fontStyle: FontStyle.italic,
                height: 1.4,
              ),
              child: content,
            ),
          ),
        ],
      ),
    );
  }

  // Removed unused _buildDropdown and _buildNavItem from _ResultScreenState

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: softBackground,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.menu, color: Color(0xFF5A5A5A), size: 30),
          onPressed: () {},
        ),
        title: Text(
          'Result',
          style: GoogleFonts.poppins(
            color: const Color(0xFF5A5A5A),
            fontSize: 22,
            fontWeight: FontWeight.w600,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_none,
                color: Color(0xFF5A5A5A), size: 28),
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

      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
        child: Column(
          children: [
            const SizedBox(height: 10),

            Text(
              "Hello Sarah, this is your\n${widget.skinType} skin result",
              textAlign: TextAlign.center,
              style: GoogleFonts.poppins(
                color: const Color(0xFF5A5A5A),
                fontSize: 22,
                fontWeight: FontWeight.w600,
              ),
            ),

            const SizedBox(height: 20),

            const CircleAvatar(
              radius: 60,
              backgroundColor: Colors.white,
              backgroundImage: AssetImage('assets/images/profil.jpg'),
            ),


            const SizedBox(height: 25),

            Stack(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(25),
                  child: Image.asset(
                    'assets/images/back.jpg',
                    fit: BoxFit.cover,
                  ),
                ),

                Container(
                  // Reduced margin to fit better within the screen width
                  margin: const EdgeInsets.symmetric(horizontal: 0, vertical: 0),
                  padding: const EdgeInsets.all(22),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.9),
                    borderRadius: BorderRadius.circular(25),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black12,
                        blurRadius: 10,
                        offset: const Offset(0, 5),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Your skin is dry and shows minimal signs of aging.",
                        style: GoogleFonts.poppins(
                          color: const Color(0xFF5A5A5A),
                          fontSize: 20,
                          fontWeight: FontWeight.w600,
                          fontStyle: FontStyle.italic,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        "Here's what we recommend for you:",
                        style: GoogleFonts.poppins(
                          color: Colors.black87,
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                          fontStyle: FontStyle.italic,
                        ),
                      ),
                      const SizedBox(height: 12),

                      _buildRecommendationItem(
                          "Use a gentle cleanser to avoid stripping natural oils. Moisturize morning and night to maintain hydration."),
                      _buildRecommendationItem(
                          "Consider using a serum with hyaluronic acid or vitamin C."),
                      _buildRecommendationItem(
                          "Apply SPF daily to protect against premature aging."),
                      _buildRecommendationItem(
                          "Stay hydrated and eat antioxidant-rich foods for a healthy glow."),
                    ],
                  ),
                ),
              ],
            ),

            const SizedBox(height: 25),

            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => RecetteDetailleeScreen(recette: Recette(
                      id: 'dummy_id',
                      titre: 'Recommended Recipe',
                      description: 'Recipe tailored for ${widget.skinType} skin.',
                      imageUrl: '',
                      ingredients: [],
                      etapes: [],
                      skinType: widget.skinType,
                    )),
                  ),
                );
              },

              style: ElevatedButton.styleFrom(
                backgroundColor: darkGreen, // Use darkGreen for consistency
                padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
              ),
              child: Text(
                "Recipe",
                style: GoogleFonts.poppins(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                  fontStyle: FontStyle.italic,
                ),
              ),
            ),

            const SizedBox(height: 30),

            Container(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
              width: 300,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(25),
              ),
              child: const Row(
                children: [
                  SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      "Share your skincare results\nand explore other users",
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 14,
                      ),
                    ),
                  ),
                  Icon(Icons.share, color: Colors.black, size: 30),
                ],
              ),
            ),

            const SizedBox(height: 30),
          ],
        ),
      ),

      // 🌟 NEW BOTTOM NAVIGATION BAR
      bottomNavigationBar: BottomNavBar(
        selectedNav: _selectedNav,
        onNavChange: _onNavChange,
      ),
    );
  }
}