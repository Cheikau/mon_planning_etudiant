import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'pages/accueil_page.dart';

void main() {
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

      localizationsDelegates:
          GlobalMaterialLocalizations.delegates,

      home: AccueilPage(),
    );
  }
}