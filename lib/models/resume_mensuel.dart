
class ResumeMensuel {
  DateTime mois;
  double totalRevenus;
  double totalDepenses;
  double solde;
  Map<String, double> depensesParCategorie;

  ResumeMensuel({
    required this.mois,
    required this.totalRevenus,
    required this.totalDepenses,
    required this.solde,
    required this.depensesParCategorie,
  });
}