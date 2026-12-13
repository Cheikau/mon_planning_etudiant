
import 'package:flutter/material.dart';

import '../modeles/devoir.dart';

class ModifierDevoirPage extends StatefulWidget {
  final Devoir devoir;

  const ModifierDevoirPage({
    super.key,
    required this.devoir,
  });

  @override
  State<ModifierDevoirPage> createState() =>
      _ModifierDevoirPageState();
}

class _ModifierDevoirPageState extends State<ModifierDevoirPage> {
  final _formKey = GlobalKey<FormState>();

  late TextEditingController _coursController;
  late TextEditingController _titreController;
  late TextEditingController _descriptionController;

  late DateTime dateLimite;

  @override
  void initState() {
    super.initState();

    // Remplir les champs avec les anciennes informations
    _coursController = TextEditingController(
      text: widget.devoir.cours,
    );

    _titreController = TextEditingController(
      text: widget.devoir.titre,
    );

    _descriptionController = TextEditingController(
      text: widget.devoir.description,
    );

    dateLimite = widget.devoir.dateLimite;
  }

  @override
  void dispose() {
    _coursController.dispose();
    _titreController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  // Modifier la date limite
  Future<void> choisirDate() async {
    final DateTime? nouvelleDate = await showDatePicker(
      context: context,
      initialDate: dateLimite,
      firstDate: DateTime(2020),
      lastDate: DateTime(2100),
    );

    if (!mounted) return;

    if (nouvelleDate != null) {
      setState(() {
        dateLimite = nouvelleDate;
      });
    }
  }

  // Enregistrer les modifications du même devoir
  void modifierDevoir() {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    // On met à jour l'objet existant
    widget.devoir.cours = _coursController.text.trim();
    widget.devoir.titre = _titreController.text.trim();
    widget.devoir.description =
        _descriptionController.text.trim();
    widget.devoir.dateLimite = dateLimite;

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Devoir modifié avec succès !'),
        backgroundColor: Colors.green,
      ),
    );

    // Retour à la page précédente avec confirmation
    Navigator.pop(context, true);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,

      appBar: AppBar(
        title: const Text('Modifier le devoir'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),

        child: Form(
          key: _formKey,

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Icon(
                Icons.edit_note,
                size: 65,
                color: Colors.blue,
              ),

              const SizedBox(height: 10),

              const Text(
                'Modifier les informations',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 8),

              const Text(
                'Modifiez les champs puis enregistrez.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.grey,
                ),
              ),

              const SizedBox(height: 30),

              // Champ du cours
              TextFormField(
                controller: _coursController,
                decoration: const InputDecoration(
                  labelText: 'Cours',
                  prefixIcon: Icon(Icons.school),
                  border: OutlineInputBorder(),
                  filled: true,
                  fillColor: Colors.white,
                ),
                validator: (valeur) {
                  if (valeur == null || valeur.trim().isEmpty) {
                    return 'Veuillez entrer le cours';
                  }
                  return null;
                },
              ),

              const SizedBox(height: 20),

              // Champ du titre
              TextFormField(
                controller: _titreController,
                decoration: const InputDecoration(
                  labelText: 'Titre du devoir',
                  prefixIcon: Icon(Icons.assignment),
                  border: OutlineInputBorder(),
                  filled: true,
                  fillColor: Colors.white,
                ),
                validator: (valeur) {
                  if (valeur == null || valeur.trim().isEmpty) {
                    return 'Veuillez entrer le titre';
                  }
                  return null;
                },
              ),

              const SizedBox(height: 20),

              // Champ description
              TextFormField(
                controller: _descriptionController,
                maxLines: 3,
                decoration: const InputDecoration(
                  labelText: 'Description',
                  prefixIcon: Icon(Icons.description),
                  border: OutlineInputBorder(),
                  filled: true,
                  fillColor: Colors.white,
                ),
              ),

              const SizedBox(height: 20),

              // Date limite
              Card(
                color: Colors.white,
                child: ListTile(
                  leading: const Icon(
                    Icons.calendar_month,
                    color: Colors.blue,
                  ),

                  title: const Text('Date limite'),

                  subtitle: Text(
                    '${dateLimite.day.toString().padLeft(2, '0')}/'
                    '${dateLimite.month.toString().padLeft(2, '0')}/'
                    '${dateLimite.year}',
                  ),

                  trailing: const Icon(
                    Icons.edit_calendar,
                    color: Colors.blue,
                  ),

                  onTap: choisirDate,
                ),
              ),

              const SizedBox(height: 30),

              // Enregistrer
              SizedBox(
                height: 50,
                child: ElevatedButton.icon(
                  onPressed: modifierDevoir,
                  icon: const Icon(Icons.save),
                  label: const Text(
                    'Enregistrer les modifications',
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    foregroundColor: Colors.white,
                    textStyle: const TextStyle(
                      fontSize: 16,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 15),

              // Annuler
              SizedBox(
                height: 50,
                child: OutlinedButton.icon(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  icon: const Icon(Icons.close),
                  label: const Text('Annuler'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
