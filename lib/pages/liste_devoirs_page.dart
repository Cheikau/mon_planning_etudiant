import 'package:flutter/material.dart';
import '../services/devoir_service.dart';

class ListeDevoirsPage extends StatelessWidget {
  const ListeDevoirsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final devoirs = DevoirService.devoirs;

    return Scaffold(
      backgroundColor: Colors.white,

      appBar: AppBar(
        title: const Text("Liste des devoirs"),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),

      body: Column(
        children: [
          Expanded(
            child: devoirs.isEmpty
                ? const Center(
                    child: Text(
                      "Aucun devoir enregistré",
                      style: TextStyle(fontSize: 18),
                    ),
                  )
                : ListView.builder(
                    itemCount: devoirs.length,
                    itemBuilder: (context, index) {
                      final devoir = devoirs[index];

                      return Card(
                        color: Colors.grey[200],
                        margin: const EdgeInsets.all(10),

                        child: ListTile(
                          leading: const Icon(
                            Icons.book,
                            color: Colors.blue,
                          ),

                          title: Text(devoir.titre),

                          subtitle: Text(
                            "${devoir.cours}\n"
                            "Date limite : "
                            "${devoir.dateLimite.day}/"
                            "${devoir.dateLimite.month}/"
                            "${devoir.dateLimite.year}",
                          ),
                        ),
                      );
                    },
                  ),
          ),

          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
              foregroundColor: Colors.white,
            ),

            onPressed: () {
              Navigator.pop(context);
            },

            child: const Text("Retour à l'accueil"),
          ),

          const SizedBox(height: 20),
        ],
      ),
    );
  }
}