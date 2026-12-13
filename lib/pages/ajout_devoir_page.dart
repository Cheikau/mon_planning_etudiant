import 'package:flutter/material.dart';
import '../modeles/devoir.dart';
import '../services/devoir_service.dart';

class AjoutDevoirPage extends StatefulWidget {
  const AjoutDevoirPage({super.key});

  @override
  State<AjoutDevoirPage> createState() => _AjoutDevoirPageState();
}

class _AjoutDevoirPageState extends State<AjoutDevoirPage> {
  static const encre = Color(0xFF142943);
  static const bleu = Color(0xFF18567A);
  static const fond = Color(0xFFF3F6F8);

  final cleFormulaire = GlobalKey<FormState>();
  final controleurDate = TextEditingController();

  String cours = '';
  String titre = '';
  String description = '';
  DateTime? dateLimite;

  @override
  void dispose() {
    controleurDate.dispose();
    super.dispose();
  }

  Future<void> choisirDate() async {
    final choix = await showDatePicker(
      context: context,
      locale: const Locale('fr'),
      initialDate: dateLimite ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100, 12, 31),
      helpText: 'Choisir la date limite',
      cancelText: 'Annuler',
      confirmText: 'Valider',
    );

    if (!mounted || choix == null) return;

    dateLimite = choix;
    final jour = choix.day.toString().padLeft(2, '0');
    final mois = choix.month.toString().padLeft(2, '0');
    controleurDate.text = '$jour/$mois/${choix.year}';
  }

  String? obligatoire(String? valeur) {
    if (valeur == null || valeur.trim().isEmpty) {
      return 'Ce champ est obligatoire.';
    }
    return null;
  }

 
Future<void> enregistrer() async {
  final formulaire = cleFormulaire.currentState!;
  final date = dateLimite;

  if (!formulaire.validate() || date == null) return;

  formulaire.save();

  final devoir = Devoir(
    cours: cours,
    titre: titre,
    description: description,
    dateLimite: date,
  );

  DevoirService.devoirs.add(devoir);

  try {
    await DevoirService.sauvegarderDevoirs();
  } catch (e) {
    DevoirService.devoirs.remove(devoir);

    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Erreur lors de la sauvegarde'),
        backgroundColor: Colors.red,
      ),
    );
    return;
  }

  if (!mounted) return;

  final messager = ScaffoldMessenger.of(context);

  Navigator.of(context).pop();

  messager.clearSnackBars();
  messager.showSnackBar(
    SnackBar(
      backgroundColor: const Color(0xFF216443),
      content: Text('Devoir enregistré : $titre'),
    ),
  );
}


  InputDecoration decoration(String label, IconData icone, String exemple) {
    return InputDecoration(
      labelText: label,
      hintText: exemple,
      prefixIcon: Icon(icone, color: bleu),
      filled: true,
      fillColor: fond,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Color(0xFFD3DFE5)),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: bleu, width: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: fond,
      appBar: AppBar(
        title: const Text('Ajouter un devoir'),
        backgroundColor: Colors.white,
        foregroundColor: encre,
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 680),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(24),
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(colors: [encre, bleu]),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: const Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'ESPACE ÉTUDIANT',
                            style: TextStyle(
                              color: Color(0xFFA8E5E2),
                              letterSpacing: 1.5,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(height: 10),
                          Text(
                            'Nouveau devoir',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 28,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(height: 6),
                          Text(
                            'Ajoutez une échéance à votre planning.',
                            style: TextStyle(color: Colors.white, fontSize: 16),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),
                    Card(
                      margin: EdgeInsets.zero,
                      color: Colors.white,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(20),
                        child: Form(
                          key: cleFormulaire,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              const Text(
                                'Informations du devoir',
                                style: TextStyle(
                                  color: encre,
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 20),
                              TextFormField(
                                decoration: decoration(
                                  'Cours',
                                  Icons.menu_book_outlined,
                                  'Ex. : Base de données',
                                ),
                                textInputAction: TextInputAction.next,
                                validator: obligatoire,
                                onSaved: (v) => cours = v!.trim(),
                              ),
                              const SizedBox(height: 16),
                              TextFormField(
                                decoration: decoration(
                                  'Titre du devoir',
                                  Icons.assignment_outlined,
                                  'Ex. : Requêtes NoSQL',
                                ),
                                textInputAction: TextInputAction.next,
                                validator: obligatoire,
                                onSaved: (v) => titre = v!.trim(),
                              ),
                              const SizedBox(height: 16),
                              TextFormField(
                                decoration: decoration(
                                  'Description (facultative)',
                                  Icons.notes_outlined,
                                  'Quelles sont les consignes ?',
                                ),
                                minLines: 2,
                                maxLines: 4,
                                onSaved: (v) => description = v?.trim() ?? '',
                              ),
                              const SizedBox(height: 16),
                              TextFormField(
                                controller: controleurDate,
                                readOnly: true,
                                onTap: choisirDate,
                                decoration: decoration(
                                  'Date limite',
                                  Icons.event_outlined,
                                  'JJ/MM/AAAA',
                                ),
                                validator: (v) => v == null || v.isEmpty
                                    ? 'Choisissez une date limite.'
                                    : null,
                              ),
                              const SizedBox(height: 24),
                              FilledButton.icon(
                                onPressed: enregistrer,
                                icon: const Icon(Icons.check),
                                label: const Text('Enregistrer le devoir'),
                                style: FilledButton.styleFrom(
                                  backgroundColor: bleu,
                                  foregroundColor: Colors.white,
                                  minimumSize: const Size(0, 48),
                                ),
                              ),
                              const SizedBox(height: 4),
                              TextButton(
                                onPressed: () => Navigator.of(context).pop(),
                                child: const Text('Annuler'),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}