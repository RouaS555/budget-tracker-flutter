import 'categorie.dart';

class Transaction {
  String id;
  String titre;
  double montant;
  String type;
  Categorie categorie;
  DateTime date;
  String? note;
  bool recurrente;
  bool estImportante;

  Transaction({
    required this.id,
    required this.titre,
    required this.montant,
    required this.type,
    required this.categorie,
    required this.date,
    this.note,
    required this.recurrente,
    this.estImportante = false,
  });
}
