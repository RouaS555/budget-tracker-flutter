
import 'package:flutter/material.dart';

class BarreFiltres extends StatelessWidget {
  final String filtreSelectionne;
  final Function(String) onFiltreChange;

  const BarreFiltres({
    super.key,
    required this.filtreSelectionne,
    required this.onFiltreChange,
  });

  @override
  Widget build(BuildContext context) {
    final filtres = ['Tout', 'Revenu', 'Dépense', 'Importantes'];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: Row(
        children: filtres.map((filtre) {
          bool selectionne = filtreSelectionne == filtre;

          return Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 3),
              child: ElevatedButton(
                onPressed: () {
                  onFiltreChange(filtre);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: selectionne
                      ? const Color(0xFF78B6E8)
                      : Colors.white,
                  foregroundColor: selectionne
                      ? Colors.white
                      : const Color(0xFF355D80),
                  elevation: 0,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 2,
                    vertical: 12,
                  ),
                  minimumSize: const Size(0, 40),
                ),
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(
                    filtre,
                    maxLines: 1,
                    softWrap: false,
                    style: const TextStyle(fontSize: 11),
                  ),
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}
