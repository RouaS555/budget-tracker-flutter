
import 'package:flutter/material.dart';
import '../models/transaction.dart';
import '../models/categorie.dart';
import 'ecran_formulaire_transaction.dart';

class EcranTransactions extends StatefulWidget {
  final List<Transaction> transactions;
  final List<Categorie> categories;

  const EcranTransactions({
    super.key,
    required this.transactions,
    required this.categories,
  });

  @override
  State<EcranTransactions> createState() => _EcranTransactionsState();
}

class _EcranTransactionsState extends State<EcranTransactions> {
  String recherche = '';
  String filtreSelectionne = 'Tout';

  // Modifier une transaction
  Future<void> modifierTransaction(Transaction transaction) async {
    Transaction? transactionModifiee =
        await Navigator.push<Transaction>(
      context,
      MaterialPageRoute(
        builder: (context) => EcranFormulaireTransaction(
          transaction: transaction,
          categories: widget.categories,
        ),
      ),
    );

    if (transactionModifiee != null) {
      setState(() {
        int index = widget.transactions.indexWhere(
          (element) => element.id == transaction.id,
        );

        if (index != -1) {
          widget.transactions[index] = transactionModifiee;
        }
      });
    }
  }

  // Supprimer une transaction
  void supprimerTransaction(Transaction transaction) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Supprimer la transaction'),
          content: const Text(
            'Voulez-vous vraiment supprimer cette transaction ?',
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text('Annuler'),
            ),
            TextButton(
              onPressed: () {
                setState(() {
                  widget.transactions.remove(transaction);
                });

                Navigator.pop(context);
              },
              child: const Text(
                'Supprimer',
                style: TextStyle(color: Colors.red),
              ),
            ),
          ],
        );
      },
    );
  }

  // Marquer ou retirer une transaction importante
  void changerImportance(Transaction transaction) {
    setState(() {
      transaction.estImportante = !transaction.estImportante;
    });
  }

  // Afficher les détails d'une transaction
  void afficherDetails(Transaction transaction) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(20),
        ),
      ),
      builder: (context) {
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
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    List<Transaction> transactionsFiltrees =
        widget.transactions.where((transaction) {
      bool correspondRecherche = transaction.titre
          .toLowerCase()
          .contains(recherche.toLowerCase());

      bool correspondFiltre =
          filtreSelectionne == 'Tout' ||
          transaction.type == filtreSelectionne ||
          (filtreSelectionne == 'Importantes' &&
              transaction.estImportante);

      return correspondRecherche && correspondFiltre;
    }).toList();

    return Scaffold(
      backgroundColor: const Color(0xFFF0F7FF),
      appBar: AppBar(
        title: const Text('Historique des transactions'),
        backgroundColor: const Color(0xFFF0F7FF),
      ),
      body: Column(
        children: [
          // Barre de recherche
          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Rechercher une transaction...',
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                  borderSide: BorderSide.none,
                ),
              ),
              onChanged: (value) {
                setState(() {
                  recherche = value;
                });
              },
            ),
          ),

          // Filtres
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                buildFilterButton('Tout'),
                const SizedBox(width: 6),
                buildFilterButton('Revenu'),
                const SizedBox(width: 6),
                buildFilterButton('Dépense'),
                const SizedBox(width: 6),
                buildFilterButton('Importantes'),
              ],
            ),
          ),

          const SizedBox(height: 10),

          // Liste des transactions
          Expanded(
            child: transactionsFiltrees.isEmpty
                ? const Center(
                    child: Text(
                      'Aucune transaction trouvée',
                      style: TextStyle(
                        color: Color(0xFF829DB8),
                        fontSize: 16,
                      ),
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: transactionsFiltrees.length,
                    itemBuilder: (context, index) {
                      Transaction transaction =
                          transactionsFiltrees[index];

                      return GestureDetector(
                        // Simple appui : afficher les détails
                        onTap: () {
                          afficherDetails(transaction);
                        },

                        // Double appui : changer l'importance
                        onDoubleTap: () {
                          changerImportance(transaction);
                        },

                        child: Card(
                          color: Colors.white,
                          child: ListTile(
                            leading: Icon(
                              transaction.categorie.icone,
                              color: transaction.categorie.couleur,
                            ),
                            title: Text(transaction.titre),
                            subtitle: Text(
                              '${transaction.categorie.nom} • ${transaction.date.day}/${transaction.date.month}/${transaction.date.year}',
                            ),
                            trailing: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                // Bouton important
                                IconButton(
                                  icon: Icon(
                                    transaction.estImportante
                                        ? Icons.star
                                        : Icons.star_border,
                                    color: transaction.estImportante
                                        ? Colors.amber
                                        : Colors.grey,
                                  ),
                                  onPressed: () {
                                    changerImportance(transaction);
                                  },
                                ),

                                // Montant
                                Text(
                                  '${transaction.type == 'Revenu' ? '+' : '-'}${transaction.montant.toStringAsFixed(2)} DT',
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: transaction.type == 'Revenu'
                                        ? Colors.green
                                        : Colors.redAccent,
                                  ),
                                ),

                                // Bouton modifier
                                IconButton(
                                  icon: const Icon(
                                    Icons.edit_outlined,
                                    color: Color(0xFF78B6E8),
                                  ),
                                  onPressed: () {
                                    modifierTransaction(transaction);
                                  },
                                ),

                                // Bouton supprimer
                                IconButton(
                                  icon: const Icon(
                                    Icons.delete_outline,
                                    color: Colors.redAccent,
                                  ),
                                  onPressed: () {
                                    supprimerTransaction(transaction);
                                  },
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }

  // Bouton de filtre
  Widget buildFilterButton(String filtre) {
    bool selectionne = filtreSelectionne == filtre;

    return Expanded(
      child: ElevatedButton(
        onPressed: () {
          setState(() {
            filtreSelectionne = filtre;
          });
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: selectionne
              ? const Color(0xFF78B6E8)
              : Colors.white,
          foregroundColor: selectionne
              ? Colors.white
              : const Color(0xFF355D80),
          elevation: 0,
          padding: const EdgeInsets.symmetric(horizontal: 2),
        ),
        child: Text(
          filtre,
          style: const TextStyle(fontSize: 11),
        ),
      ),
    );
  }
}
