import 'package:flutter/material.dart';
import '../services/devoir_service.dart';
import 'ajout_devoir_page.dart';
import 'liste_devoirs_page.dart';
import 'devoirs_termines_page.dart';
import 'gestion_cours_page.dart';
import '../services/auth_service.dart';
import 'connexion_page.dart';

const _encre = Color(0xff142943);
const _bleu = Color(0xff18567a);
const _fond = Color(0xfff3f6f8);

class AccueilPage extends StatefulWidget {
  const AccueilPage({super.key});
  @override
  State<AccueilPage> createState() => _AccueilPageState();
}

class _AccueilPageState extends State<AccueilPage> {
  bool admin = false;
  int onglet = 0;

  Future<void> ouvrir(Widget page) async {
    await Navigator.of(context).push(MaterialPageRoute(builder: (_) => page));
    if (mounted) setState(() {});
  }

  Widget lien(IconData icone, String titre, String detail, VoidCallback action) {
    return Card(
      color: Colors.white,
      elevation: 0,
      margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 6),
        leading: Icon(icone, color: _bleu),
        title: Text(titre),
        subtitle: Text(detail),
        trailing: const Icon(Icons.chevron_right),
        onTap: action,
      ),
    );
  }

  Widget section(String titre) => Padding(
    padding: const EdgeInsets.only(top: 24, bottom: 12),
    child: Text(titre, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: _encre)),
  );

  Widget bandeau(String etiquette, String titre, String detail) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        gradient: const LinearGradient(colors: [_encre, _bleu]),
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(etiquette, style: const TextStyle(color: Color(0xffa8e5e2), letterSpacing: 1.5, fontWeight: FontWeight.bold)),
        const SizedBox(height: 12),
        Text(titre, style: const TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        Text(detail, style: const TextStyle(color: Colors.white, fontSize: 16)),
      ]),
    );
  }

  @override
  Widget build(BuildContext context) {
    final devoirs = DevoirService.devoirs;
    final finis = devoirs.where((d) => d.termine).length;
    final ouverts = devoirs.where((d) => !d.termine).toList()
      ..sort((a, b) => a.dateLimite.compareTo(b.dateLimite));
    final cours = devoirs.map((d) => d.cours.trim().toLowerCase()).where((c) => c.isNotEmpty).toSet().length;
    final espace = admin ? 'Administrateur' : 'Étudiant';
    final labels = ['Accueil', admin ? 'Suivi' : 'Devoirs', 'Profil'];
    final icones = [Icons.home_outlined, admin ? Icons.bar_chart : Icons.assignment_outlined, Icons.person_outline];
    final liste = lien(Icons.assignment_outlined, admin ? 'Consulter les devoirs' : 'Mes devoirs',
        'Ouvrir la liste et les fiches détaillées.', () => ouvrir(const ListeDevoirsPage()));
    final termines = lien(Icons.task_alt, 'Devoirs terminés', '$finis terminés sur ${devoirs.length}.',
        () => ouvrir(const DevoirsTerminesPage()));
    final parCours = lien(Icons.menu_book_outlined, 'Progression par cours', 'Voir les devoirs restants pour chaque cours.',
        () => ouvrir(const GestionCoursPage()));
    final ajouter = lien(Icons.add_circle_outline, 'Ajouter un devoir', 'Saisir un titre, un cours et une date limite.',
        () => ouvrir(const AjoutDevoirPage()));
    final widgets = <Widget>[];

    if (onglet == 2) {
      widgets.addAll([
        bandeau('PROFIL', 'Espace $espace', 'Démonstration locale • Les deux vues utilisent les mêmes devoirs.'),
        section('Choisir un espace'),
        for (final choix in [false, true])
          lien(admin == choix ? Icons.check_circle : Icons.circle_outlined,
              choix ? 'Administrateur' : 'Étudiant',
              choix ? 'Consulter les totaux et la progression par cours.' : 'Organiser mes devoirs et mes échéances.',
              () => setState(() { admin = choix; onglet = 0; })),

lien(
  Icons.logout,
  'Se déconnecter',
  'Quitter mon espace étudiant',
  () async {
    await AuthService.deconnecter();

   if (!context.mounted) return;

    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(
        builder: (_) => const ConnexionPage(),
      ),
      (route) => false,
    );
  },
),



      ]);
    } else if (onglet == 1) {
      widgets.addAll([
        bandeau('ESPACE ${espace.toUpperCase()}', admin ? 'Suivi des cours' : 'Mes devoirs',
            admin ? 'Consultez les résultats du planning par cours.' : 'Retrouvez votre travail à faire et terminé.'),
        section(admin ? 'Suivi du planning' : 'Organiser mon travail'),
        if (admin) parCours else ajouter,
        liste, termines,
      ]);
    } else if (admin) {
      widgets.addAll([
        bandeau('ESPACE ADMINISTRATEUR', 'Vue d’ensemble',
            '$cours cours avec devoirs   •   ${devoirs.length} devoirs au total'),
        section('Avancement du planning'),
        Card(color: Colors.white, elevation: 0, child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text('$finis terminés   •   ${ouverts.length} à faire'),
            const SizedBox(height: 12),
            LinearProgressIndicator(value: devoirs.isEmpty ? 0.0 : finis / devoirs.length,
                color: _bleu, backgroundColor: _fond),
          ]),
        )),
        section('Consulter'), parCours, liste,
      ]);
    } else {
      widgets.addAll([
        bandeau('ESPACE ÉTUDIANT', 'Mon tableau de bord',
            ouverts.isEmpty ? 'Vous êtes à jour dans ce planning.' : 'À faire : ${ouverts.length}   •   Terminés : $finis'),
        section('Prochaine échéance'),
        if (ouverts.isEmpty)
          const Text('Aucun devoir en attente. Ajoutez un devoir pour voir son échéance ici.')
        else
          lien(Icons.event_outlined, ouverts.first.titre,
              '${ouverts.first.cours} • ${MaterialLocalizations.of(context).formatCompactDate(ouverts.first.dateLimite)}',
              () => ouvrir(const ListeDevoirsPage())),
        section('Mon planning'), ajouter, liste, parCours,
      ]);
    }

    final large = MediaQuery.sizeOf(context).width >= 840;
    final contenu = ListView(
      key: ValueKey('$admin-$onglet'),
      padding: EdgeInsets.all(large ? 32 : 16),
      children: [Center(child: ConstrainedBox(constraints: const BoxConstraints(maxWidth: 880),
        child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: widgets)))],
    );
    void selection(int i) => setState(() => onglet = i);
    return Scaffold(
      backgroundColor: _fond,
      appBar: AppBar(
        backgroundColor: Colors.white, foregroundColor: _encre,
        leading: const Icon(Icons.school_outlined),
        title: const Text('Mon Planning Étudiant'),
      ),
      body: SafeArea(child: Row(children: [
        if (large) ...[
          NavigationRail(
            labelType: NavigationRailLabelType.all, selectedIndex: onglet,
            onDestinationSelected: selection, backgroundColor: Colors.white,
            destinations: [for (var i = 0; i < labels.length; i++)
              NavigationRailDestination(icon: Icon(icones[i]), label: Text(labels[i]))],
          ),
          const VerticalDivider(width: 1),
        ],
        Expanded(child: contenu),
      ])),
      bottomNavigationBar: large ? null : NavigationBar(
        selectedIndex: onglet, onDestinationSelected: selection,
        destinations: [for (var i = 0; i < labels.length; i++)
          NavigationDestination(icon: Icon(icones[i]), label: labels[i])],
      ),
    );
  }
}
