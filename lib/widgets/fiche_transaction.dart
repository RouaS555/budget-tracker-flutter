
import 'package:flutter/material.dart';
import '../models/transaction.dart';

class FicheTransaction extends StatelessWidget {
  final Transaction transaction;

  const FicheTransaction({
    super.key,
    required this.transaction,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            transaction.titre,
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 15),
          Text(
            'Montant : ${transaction.montant.toStringAsFixed(2)} DT',
          ),
          Text('Type : ${transaction.type}'),
          Text('Catégorie : ${transaction.categorie.nom}'),
          Text(
            'Date : ${transaction.date.day}/${transaction.date.month}/${transaction.date.year}',
          ),
          Text('Note : ${transaction.note ?? "Aucune note"}'),
          Text(
            'Récurrente : ${transaction.recurrente ? "Oui" : "Non"}',
          ),
          Text(
            'Importante : ${transaction.estImportante ? "Oui" : "Non"}',
          ),
          const SizedBox(height: 15),
        ],
      ),
    );
  }
}
