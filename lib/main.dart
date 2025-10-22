
import 'package:beaute_naturelle/screens/recipes/recipes_screen.dart';
import 'package:beaute_naturelle/screens/result_screen.dart';
import 'package:flutter/material.dart';
import 'screens/liste_recettes_screen.dart';
import 'screens/recommendation_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}): super(key: key);
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Skin Recipes',

      //home: const RecommendationsScreen(),
      home: const RecipesScreen(),
    );
  }
}
