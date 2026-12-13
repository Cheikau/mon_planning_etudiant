
import 'package:flutter/material.dart';
import '../services/auth_service.dart';
import 'accueil_page.dart';
import 'inscription_page.dart';

class ConnexionPage extends StatefulWidget {
  const ConnexionPage({super.key});

  @override
  State<ConnexionPage> createState() => _ConnexionPageState();
}

class _ConnexionPageState extends State<ConnexionPage> {
  final _formKey = GlobalKey<FormState>();
  final _email = TextEditingController();
  final _motDePasse = TextEditingController();

  bool _chargement = false;

  @override
  void dispose() {
    _email.dispose();
    _motDePasse.dispose();
    super.dispose();
  }

  Future<void> _connecter() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _chargement = true);

    try {
      final erreur = await AuthService.connecter(
        email: _email.text,
        motDePasse: _motDePasse.text,
      );

      if (!mounted) return;

      if (erreur != null) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(erreur)),
        );
        return;
      }

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => AccueilPage(),
        ),
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Erreur de connexion.'),
        ),
      );
    } finally {
      if (mounted) {
        setState(() => _chargement = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF10244A),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 450),
            child: Card(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Form(
                  key: _formKey,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(
                        Icons.school,
                        size: 70,
                        color: Color(0xFF10244A),
                      ),
                      const SizedBox(height: 16),
                      const Text(
                        'Mon Planning Étudiant',
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        'Connexion à votre compte',
                      ),
                      const SizedBox(height: 30),

                      TextFormField(
                        controller: _email,
                        keyboardType: TextInputType.emailAddress,
                        decoration: const InputDecoration(
                          labelText: 'Adresse courriel',
                          prefixIcon: Icon(Icons.email),
                        ),
                        validator: (valeur) =>
                            valeur == null ||
                                    valeur.trim().isEmpty
                                ? 'Entrez votre courriel'
                                : null,
                      ),
                      const SizedBox(height: 16),

                      TextFormField(
                        controller: _motDePasse,
                        obscureText: true,
                        decoration: const InputDecoration(
                          labelText: 'Mot de passe',
                          prefixIcon: Icon(Icons.lock),
                        ),
                        validator: (valeur) =>
                            valeur == null || valeur.isEmpty
                                ? 'Entrez votre mot de passe'
                                : null,
                      ),
                      const SizedBox(height: 24),

                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: _chargement
                              ? null
                              : _connecter,
                          child: Text(
                            _chargement
                                ? 'Connexion...'
                                : 'Se connecter',
                          ),
                        ),
                      ),

                      const SizedBox(height: 16),

                      TextButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) =>
                                  const InscriptionPage(),
                            ),
                          );
                        },
                        child: const Text(
                          'Créer un compte étudiant',
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
