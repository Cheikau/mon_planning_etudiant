
import 'package:flutter/material.dart';

import '../modeles/devoir.dart';
import '../services/devoir_service.dart';
import 'ajout_devoir_page.dart';
import 'details_devoir_page.dart';

class ListeDevoirsPage extends StatefulWidget {
  const ListeDevoirsPage({super.key});

  @override
  State<ListeDevoirsPage> createState() =>
      _ListeDevoirsPageState();
}

class _ListeDevoirsPageState extends State<ListeDevoirsPage> {
  static const encre = Color(0xFF142943);
  static const bleu = Color(0xFF18567A);
  static const fond = Color(0xFFF3F6F8);
  static const vert = Color(0xFF216443);

  // Ouvrir une page et actualiser la liste au retour
  Future<void> ouvrir(Widget page) async {
    await Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => page),
    );

    if (mounted) {
      setState(() {});
    }
  }

  // Afficher la date
  String formaterDate(DateTime date) {
    final jour = date.day.toString().padLeft(2, '0');
    final mois = date.month.toString().padLeft(2, '0');

    return '$jour/$mois/${date.year}';
  }

  // Demander une confirmation avant la suppression
  Future<void> supprimerDevoir(Devoir devoir) async {
    final bool? confirmer = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Supprimer le devoir ?'),

          content: Text(
            'Voulez-vous vraiment supprimer '
            '« ${devoir.titre} » ?\n\n'
            'Cette action ne peut pas être annulée.',
          ),

          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext, false);
              },
              child: const Text('Annuler'),
            ),

            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                foregroundColor: Colors.white,
              ),
              onPressed: () {
                Navigator.pop(dialogContext, true);
              },
              child: const Text('Supprimer'),
            ),
          ],
        );
      },
    );

    // Ne rien faire si l'utilisateur annule
    if (confirmer != true || !mounted) {
      return;
    }

    // Supprimer le devoir existant dans le service
    final bool supprime = DevoirService.devoirs.remove(devoir);

    if (!supprime) {
      return;
    }

    // Actualiser l'affichage
    setState(() {});

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Devoir supprimé avec succès'),
        backgroundColor: Colors.green,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // Trier les devoirs sans modifier la liste originale
    final devoirs = DevoirService.devoirs.toList()
      ..sort((a, b) {
        if (a.termine != b.termine) {
          return a.termine ? 1 : -1;
        }

        return a.dateLimite.compareTo(b.dateLimite);
      });

    final termines = devoirs.where((d) => d.termine).length;
    final aFaire = devoirs.length - termines;

    return Scaffold(
      backgroundColor: fond,

      appBar: AppBar(
        title: const Text('Mes devoirs'),
        backgroundColor: Colors.white,
        foregroundColor: encre,
      ),

      body: SafeArea(
        child: Align(
          alignment: Alignment.topCenter,

          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 760),

            child: ListView(
              padding: const EdgeInsets.all(16),

              children: [
                // En-tête du planning
                Container(
                  padding: const EdgeInsets.all(24),

                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [encre, bleu],
                    ),
                    borderRadius: BorderRadius.circular(20),
                  ),

                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,

                    children: [
                      const Text(
                        'MON PLANNING',
                        style: TextStyle(
                          color: Color(0xFFA8E5E2),
                          letterSpacing: 1.5,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 10),

                      const Text(
                        'Mes devoirs',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 8),

                      Text(
                        'À faire : $aFaire   •   Terminés : $termines',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 16),

                // Bouton Ajouter
                Align(
                  alignment: Alignment.centerLeft,

                  child: FilledButton.icon(
                    onPressed: () {
                      ouvrir(const AjoutDevoirPage());
                    },

                    icon: const Icon(Icons.add),
                    label: const Text('Ajouter un devoir'),

                    style: FilledButton.styleFrom(
                      backgroundColor: bleu,
                      foregroundColor: Colors.white,
                    ),
                  ),
                ),

                const SizedBox(height: 16),

                // Liste vide
                if (devoirs.isEmpty)
                  const Card(
                    color: Colors.white,
                    elevation: 0,

                    child: Padding(
                      padding: EdgeInsets.all(24),

                      child: Text(
                        'Aucun devoir enregistré. '
                        'Cliquez sur « Ajouter un devoir » '
                        'pour commencer.',
                      ),
                    ),
                  )
                else
                  // Afficher chaque devoir
                  for (final devoir in devoirs)
                    Card(
                      color: Colors.white,
                      elevation: 0,
                      margin: const EdgeInsets.only(bottom: 10),

                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),

                      child: ListTile(
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 8,
                        ),

                       
leading: IconButton(
  tooltip: devoir.termine
      ? 'Remettre à faire'
      : 'Marquer comme terminé',
  icon: Icon(
    devoir.termine
        ? Icons.check_circle
        : Icons.radio_button_unchecked,
    color: devoir.termine ? vert : bleu,
  ),
  onPressed: () {
    setState(() {
      devoir.termine = !devoir.termine;
    });
  },
),


                        title: Text(
                          devoir.titre,

                          style: const TextStyle(
                            color: encre,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        subtitle: Text(
                          '${devoir.cours}\n'
                          'À rendre le '
                          '${formaterDate(devoir.dateLimite)}'
                          '  •  '
                          '${devoir.termine ? "Terminé" : "À faire"}',
                        ),

                        isThreeLine: true,

                        // Bouton rouge Supprimer
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,

                          children: [
                            IconButton(
                              tooltip: 'Supprimer ce devoir',
                              icon: const Icon(
                                Icons.delete_outline,
                                color: Colors.red,
                              ),

                              onPressed: () {
                                supprimerDevoir(devoir);
                              },
                            ),

                            const Icon(
                              Icons.chevron_right,
                              color: bleu,
                            ),
                          ],
                        ),

                        // Ouvrir les détails
                        onTap: () {
                          ouvrir(
                            DetailsDevoirPage(devoir: devoir),
                          );
                        },
                      ),
                    ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
