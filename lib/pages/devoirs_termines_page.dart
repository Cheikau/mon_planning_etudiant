import 'package:flutter/material.dart';
import '../services/devoir_service.dart';
import 'details_devoir_page.dart';

class DevoirsTerminesPage extends StatefulWidget {
  const DevoirsTerminesPage({super.key});

  @override
  State<DevoirsTerminesPage> createState() =>
      _DevoirsTerminesPageState();
}

class _DevoirsTerminesPageState extends State<DevoirsTerminesPage> {
  @override
  Widget build(BuildContext context) {

    // Récupérer uniquement les devoirs terminés
    final devoirsTermines = DevoirService.devoirs
        .where((devoir) => devoir.termine)
        .toList();

    return Scaffold(
      backgroundColor: Colors.white,

      appBar: AppBar(
        title: const Text("Devoirs terminés"),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),

      body: Column(
        children: [

          const SizedBox(height: 20),

          const Icon(
            Icons.check_circle,
            color: Colors.green,
            size: 60,
          ),

          const SizedBox(height: 10),

          Text(
            "Nombre de devoirs terminés : ${devoirsTermines.length}",
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 20),

          Expanded(
            child: devoirsTermines.isEmpty
                ? const Center(
                    child: Text(
                      "Aucun devoir terminé",
                      style: TextStyle(fontSize: 18),
                    ),
                  )
                : ListView.builder(
                    itemCount: devoirsTermines.length,

                    itemBuilder: (context, index) {
                      final devoir = devoirsTermines[index];

                      return Card(
                        color: Colors.green[50],
                        margin: const EdgeInsets.all(10),

                        child: ListTile(
                          leading: const Icon(
                            Icons.check_circle,
                            color: Colors.green,
                          ),

                          title: Text(devoir.titre),

                          subtitle: Text(
                            "${devoir.cours}\n"
                            "Date limite : "
                            "${devoir.dateLimite.day}/"
                            "${devoir.dateLimite.month}/"
                            "${devoir.dateLimite.year}",
                          ),

                          trailing: const Icon(
                            Icons.arrow_forward_ios,
                            size: 18,
                          ),

                          // Consulter les détails du devoir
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