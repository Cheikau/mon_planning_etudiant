import 'package:flutter/material.dart';
import '../modeles/devoir.dart';
import '../services/devoir_service.dart';
import 'details_devoir_page.dart';

class GestionCoursPage extends StatefulWidget {
  const GestionCoursPage({super.key});

  @override
  State<GestionCoursPage> createState() => _GestionCoursPageState();
}

class _GestionCoursPageState extends State<GestionCoursPage> {
  @override
  Widget build(BuildContext context) {

    // Regrouper les devoirs par cours
    Map<String, List<Devoir>> cours = {};

    for (var devoir in DevoirService.devoirs) {
      String nomCours = devoir.cours.trim().toLowerCase();

      if (!cours.containsKey(nomCours)) {
        cours[nomCours] = [];
      }

      cours[nomCours]!.add(devoir);
    }

    final listeCours = cours.keys.toList();

    return Scaffold(
      backgroundColor: Colors.white,

      appBar: AppBar(
        title: const Text("Gestion des cours"),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),

      body: Column(
        children: [

          const SizedBox(height: 20),

          const Icon(
            Icons.school,
            color: Colors.blue,
            size: 60,
          ),

          const SizedBox(height: 10),

          Text(
            "Nombre de cours : ${listeCours.length}",
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 20),

          Expanded(
            child: listeCours.isEmpty
                ? const Center(
                    child: Text(
                      "Aucun cours enregistré",
                      style: TextStyle(fontSize: 18),
                    ),
                  )
                : ListView.builder(
                    itemCount: listeCours.length,

                    itemBuilder: (context, index) {
                      String nomCours = listeCours[index];
                      final devoirs = cours[nomCours]!;

                      int total = devoirs.length;

                      int termines = devoirs
                          .where((devoir) => devoir.termine)
                          .length;

                      int restants = total - termines;

                      double progression = termines / total;

                      return Card(
                        color: Colors.grey[100],
                        margin: const EdgeInsets.all(10),

                        child: ExpansionTile(
                          key: ValueKey(nomCours),

                          leading: const Icon(
                            Icons.menu_book,
                            color: Colors.blue,
                          ),

                          title: Text(
                            devoirs.first.cours,
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 18,
                            ),
                          ),

                          subtitle: Column(
                            crossAxisAlignment:
                                CrossAxisAlignment.start,

                            children: [
                              const SizedBox(height: 10),

                              Text("Total des devoirs : $total"),

                              Text(
                                "Terminés : $termines",
                                style: const TextStyle(
                                  color: Colors.green,
                                ),
                              ),

                              Text(
                                "Restants : $restants",
                                style: const TextStyle(
                                  color: Colors.orange,
                                ),
                              ),

                              const SizedBox(height: 10),

                              LinearProgressIndicator(
                                value: progression,
                                backgroundColor: Colors.grey[300],
                                color: Colors.green,
                                minHeight: 8,
                              ),

                              const SizedBox(height: 5),

                              Text(
                                "Progression : "
                                "${(progression * 100).round()} %",
                              ),

                              const SizedBox(height: 10),
                            ],
                          ),

                          // Afficher les devoirs du cours
                          children: devoirs.map((devoir) {
                            return ListTile(
                              leading: Icon(
                                devoir.termine
                                    ? Icons.check_circle
                                    : Icons.book,
                                color: devoir.termine
                                    ? Colors.green
                                    : Colors.blue,
                              ),

                              title: Text(devoir.titre),

                              trailing: const Icon(
                                Icons.arrow_forward_ios,
                                size: 18,
                              ),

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
                            );
                          }).toList(),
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