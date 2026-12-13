
import 'dart:convert';
import 'dart:math';

import 'package:crypto/crypto.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthService {
  static final SharedPreferencesAsync _prefs = SharedPreferencesAsync();

  static const String _nomCle = 'compte_nom';
  static const String _emailCle = 'compte_email';
  static const String _selCle = 'compte_sel';
  static const String _motDePasseCle = 'compte_mot_de_passe';
  static const String _connexionCle = 'est_connecte';

  static String _genererSel() {
    final random = Random.secure();
    final nombres = List<int>.generate(
      16,
      (_) => random.nextInt(256),
    );
    return base64Encode(nombres);
  }

  static String _hachage(String motDePasse, String sel) {
    return sha256.convert(
      utf8.encode('$sel:$motDePasse'),
    ).toString();
  }

  // Créer un compte étudiant
  static Future<String?> inscrire({
    required String nom,
    required String email,
    required String motDePasse,
  }) async {
    nom = nom.trim();
    email = email.trim().toLowerCase();

    if (nom.isEmpty || !email.contains('@')) {
      return 'Veuillez saisir un nom et un courriel valide.';
    }

    if (motDePasse.length < 6) {
      return 'Le mot de passe doit contenir au moins 6 caractères.';
    }

    final compteExistant = await _prefs.getString(_emailCle);
    if (compteExistant != null) {
      return 'Un compte existe déjà sur cet appareil.';
    }

    final sel = _genererSel();

    await _prefs.setString(_nomCle, nom);
    await _prefs.setString(_emailCle, email);
    await _prefs.setString(_selCle, sel);
    await _prefs.setString(
      _motDePasseCle,
      _hachage(motDePasse, sel),
    );

    await _prefs.setBool(_connexionCle, true);
    return null;
  }

  // Se connecter
  static Future<String?> connecter({
    required String email,
    required String motDePasse,
  }) async {
    final emailEnregistre = await _prefs.getString(_emailCle);
    final sel = await _prefs.getString(_selCle);
    final motDePasseEnregistre =
        await _prefs.getString(_motDePasseCle);

    if (emailEnregistre == null ||
        sel == null ||
        motDePasseEnregistre == null) {
      return 'Veuillez créer un compte.';
    }

    if (email.trim().toLowerCase() != emailEnregistre ||
        _hachage(motDePasse, sel) != motDePasseEnregistre) {
      return 'Courriel ou mot de passe incorrect.';
    }

    await _prefs.setBool(_connexionCle, true);
    return null;
  }

  // Déconnexion
  static Future<void> deconnecter() async {
    await _prefs.setBool(_connexionCle, false);
  }

  // Vérifier la session
  static Future<bool> estConnecte() async {
    return await _prefs.getBool(_connexionCle) ?? false;
  }

  // Obtenir le nom de l'étudiant
  static Future<String> obtenirNom() async {
    return await _prefs.getString(_nomCle) ?? 'Étudiant';
  }
}
