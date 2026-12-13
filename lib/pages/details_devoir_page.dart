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
  static const encre = Color(0xFF142943);
  static const bleu = Color(0xFF18567A);
  static const fond = Color(0xFFF3F6F8);

  String formaterDate(DateTime date) {
    final jour = date.day.toString().padLeft(2, '0');
    final mois = date.month.toString().padLeft(2, '0');
    return '$jour/$mois/${date.year}';
  }

  Future<void> modifierDevoir() async {
    await Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => ModifierDevoirPage(devoir: widget.devoir),
      ),
    );

    if (mounted) setState(() {});
  }

  void changerStatut() {
    setState(() {
      widget.devoir.termine = !widget.devoir.termine;
    });
  }

  Future<void> supprimerDevoir() async {
    final confirmer = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Supprimer le devoir ?'),
        content: Text('« ${widget.devoir.titre} » sera retiré du planning.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: const Text('Annuler'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            style: TextButton.styleFrom(foregroundColor: Colors.red.shade800),
            child: const Text('Supprimer'),
          ),
        ],
      ),
    );

    if (!mounted || confirmer != true) return;

    DevoirService.devoirs.remove(widget.devoir);
    Navigator.of(context).pop();
  }

  Widget information(IconData icone, String libelle, String valeur) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 4),
      leading: Icon(icone, color: bleu),
      title: Text(
        libelle,
        style: const TextStyle(color: encre, fontWeight: FontWeight.bold),
      ),
      subtitle: Text(valeur, style: const TextStyle(fontSize: 16)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final devoir = widget.devoir;
    final termine = devoir.termine;

    return Scaffold(
      backgroundColor: fond,
      appBar: AppBar(
        title: const Text('Détails du devoir'),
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
                      Text(
                        devoir.titre,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Chip(
                        avatar: Icon(
                          termine ? Icons.check_circle_outline : Icons.schedule,
                          size: 18,
                          color: termine
                              ? const Color(0xFF216443)
                              : const Color(0xFF825100),
                        ),
                        label: Text(termine ? 'Terminé' : 'À faire'),
                        labelStyle: const TextStyle(color: encre),
                        backgroundColor: termine
                            ? const Color(0xFFE1F3E9)
                            : const Color(0xFFFFF0CF),
                        side: BorderSide.none,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                Card(
                  margin: EdgeInsets.zero,
                  color: Colors.white,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Column(
                    children: [
                      information(
                        Icons.menu_book_outlined,
                        'Cours',
                        devoir.cours,
                      ),
                      const Divider(height: 1, indent: 20, endIndent: 20),
                      information(
                        Icons.event_outlined,
                        'Date limite',
                        formaterDate(devoir.dateLimite),
                      ),
                      const Divider(height: 1, indent: 20, endIndent: 20),
                      information(
                        Icons.notes_outlined,
                        'Description',
                        devoir.description.trim().isEmpty
                            ? 'Aucune description.'
                            : devoir.description,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
                FilledButton.icon(
                  onPressed: changerStatut,
                  icon: Icon(termine ? Icons.undo : Icons.check),
                  label: Text(
                    termine ? 'Remettre à faire' : 'Marquer comme terminé',
                  ),
                  style: FilledButton.styleFrom(
                    backgroundColor: bleu,
                    foregroundColor: Colors.white,
                    minimumSize: const Size(0, 48),
                  ),
                ),
                const SizedBox(height: 10),
                OutlinedButton.icon(
                  onPressed: modifierDevoir,
                  icon: const Icon(Icons.edit_outlined),
                  label: const Text('Modifier le devoir'),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: bleu,
                    minimumSize: const Size(0, 48),
                  ),
                ),
                const SizedBox(height: 8),
                TextButton.icon(
                  onPressed: supprimerDevoir,
                  icon: const Icon(Icons.delete_outline),
                  label: const Text('Supprimer le devoir'),
                  style: TextButton.styleFrom(
                    foregroundColor: Colors.red.shade800,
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