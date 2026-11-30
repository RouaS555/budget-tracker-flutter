
import 'package:flutter/material.dart';
import '../models/transaction.dart';

class LigneTransaction extends StatelessWidget {
  final Transaction transaction;

  const LigneTransaction({
    super.key,
    required this.transaction,
  });

  @override
  Widget build(BuildContext context) {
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
  }
}
