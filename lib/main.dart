
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'pages/connexion_page.dart';
import 'services/devoir_service.dart';

// Démarrer l'application
Future<void> main() async {
  // Initialiser Flutter avant la lecture des données
  WidgetsFlutterBinding.ensureInitialized();

  // Charger les devoirs enregistrés
  await DevoirService.chargerDevoirs();

  // Lancer l'application
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,

      title: 'Mon Planning Étudiant',

      locale: Locale('fr', 'CA'),

      supportedLocales: [
        Locale('fr', 'CA'),
      ],

      localizationsDelegates: [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],

     home: ConnexionPage(),
    );
  }
}
