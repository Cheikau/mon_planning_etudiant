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
  static const encre = Color(0xFF142943);
  static const bleu = Color(0xFF18567A);
  static const fond = Color(0xFFF3F6F8);
  static const vert = Color(0xFF216443);

  Future<void> ouvrirDevoir(Devoir devoir) async {
    await Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => DetailsDevoirPage(devoir: devoir),
      ),
    );

    // Au retour, recalculer la progression si le devoir a changé.
    if (mounted) setState(() {});
  }

  String formaterDate(DateTime date) {
    final jour = date.day.toString().padLeft(2, '0');
    final mois = date.month.toString().padLeft(2, '0');
    return '$jour/$mois/${date.year}';
  }

  Widget carteCours(String cle, List<Devoir> devoirs) {
    final nom = devoirs.first.cours.trim();
    final total = devoirs.length;
    final termines = devoirs.where((d) => d.termine).length;
    final restants = total - termines;
    final progression = termines / total;
    final pourcentage = (progression * 100).round();

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      color: Colors.white,
      elevation: 0,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: ExpansionTile(
        key: PageStorageKey<String>(cle),
        leading: const Icon(Icons.menu_book_outlined, color: bleu),
        title: Text(
          nom.isEmpty ? 'Cours sans nom' : nom,
          style: const TextStyle(
            color: encre,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        subtitle: Padding(
          padding: const EdgeInsets.symmetric(vertical: 8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Total : $total   •   Terminés : $termines   •   À faire : $restants'),
              const SizedBox(height: 10),
              LinearProgressIndicator(
                value: progression,
                minHeight: 6,
                color: restants == 0 ? vert : bleu,
                backgroundColor: const Color(0xFFE1E8EC),
              ),
              const SizedBox(height: 6),
              Text('Progression : $pourcentage %'),
            ],
          ),
        ),
        children: [
          const Divider(height: 1),
          for (final devoir in devoirs)
            ListTile(
              leading: Icon(
                devoir.termine ? Icons.check_circle_outline : Icons.schedule,
                color: devoir.termine ? vert : bleu,
              ),
              title: Text(devoir.titre),
              subtitle: Text(
                'À rendre le ${formaterDate(devoir.dateLimite)}'
                '  •  ${devoir.termine ? "Terminé" : "À faire"}',
              ),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => ouvrirDevoir(devoir),
            ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final groupes = <String, List<Devoir>>{};

    for (final devoir in DevoirService.devoirs) {
      // « Flutter » et « flutter » sont regroupés dans le même cours.
      final cle = devoir.cours.trim().toLowerCase();
      groupes.putIfAbsent(cle, () => <Devoir>[]).add(devoir);
    }

    final cles = groupes.keys.toList()..sort();
    final nombreCours = cles.length;
    final nombreDevoirs = DevoirService.devoirs.length;

    return Scaffold(
      backgroundColor: fond,
      appBar: AppBar(
        title: const Text('Gestion des cours'),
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
                Container(
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(colors: [encre, bleu]),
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
                        'Progression par cours',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Cours : $nombreCours   •   Devoirs : $nombreDevoirs',
                        style: const TextStyle(color: Colors.white, fontSize: 16),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                if (cles.isEmpty)
                  const Card(
                    color: Colors.white,
                    elevation: 0,
                    child: Padding(
                      padding: EdgeInsets.all(20),
                      child: Text(
                        'Aucun cours pour le moment. Ajoutez un devoir '
                        'depuis l’accueil pour voir son cours ici.',
                      ),
                    ),
                  )
                else
                  for (final cle in cles) carteCours(cle, groupes[cle]!),
              ],
            ),
          ),
        ),
      ),
    );
  }
}