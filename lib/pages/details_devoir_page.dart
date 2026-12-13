import 'package:flutter/material.dart';
import '../modeles/devoir.dart';
import '../services/devoir_service.dart';
import 'modifier_devoir_page.dart';

class DetailsDevoirPage extends StatefulWidget {
  final Devoir devoir;

  const DetailsDevoirPage({super.key, required this.devoir});

  @override
  State<DetailsDevoirPage> createState() => _DetailsDevoirPageState();
}

class _DetailsDevoirPageState extends State<DetailsDevoirPage> {

  // Changer le statut du devoir
  void changerStatut() {
    setState(() {
      widget.devoir.termine = !widget.devoir.termine;
    });
  }

  // Demander une confirmation avant la suppression
  Future<void> supprimerDevoir() async {
    bool? confirmer = await showDialog<bool>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text("Supprimer le devoir"),
          content: const Text(
            "Voulez-vous vraiment supprimer ce devoir ?",
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context, false);
              },
              child: const Text("Annuler"),
            ),
            TextButton(
              onPressed: () {
                Navigator.pop(context, true);
              },
              child: const Text(
                "Supprimer",
                style: TextStyle(color: Colors.red),
              ),
            ),
          ],
        );
      },
    );

    if (!mounted || confirmer != true) return;

    DevoirService.devoirs.remove(widget.devoir);
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final devoir = widget.devoir;

    return Scaffold(
      backgroundColor: Colors.white,

      appBar: AppBar(
        title: const Text("Détails du devoir"),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            Text(
              devoir.titre,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            Text(
              "Cours : ${devoir.cours}",
              style: const TextStyle(fontSize: 18),
            ),

            const SizedBox(height: 20),

            const Text(
              "Description :",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            Text(
              devoir.description.isEmpty
                  ? "Aucune description"
                  : devoir.description,
              style: const TextStyle(fontSize: 16),
            ),

            const SizedBox(height: 20),

            Text(
              "Date limite : ${devoir.dateLimite.day}/"
              "${devoir.dateLimite.month}/"
              "${devoir.dateLimite.year}",
              style: const TextStyle(fontSize: 18),
            ),

            const SizedBox(height: 20),

            Text(
              devoir.termine
                  ? "Statut : Terminé"
                  : "Statut : À faire",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: devoir.termine
                    ? Colors.green
                    : Colors.orange,
              ),
            ),

            const SizedBox(height: 30),
            Center(
  child: ElevatedButton(
    style: ElevatedButton.styleFrom(
      backgroundColor: Colors.blue,
      foregroundColor: Colors.white,
    ),
    onPressed: () async {
      await Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) =>
              ModifierDevoirPage(devoir: devoir),
        ),
      );

      if (mounted) {
        setState(() {});
      }
    },
    child: const Text("Modifier le devoir"),
  ),
),

const SizedBox(height: 15),

            Center(
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  foregroundColor: Colors.white,
                ),
                onPressed: changerStatut,
                child: Text(
                  devoir.termine
                      ? "Marquer comme non terminé"
                      : "Marquer comme terminé",
                ),
              ),
            ),

            const SizedBox(height: 15),

            Center(
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red,
                  foregroundColor: Colors.white,
                ),
                onPressed: supprimerDevoir,
                child: const Text("Supprimer le devoir"),
              ),
            ),

          ],
        ),
      ),
    );
  }
}