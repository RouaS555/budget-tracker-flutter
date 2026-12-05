
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../models/transaction.dart';
import '../models/categorie.dart';
import '../widgets/carte_solde.dart';
import '../widgets/ligne_transaction.dart';
import 'ecran_formulaire_transaction.dart';
import 'ecran_transactions.dart';
import 'ecran_categories.dart';

class EcranAccueil extends StatefulWidget {
  const EcranAccueil({super.key});

  @override
  State<EcranAccueil> createState() => _EcranAccueilState();
}

class _EcranAccueilState extends State<EcranAccueil> {
  List<Transaction> transactions = [];

  String? carteSelectionnee;

  List<Categorie> categories = [
    Categorie(
      id: '1',
      nom: 'Alimentation',
      icone: Icons.restaurant,
      couleur: Colors.orange,
      budgetMensuel: 300,
    ),
    Categorie(
      id: '2',
      nom: 'Transport',
      icone: Icons.directions_bus,
      couleur: Colors.blue,
      budgetMensuel: 150,
    ),
    Categorie(
      id: '3',
      nom: 'Logement',
      icone: Icons.home,
      couleur: Colors.brown,
      budgetMensuel: 500,
    ),
    Categorie(
      id: '4',
      nom: 'Loisirs',
      icone: Icons.sports_esports,
      couleur: Colors.purple,
      budgetMensuel: 100,
    ),
    Categorie(
      id: '5',
      nom: 'Santé',
      icone: Icons.medical_services,
      couleur: Colors.red,
      budgetMensuel: 100,
    ),
    Categorie(
      id: '6',
      nom: 'Études',
      icone: Icons.school,
      couleur: Colors.teal,
      budgetMensuel: 150,
    ),
    Categorie(
      id: '7',
      nom: 'Salaire',
      icone: Icons.payments,
      couleur: Colors.green,
      budgetMensuel: 0,
    ),
    Categorie(
      id: '8',
      nom: 'Autre',
      icone: Icons.category,
      couleur: Colors.grey,
      budgetMensuel: 100,
    ),
  ];

  bool estDuMoisActuel(Transaction transaction) {
    DateTime maintenant = DateTime.now();

    return transaction.date.month == maintenant.month &&
        transaction.date.year == maintenant.year;
  }

  double get totalRevenus {
    double total = 0;

    for (var transaction in transactions) {
      if (transaction.type == 'Revenu' &&
          estDuMoisActuel(transaction)) {
        total += transaction.montant;
      }
    }

    return total;
  }

  double get totalDepenses {
    double total = 0;

    for (var transaction in transactions) {
      if (transaction.type == 'Dépense' &&
          estDuMoisActuel(transaction)) {
        total += transaction.montant;
      }
    }

    return total;
  }

  double get soldeTotal => totalRevenus - totalDepenses;

