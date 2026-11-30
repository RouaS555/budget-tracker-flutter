
import 'package:flutter/material.dart';
import '../models/categorie.dart';
import '../models/transaction.dart';

class EcranCategories extends StatefulWidget {
  final List<Categorie> categories;
  final List<Transaction> transactions;

  const EcranCategories({
    super.key,
    required this.categories,
    required this.transactions,
  });

  @override
  State<EcranCategories> createState() => _EcranCategoriesState();
}

class _EcranCategoriesState extends State<EcranCategories> {

  // Calculer les dépenses d'une catégorie
  double calculerDepenses(Categorie categorie) {
    double total = 0;

    for (Transaction transaction in widget.transactions) {
      if (transaction.categorie.id == categorie.id &&
          transaction.type == 'Dépense' &&
          transaction.date.month == DateTime.now().month &&
          transaction.date.year == DateTime.now().year) {
        total += transaction.montant;
      }
    }

    return total;
  }

  // Modifier le budget mensuel
  Future<void> modifierBudget(Categorie categorie) async {
    TextEditingController controller = TextEditingController(
      text: categorie.budgetMensuel.toString(),
    );

    bool? resultat = await showDialog<bool>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Modifier le budget'),
          content: TextField(
            controller: controller,
            keyboardType: const TextInputType.numberWithOptions(
              decimal: true,
            ),
            decoration: const InputDecoration(
              labelText: 'Budget mensuel (DT)',
              border: OutlineInputBorder(),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context, false);
              },
              child: const Text('Annuler'),
            ),
            ElevatedButton(
              onPressed: () {
                double? nouveauBudget = double.tryParse(
                  controller.text.replaceAll(',', '.'),
                );

                if (nouveauBudget == null || nouveauBudget < 0) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Veuillez entrer un montant valide.'),
                    ),
                  );
                  return;
                }

                categorie.budgetMensuel = nouveauBudget;
                Navigator.pop(context, true);
              },
              child: const Text('Enregistrer'),
            ),
          ],
        );
      },
    );

    controller.dispose();

    if (resultat == true) {
      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0F7FF),
      appBar: AppBar(
        title: const Text('Mes catégories'),
        backgroundColor: const Color(0xFFF0F7FF),
      ),
      body: widget.categories.isEmpty
          ? const Center(
              child: Text(
                'Aucune catégorie disponible',
                style: TextStyle(
                  color: Color(0xFF829DB8),
                  fontSize: 16,
                ),
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: widget.categories.length,
              itemBuilder: (context, index) {
                Categorie categorie = widget.categories[index];

                double depenses = calculerDepenses(categorie);
                double budget = categorie.budgetMensuel;

                double progression =
                    budget > 0 ? depenses / budget : 0;

                bool budgetDepasse = depenses > budget;

                return Card(
                  color: Colors.white,
                  margin: const EdgeInsets.only(bottom: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Nom et icône
                        Row(
                          children: [
                            CircleAvatar(
                              backgroundColor:
                                  categorie.couleur.withOpacity(0.15),
                              child: Icon(
                                categorie.icone,
                                color: categorie.couleur,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Text(
                                categorie.nom,
                                style: const TextStyle(
                                  fontSize: 17,
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xFF355D80),
                                ),
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 16),

                        // Dépenses et budget
                        Row(
                          mainAxisAlignment:
                              MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              '${depenses.toStringAsFixed(2)} DT dépensés',
                              style: const TextStyle(
                                color: Color(0xFF355D80),
                              ),
                            ),
                            Row(
                              children: [
                                Text(
                                  '${budget.toStringAsFixed(2)} DT',
                                  style: const TextStyle(
                                    color: Color(0xFF829DB8),
                                  ),
                                ),
                                IconButton(
                                  onPressed: () {
                                    modifierBudget(categorie);
                                  },
                                  icon: const Icon(
                                    Icons.edit,
                                    size: 18,
                                    color: Color(0xFF78B6E8),
                                  ),
                                  tooltip: 'Modifier le budget',
                                ),
                              ],
                            ),
                          ],
                        ),

                        const SizedBox(height: 10),

                        // Barre de progression
                        LinearProgressIndicator(
                          value: progression.clamp(0.0, 1.0),
                          minHeight: 8,
                          backgroundColor:
                              const Color(0xFFE2F0FF),
                          valueColor: AlwaysStoppedAnimation<Color>(
                            budgetDepasse
                                ? Colors.redAccent
                                : const Color(0xFF78B6E8),
                          ),
                          borderRadius: BorderRadius.circular(10),
                        ),

                        const SizedBox(height: 8),

                        // Alerte
                        if (budgetDepasse)
                          const Text(
                            'Attention ! Budget dépassé.',
                            style: TextStyle(
                              color: Colors.redAccent,
                              fontWeight: FontWeight.bold,
                            ),
                          )
                        else
                          Text(
                            'Reste : ${(budget - depenses).toStringAsFixed(2)} DT',
                            style: const TextStyle(
                              color: Color(0xFF829DB8),
                            ),
                          ),
                      ],
                    ),
                  ),
                );
              },
            ),
    );
  }
}
