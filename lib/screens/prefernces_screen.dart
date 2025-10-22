import 'package:flutter/material.dart';
import '../services/preferences_services.dart';
import '../services/user_service.dart';

class PreferencesScreen extends StatefulWidget {
  const PreferencesScreen({super.key});

  @override
  State<PreferencesScreen> createState() => _PreferencesScreenState();
}

class _PreferencesScreenState extends State<PreferencesScreen> {
  String _selectedSkin = 'Dry';
  final List<String> _allergies = [];
  final prefsService = PreferencesService();
  final userService = UserService();

  void _toggleAllergy(String allergy) {
    setState(() {
      if (_allergies.contains(allergy)) {
        _allergies.remove(allergy);
      } else {
        _allergies.add(allergy);
      }
    });
  }

  Future<void> _savePrefs() async {
    try {
      // ✅ Sauvegarde locale
      await prefsService.savePreferences(
        skinType: _selectedSkin,
        allergies: _allergies,
      );

      // 🌍 (Optionnel) Sauvegarde dans MongoDB
      await userService.updatePreferences(
        "671f1a2b9b01cd48b6a1f333", // ID de ton user MongoDB
        _selectedSkin,
        _allergies,
      );

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Préférences sauvegardées ✅')),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Erreur : $e')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Mes Préférences')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Type de peau :'),
            DropdownButton<String>(
              value: _selectedSkin,
              onChanged: (value) => setState(() => _selectedSkin = value!),
              items: const [
                DropdownMenuItem(value: 'Dry', child: Text('Peau sèche')),
                DropdownMenuItem(value: 'Oily', child: Text('Peau grasse')),
                DropdownMenuItem(value: 'Normal', child: Text('Peau normale')),
              ],
            ),
            const SizedBox(height: 20),
            const Text('Allergies :'),
            Wrap(
              spacing: 10,
              children: ['Miel', 'Aloe', 'Citron', 'Avocat'].map((a) {
                return FilterChip(
                  label: Text(a),
                  selected: _allergies.contains(a),
                  onSelected: (_) => _toggleAllergy(a),
                );
              }).toList(),
            ),
            const Spacer(),
            ElevatedButton(
              onPressed: _savePrefs,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
                minimumSize: const Size(double.infinity, 48),
              ),
              child: const Text('Sauvegarder'),
            ),
          ],
        ),
      ),
    );
  }
}
