
import 'package:flutter/material.dart';

class CarteSolde extends StatelessWidget {
  final double solde;

  const CarteSolde({
    super.key,
    required this.solde,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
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
            '${solde.toStringAsFixed(2)} DT',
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
    );
  }
}
