import 'package:flutter/material.dart';

import '../modeles/devoir.dart';

class ModifierDevoirPage extends StatefulWidget {
  final Devoir devoir;

  const ModifierDevoirPage({super.key, required this.devoir});

  @override
  State<ModifierDevoirPage> createState() => _ModifierDevoirPageState();
}

class _ModifierDevoirPageState extends State<ModifierDevoirPage> {
  late String cours;
  late String titre;
  late String description;
  late DateTime dateLimite;

  // Récupérer les anciennes informations du devoir
  @override
  void initState() {
    super.initState();

    cours = widget.devoir.cours;
    titre = widget.devoir.titre;
    description = widget.devoir.description;
    dateLimite = widget.devoir.dateLimite;
  }

  // Enregistrer les modifications
  void modifierDevoir() {
    if (cours.trim().isEmpty || titre.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Veuillez remplir les champs obligatoires"),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    widget.devoir.cours = cours.trim();
    widget.devoir.titre = titre.trim();
    widget.devoir.description = description.trim();
    widget.devoir.dateLimite = dateLimite;

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("Devoir modifié avec succès"),
        backgroundColor: Colors.green,
      ),
    );

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      appBar: AppBar(
        title: const Text("Modifier un devoir"),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),

        child: Column(
          children: [
            TextFormField(
              initialValue: cours,
              decoration: const InputDecoration(
                labelText: "Cours",
                border: OutlineInputBorder(),
              ),
              onChanged: (valeur) {
                cours = valeur;
              },
            ),

            const SizedBox(height: 20),

            TextFormField(
              initialValue: titre,
              decoration: const InputDecoration(
                labelText: "Titre du devoir",
                border: OutlineInputBorder(),
              ),
              onChanged: (valeur) {
                titre = valeur;
              },
            ),

            const SizedBox(height: 20),

            TextFormField(
              initialValue: description,
              maxLines: 3,
              decoration: const InputDecoration(
                labelText: "Description",
                border: OutlineInputBorder(),
              ),
              onChanged: (valeur) {
                description = valeur;
              },
            ),

            const SizedBox(height: 20),

            ListTile(
              leading: const Icon(Icons.calendar_month, color: Colors.blue),

              title: Text(
                "Date limite : ${dateLimite.day}/"
                "${dateLimite.month}/"
                "${dateLimite.year}",
              ),

              onTap: () async {
                DateTime? date = await showDatePicker(
                  context: context,
                  initialDate: dateLimite,
                  firstDate: DateTime(2020),
                  lastDate: DateTime(2100),
                );

                if (date != null && mounted) {
                  setState(() {
                    dateLimite = date;
                  });
                }
              },
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
                foregroundColor: Colors.white,
              ),
              onPressed: modifierDevoir,
              child: const Text("Enregistrer les modifications"),
            ),

            const SizedBox(height: 15),

            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                foregroundColor: Colors.white,
              ),
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text("Annuler"),
            ),
          ],
        ),
      ),
    );
  }
}
