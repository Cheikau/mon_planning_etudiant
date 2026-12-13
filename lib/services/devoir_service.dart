
import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../modeles/devoir.dart';

class DevoirService {
  static final List<Devoir> devoirs = [];

  static const String _cle = 'mes_devoirs';

  static final SharedPreferencesAsync _prefs =
      SharedPreferencesAsync();

  // Charger les devoirs déjà enregistrés
  static Future<void> chargerDevoirs() async {
    final String? donnees = await _prefs.getString(_cle);

    if (donnees == null) {
      return;
    }

    final List<dynamic> liste = jsonDecode(donnees);

    devoirs
      ..clear()
      ..addAll(
        liste.map(
          (element) => Devoir.fromJson(
            Map<String, dynamic>.from(element as Map),
          ),
        ),
      );
  }

  // Enregistrer tous les devoirs
  static Future<void> sauvegarderDevoirs() async {
    final String donnees = jsonEncode(
      devoirs.map((devoir) => devoir.toJson()).toList(),
    );

    await _prefs.setString(_cle, donnees);
  }
}
