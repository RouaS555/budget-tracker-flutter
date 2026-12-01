
import 'package:flutter/material.dart';
import '../models/categorie.dart';
import 'barre_progression_budget.dart';

class CarteCategorie extends StatelessWidget {
  final Categorie categorie;
  final double depenses;

  const CarteCategorie({
    super.key,
    required this.categorie,
    required this.depenses,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
      ),
      child: Padding(
        padding: const EdgeInsets.all(15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  categorie.icone,
                  color: categorie.couleur,
                  size: 28,
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    categorie.nom,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 15),
            Text(
              'Budget : ${categorie.budgetMensuel.toStringAsFixed(2)} DT',
            ),
            const SizedBox(height: 10),
            BarreProgressionBudget(
              categorie: categorie,
              depenses: depenses,
            ),
          ],
        ),
      ),
    );
  }
}
