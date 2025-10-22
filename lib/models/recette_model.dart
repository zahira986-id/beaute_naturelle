class Recette {
  final String id;
  final String titre;
  final String description;
  final String imageUrl;
  final List<String> ingredients;
  final List<String> etapes;
  final String skinType; // 🆕 Ajouté

  Recette({
    required this.id,
    required this.titre,
    required this.description,
    required this.imageUrl,
    required this.ingredients,
    required this.etapes,
    required this.skinType, // 🆕
  });

  factory Recette.fromJson(Map<String, dynamic> json) {
    return Recette(
      id: json['_id']?.toString() ?? '',
      titre: json['titre'] ?? '',
      description: json['description'] ?? '',
      imageUrl: json['imageUrl'] ?? '',
      ingredients: List<String>.from(json['ingredients'] ?? []),
      etapes: List<String>.from(json['etapes'] ?? []),
      skinType: json['skinType'] ?? 'All', // 🆕 valeur par défaut si absente
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'titre': titre,
      'description': description,
      'imageUrl': imageUrl,
      'ingredients': ingredients,
      'etapes': etapes,
      'skinType': skinType,
    };
  }
}
