
import 'package:flutter/material.dart';
import '../models/transaction.dart';
import '../models/categorie.dart';
import '../widgets/fiche_transaction.dart';
import '../widgets/barre_filtres.dart';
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
  String? categorieSelectionnee;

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
        return FicheTransaction(
          transaction: transaction,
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

      bool correspondCategorie =
          categorieSelectionnee == null ||
          transaction.categorie.id == categorieSelectionnee;

      return correspondRecherche &&
          correspondFiltre &&
          correspondCategorie;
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

          // Filtres par type
          BarreFiltres(
            filtreSelectionne: filtreSelectionne,
            onFiltreChange: (filtre) {
              setState(() {
                filtreSelectionne = filtre;
              });
            },
          ),

          const SizedBox(height: 10),

          // Filtre par catégorie
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Padding(
                  padding: EdgeInsets.only(left: 4, bottom: 6),
                  child: Text(
                    'Filtrer par catégorie',
                    style: TextStyle(
                      color: Color(0xFF355D80),
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 14),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: DropdownButtonHideUnderline(
                    child: DropdownButton<String?>(
                      value: categorieSelectionnee,
                      isExpanded: true,
                      items: [
                        const DropdownMenuItem<String?>(
                          value: null,
                          child: Text('Toutes les catégories'),
                        ),
                        ...widget.categories.map((categorie) {
                          return DropdownMenuItem<String?>(
                            value: categorie.id,
                            child: Text(categorie.nom),
                          );
                        }),
                      ],
                      onChanged: (value) {
                        setState(() {
                          categorieSelectionnee = value;
                        });
                      },
                    ),
                  ),
                ),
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
                        // Appui simple : afficher les détails
                        onTap: () {
                          afficherDetails(transaction);
                        },

                        // Double appui : changer l'importance
                        onDoubleTap: () {
                          changerImportance(transaction);
                        },

                        child: Card(
                          color: Colors.white,
                          child: Padding(
                            padding: const EdgeInsets.all(12),
                            child: Column(
                              children: [
                                // Informations de la transaction
                                Row(
                                  children: [
                                    Icon(
                                      transaction.categorie.icone,
                                      color:
                                          transaction.categorie.couleur,
                                      size: 26,
                                    ),
                                    const SizedBox(width: 12),

                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            transaction.titre,
                                            maxLines: 1,
                                            overflow:
                                                TextOverflow.ellipsis,
                                            style: const TextStyle(
                                              fontWeight:
                                                  FontWeight.w600,
                                            ),
                                          ),
                                          Text(
                                            '${transaction.categorie.nom} • ${transaction.date.day}/${transaction.date.month}/${transaction.date.year}',
                                            maxLines: 2,
                                            overflow:
                                                TextOverflow.ellipsis,
                                            style: const TextStyle(
                                              color: Colors.grey,
                                              fontSize: 12,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),

                                    const SizedBox(width: 8),

                                    Flexible(
                                      child: Text(
                                        '${transaction.type == 'Revenu' ? '+' : '-'}${transaction.montant.toStringAsFixed(2)} DT',
                                        textAlign: TextAlign.end,
                                        style: TextStyle(
                                          fontWeight: FontWeight.bold,
                                          color:
                                              transaction.type ==
                                                      'Revenu'
                                                  ? Colors.green
                                                  : Colors.redAccent,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),

                                const Divider(),

                                // Boutons d'action
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.end,
                                  children: [
                                    IconButton(
                                      icon: Icon(
                                        transaction.estImportante
                                            ? Icons.star
                                            : Icons.star_border,
                                        color:
                                            transaction.estImportante
                                                ? Colors.amber
                                                : Colors.grey,
                                      ),
                                      onPressed: () {
                                        changerImportance(
                                            transaction);
                                      },
                                    ),
                                    IconButton(
                                      icon: const Icon(
                                        Icons.edit_outlined,
                                        color: Color(0xFF78B6E8),
                                      ),
                                      onPressed: () {
                                        modifierTransaction(
                                            transaction);
                                      },
                                    ),
                                    IconButton(
                                      icon: const Icon(
                                        Icons.delete_outline,
                                        color: Colors.redAccent,
                                      ),
                                      onPressed: () {
                                        supprimerTransaction(
                                            transaction);
                                      },
                                    ),
                                  ],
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
}
