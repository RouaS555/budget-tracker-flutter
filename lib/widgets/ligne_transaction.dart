
import 'package:flutter/material.dart';
import '../models/transaction.dart';

class LigneTransaction extends StatefulWidget {
  final Transaction transaction;

  const LigneTransaction({
    super.key,
    required this.transaction,
  });

  @override
  State<LigneTransaction> createState() => _LigneTransactionState();
}

class _LigneTransactionState extends State<LigneTransaction> {
  bool estAppuyee = false;

  @override
  Widget build(BuildContext context) {
    final transaction = widget.transaction;

    return GestureDetector(
      onTapDown: (_) {
        setState(() {
          estAppuyee = true;
        });
      },
      onTapUp: (_) {
        setState(() {
          estAppuyee = false;
        });
      },
      onTapCancel: () {
        setState(() {
          estAppuyee = false;
        });
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        decoration: BoxDecoration(
          color: estAppuyee
              ? const Color(0xFFDCEEFF)
              : Colors.white,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Card(
          color: Colors.transparent,
          elevation: 0,
          margin: const EdgeInsets.symmetric(vertical: 5),
          child: ListTile(
            leading: Icon(
              transaction.categorie.icone,
              color: transaction.categorie.couleur,
            ),
            title: Text(
              transaction.titre,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            subtitle: Text(transaction.categorie.nom),
            trailing: Text(
              '${transaction.type == 'Revenu' ? '+' : '-'}${transaction.montant.toStringAsFixed(2)} DT',
              style: TextStyle(
                color: transaction.type == 'Revenu'
                    ? Colors.green
                    : Colors.redAccent,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ),
      ),
    );
  }
}