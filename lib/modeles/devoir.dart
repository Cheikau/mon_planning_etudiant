
class Devoir {
  String cours;
  String titre;
  String description;
  DateTime dateLimite;
  bool termine;

  Devoir({
    required this.cours,
    required this.titre,
    required this.description,
    required this.dateLimite,
    this.termine = false,
  });

  // Convertir un devoir en données enregistrables
  Map<String, dynamic> toJson() {
    return {
      'cours': cours,
      'titre': titre,
      'description': description,
      'dateLimite': dateLimite.toIso8601String(),
      'termine': termine,
    };
  }

  // Reconstruire un devoir depuis les données enregistrées
  factory Devoir.fromJson(Map<String, dynamic> json) {
    return Devoir(
      cours: json['cours'] as String,
      titre: json['titre'] as String,
      description: json['description'] as String,
      dateLimite: DateTime.parse(json['dateLimite'] as String),
      termine: json['termine'] as bool? ?? false,
    );
  }
}
