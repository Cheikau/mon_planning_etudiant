import 'package:flutter/material.dart';
import '../services/devoir_service.dart';
import 'details_devoir_page.dart';

class ListeDevoirsPage extends StatefulWidget {
  const ListeDevoirsPage({super.key});

  @override
  State<ListeDevoirsPage> createState() => _ListeDevoirsPageState();
}

class _ListeDevoirsPageState extends State<ListeDevoirsPage> {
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
                          leading: Icon(
                            devoir.termine
                                ? Icons.check_circle
                                : Icons.book,
                            color: devoir.termine
                                ? Colors.green
                                : Colors.blue,
                          ),

                          title: Text(devoir.titre),

                          subtitle: Text(
                            "${devoir.cours}\n"
                            "Date limite : "
                            "${devoir.dateLimite.day}/"
                            "${devoir.dateLimite.month}/"
                            "${devoir.dateLimite.year}\n"
                            "Statut : ${devoir.termine ? 'Terminé' : 'À faire'}",
                          ),

                          trailing: const Icon(
                            Icons.arrow_forward_ios,
                            size: 18,
                          ),

                          // Ouvrir les détails du devoir
                          onTap: () async {
                            await Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) =>
                                    DetailsDevoirPage(
                                  devoir: devoir,
                                ),
                              ),
                            );

                            // Actualiser la liste au retour
                            if (mounted) {
                              setState(() {});
                            }
                          },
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