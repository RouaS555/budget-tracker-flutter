
import 'package:flutter/material.dart';
import '../models/categorie.dart';
import '../models/transaction.dart';
import '../widgets/carte_categorie.dart';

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

                bool budgetDepasse =
                    budget > 0 && depenses >= budget;

                bool budgetPresqueAtteint =
                    budget > 0 && progression >= 0.8 && !budgetDepasse;

                return Column(
                  children: [
                    // Carte de catégorie avec barre de progression
                    CarteCategorie(
                      categorie: categorie,
                      depenses: depenses,
                    ),

                    // Bouton pour modifier le budget
                    Align(
                      alignment: Alignment.centerRight,
                      child: IconButton(
                        onPressed: () {
                          modifierBudget(categorie);
                        },
                        icon: const Icon(
                          Icons.edit,
                          color: Color(0xFF78B6E8),
                        ),
                        tooltip: 'Modifier le budget',
                      ),
                    ),

                    // Alerte si le budget est presque atteint
                    if (budgetPresqueAtteint)
                      const Padding(
                        padding: EdgeInsets.only(bottom: 12),
                        child: Row(
                          children: [
                            Icon(
                              Icons.warning_amber_rounded,
                              color: Colors.orange,
                            ),
                            SizedBox(width: 8),
                            Text(
                              'Attention ! 80% du budget utilisé.',
                              style: TextStyle(
                                color: Colors.orange,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),

                    // Alerte si le budget est dépassé
                    if (budgetDepasse)
                      const Padding(
                        padding: EdgeInsets.only(bottom: 12),
                        child: Row(
                          children: [
                            Icon(
                              Icons.error_outline,
                              color: Colors.redAccent,
                            ),
                            SizedBox(width: 8),
                            Text(
                              'Attention ! Budget dépassé.',
                              style: TextStyle(
                                color: Colors.redAccent,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                  ],
                );
              },
            ),
    );
  }
}