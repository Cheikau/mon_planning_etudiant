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
}