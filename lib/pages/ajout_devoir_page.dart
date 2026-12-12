import 'package:flutter/material.dart';
import '../modeles/devoir.dart';
import '../services/devoir_service.dart';

class AjoutDevoirPage extends StatefulWidget {
  const AjoutDevoirPage({super.key});

  @override
  State<AjoutDevoirPage> createState() => _AjoutDevoirPageState();
}

class _AjoutDevoirPageState extends State<AjoutDevoirPage> {

  String cours = "";
  String titre = "";
  String description = "";
  DateTime? dateLimite;

  void enregistrer() {
    if (cours.trim().isEmpty ||
        titre.trim().isEmpty ||
        dateLimite == null) {

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Veuillez remplir les champs obligatoires"),
        ),
      );
      return;
    }

    Devoir devoir = Devoir(
      cours: cours.trim(),
      titre: titre.trim(),
      description: description.trim(),
      dateLimite: dateLimite!,
    );

    DevoirService.devoirs.add(devoir);

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("Devoir enregistré avec succès"),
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
        title: const Text("Ajouter un devoir"),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),

        child: Column(
          children: [

            TextField(
              onChanged: (valeur) {
                cours = valeur;
              },
              decoration: const InputDecoration(
                labelText: "Cours",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),

            TextField(
              onChanged: (valeur) {
                titre = valeur;
              },
              decoration: const InputDecoration(
                labelText: "Titre du devoir",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),

            TextField(
              maxLines: 3,
              onChanged: (valeur) {
                description = valeur;
              },
              decoration: const InputDecoration(
                labelText: "Description",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),

            ListTile(
              leading: const Icon(
                Icons.calendar_month,
                color: Colors.blue,
              ),

              title: Text(
                dateLimite == null
                    ? "Choisir la date limite"
                    : "${dateLimite!.day}/"
                      "${dateLimite!.month}/"
                      "${dateLimite!.year}",
              ),

              onTap: () async {
                DateTime? date = await showDatePicker(
                  context: context,
                  initialDate: dateLimite ?? DateTime.now(),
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
              onPressed: enregistrer,
              child: const Text("Enregistrer"),
            ),

            const SizedBox(height: 10),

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