  Future<void> ouvrirAide() async {
    final Uri url = Uri.parse('https://saveet.tn/fr/guides');

    final bool ouvert = await launchUrl(
      url,
      mode: LaunchMode.externalApplication,
    );

    if (!ouvert && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Impossible d'ouvrir le site d'aide."),
        ),
      );
    }
  }

  Future<void> ouvrirFormulaire() async {
    Transaction? nouvelleTransaction =
        await Navigator.push<Transaction>(
      context,
      MaterialPageRoute(
        builder: (context) => EcranFormulaireTransaction(
          categories: categories,
        ),
      ),
    );

    if (nouvelleTransaction != null) {
      setState(() {
        transactions.add(nouvelleTransaction);
      });
    }
  }

  Future<void> ouvrirHistorique() async {
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => EcranTransactions(
          transactions: transactions,
          categories: categories,
        ),
      ),
    );

    if (mounted) {
      setState(() {});
    }
  }

  Future<void> ouvrirCategories() async {
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => EcranCategories(
          categories: categories,
          transactions: transactions,
        ),
      ),
    );

    if (mounted) {
      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0F7FF),

      appBar: AppBar(
        title: const FittedBox(
          fit: BoxFit.scaleDown,
          alignment: Alignment.centerLeft,
          child: Text('Gestion du Budget'),
        ),
        backgroundColor: const Color(0xFFF0F7FF),
        actions: [
          IconButton(
            icon: const Icon(
              Icons.help_outline,
              color: Color(0xFF355D80),
            ),
            tooltip: 'Aide et conseils',
            onPressed: ouvrirAide,
          ),
          IconButton(
            icon: const Icon(
              Icons.category_outlined,
              color: Color(0xFF355D80),
            ),
            tooltip: 'Mes catégories',
            onPressed: ouvrirCategories,
          ),
        ],
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Bienvenue !',
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF355D80),
                ),
              ),

              const Text(
                'Voici votre aperçu financier',
                style: TextStyle(
                  color: Color(0xFF829DB8),
                ),
              ),

              const SizedBox(height: 12),

              Center(
                child: Image.asset(
                  'assets/images/budget_illustration.png',
                  height: 110,
                  fit: BoxFit.contain,
                ),
              ),

              const SizedBox(height: 12),

              CarteSolde(solde: soldeTotal),

              const SizedBox(height: 15),

              Row(
                children: [
                  Expanded(
                    child: buildSmallCard(
                      'Revenus',
                      '${totalRevenus.toStringAsFixed(2)} DT',
                      Icons.trending_up,
                      Colors.green,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: buildSmallCard(
                      'Dépenses',
                      '${totalDepenses.toStringAsFixed(2)} DT',
                      Icons.trending_down,
                      Colors.redAccent,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 24),

              // Mes catégories
              Row(
                children: [
                  const Icon(
                    Icons.category_outlined,
                    color: Color(0xFF78B6E8),
                  ),
                  const SizedBox(width: 8),
                  const Expanded(
                    child: Text(
                      'Mes catégories',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF355D80),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  TextButton(
                    onPressed: ouvrirCategories,
                    style: TextButton.styleFrom(
                      foregroundColor: const Color(0xFF355D80),
                      backgroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 8,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                    ),
                    child: const Text('Voir tout'),
                  ),
                ],
              ),

              const SizedBox(height: 24),

              // Transactions récentes
              Row(
                children: [
                  const Expanded(
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      alignment: Alignment.centerLeft,
                      child: Text(
                        'Transactions récentes',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF355D80),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  TextButton(
                    onPressed: ouvrirHistorique,
                    style: TextButton.styleFrom(
                      foregroundColor: const Color(0xFF355D80),
                      backgroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 8,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                    ),
                    child: const Text('Voir tout'),
                  ),
                ],
              ),

              const SizedBox(height: 10),

              if (transactions.isEmpty)
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 20),
                  child: Center(
                    child: Text(
                      'Aucune transaction pour le moment',
                      style: TextStyle(
                        color: Color(0xFF829DB8),
                      ),
                    ),
                  ),
                )
              else
                ...transactions.map(
                  (transaction) => LigneTransaction(
                    transaction: transaction,
                  ),
                ),
            ],
          ),
        ),
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: ouvrirFormulaire,
        backgroundColor: const Color(0xFF78B6E8),
        child: const Icon(
          Icons.add,
          color: Colors.white,
        ),
      ),
    );
  }

  Widget buildSmallCard(
    String title,
    String amount,
    IconData icon,
    Color iconColor,
  ) {
    bool selectionnee = carteSelectionnee == title;

    return InkWell(
      onTap: () {
        setState(() {
          carteSelectionnee = selectionnee ? null : title;
        });
      },
      borderRadius: BorderRadius.circular(16),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(
          color: selectionnee
              ? const Color(0xFFDCEEFF)
              : Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: selectionnee
                ? const Color(0xFF78B6E8)
                : Colors.transparent,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: iconColor),
            const SizedBox(height: 8),
            Text(title),
            const SizedBox(height: 5),
            FittedBox(
              fit: BoxFit.scaleDown,
              alignment: Alignment.centerLeft,
              child: Text(
                amount,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                  color: Color(0xFF355D80),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
