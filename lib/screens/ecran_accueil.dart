
import 'package:flutter/material.dart';
import '../models/transaction.dart';
import '../models/categorie.dart';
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

  // Catégories prédéfinies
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

  // Calculer le total des revenus
  double get totalRevenus {
    double total = 0;

    for (var transaction in transactions) {
      if (transaction.type == 'Revenu') {
        total += transaction.montant;
      }
    }

    return total;
  }

  // Calculer le total des dépenses
  double get totalDepenses {
    double total = 0;

    for (var transaction in transactions) {
      if (transaction.type == 'Dépense') {
        total += transaction.montant;
      }
    }

    return total;
  }

  // Calculer le solde
  double get soldeTotal {
    return totalRevenus - totalDepenses;
  }

  // Ouvrir le formulaire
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

  // Ouvrir l'historique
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

    setState(() {});
  }

  // Ouvrir les catégories
  void ouvrirCategories() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => EcranCategories(
          categories: categories,
          transactions: transactions,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0F7FF),

      appBar: AppBar(
        title: const Text('Gestion du Budget'),
        backgroundColor: const Color(0xFFF0F7FF),
        actions: [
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
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            const Text(
              'Bonjour !',
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
                color: Color(0xFF355D80),
              ),
            ),

            const Text(
              'Voici votre aperçu financier',
              style: TextStyle(color: Color(0xFF829DB8)),
            ),

            const SizedBox(height: 20),

            // Carte du solde
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: const Color(0xFF78B6E8),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'SOLDE TOTAL',
                    style: TextStyle(color: Colors.white),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    '${soldeTotal.toStringAsFixed(2)} DT',
                    style: const TextStyle(
                      fontSize: 30,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  Text(
                    '${DateTime.now().month}/${DateTime.now().year}',
                    style: const TextStyle(color: Colors.white70),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 15),

            // Revenus et dépenses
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

            const SizedBox(height: 20),

            // Accès aux catégories
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Mes catégories',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF355D80),
                  ),
                ),
                TextButton(
                  onPressed: ouvrirCategories,
                  child: const Text('Voir tout'),
                ),
              ],
            ),

            const SizedBox(height: 5),

            const Text(
              'Consultez vos budgets et vos dépenses par catégorie.',
              style: TextStyle(color: Color(0xFF829DB8)),
            ),

            const SizedBox(height: 12),

            // Transactions récentes
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Transactions récentes',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF355D80),
                  ),
                ),
                TextButton(
                  onPressed: ouvrirHistorique,
                  child: const Text('Voir tout'),
                ),
              ],
            ),

            const SizedBox(height: 10),

            Expanded(
              child: transactions.isEmpty
                  ? const Center(
                      child: Text(
                        'Aucune transaction pour le moment',
                        style: TextStyle(color: Color(0xFF829DB8)),
                      ),
                    )
                  : ListView.builder(
                      itemCount: transactions.length,
                      itemBuilder: (context, index) {
                        Transaction transaction = transactions[index];

                        return Card(
                          color: Colors.white,
                          child: ListTile(
                            leading: Icon(
                              transaction.categorie.icone,
                              color: transaction.categorie.couleur,
                            ),
                            title: Text(transaction.titre),
                            subtitle: Text(transaction.categorie.nom),
                            trailing: Text(
                              '${transaction.type == 'Revenu' ? '+' : '-'}${transaction.montant.toStringAsFixed(2)} DT',
                              style: TextStyle(
                                color: transaction.type == 'Revenu'
                                    ? Colors.green
                                    : Colors.redAccent,
                              ),
                            ),
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: ouvrirFormulaire,
        backgroundColor: const Color(0xFF78B6E8),
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }

  // Petite carte pour les revenus et les dépenses
  Widget buildSmallCard(
    String title,
    String amount,
    IconData icon,
    Color iconColor,
  ) {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: iconColor),
          const SizedBox(height: 8),
          Text(title),
          const SizedBox(height: 5),
          Text(
            amount,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 16,
              color: Color(0xFF355D80),
            ),
          ),
        ],
      ),
    );
  }
}
