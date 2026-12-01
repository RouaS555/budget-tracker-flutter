
import 'package:flutter/material.dart';
import '../models/categorie.dart';

class BarreProgressionBudget extends StatelessWidget {
  final Categorie categorie;
  final double depenses;

  const BarreProgressionBudget({
    super.key,
    required this.categorie,
    required this.depenses,
  });

  @override
  Widget build(BuildContext context) {
    double budget = categorie.budgetMensuel;

    double progression = budget > 0
        ? (depenses / budget).clamp(0.0, 1.0)
        : 0.0;

    Color couleurProgression;

    if (budget == 0) {
      couleurProgression = Colors.grey;
    } else if (depenses >= budget) {
      couleurProgression = Colors.red;
    } else if (progression >= 0.8) {
      couleurProgression = Colors.orange;
    } else {
      couleurProgression = Colors.green;
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        LinearProgressIndicator(
          value: progression,
          backgroundColor: categorie.couleur.withOpacity(0.2),
          color: couleurProgression,
          minHeight: 8,
          borderRadius: BorderRadius.circular(10),
        ),
        const SizedBox(height: 8),
        Text(
          budget > 0
              ? '${depenses.toStringAsFixed(2)} / ${budget.toStringAsFixed(2)} DT'
              : 'Aucun budget défini',
          style: const TextStyle(fontSize: 12),
        ),
      ],
    );
  }
}
