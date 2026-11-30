
import 'package:flutter/material.dart';
import '../models/transaction.dart';
import '../models/categorie.dart';

class EcranFormulaireTransaction extends StatefulWidget {
  final Transaction? transaction;
  final List<Categorie> categories;

  const EcranFormulaireTransaction({
    super.key,
    this.transaction,
    required this.categories,
  });

  @override
  State<EcranFormulaireTransaction> createState() =>
      _EcranFormulaireTransactionState();
}

class _EcranFormulaireTransactionState
    extends State<EcranFormulaireTransaction> {

  String typeSelectionne = 'Dépense';
  bool recurrente = false;
  Categorie? categorieSelectionnee;

  DateTime dateSelectionnee = DateTime.now();

  final TextEditingController titreController = TextEditingController();
  final TextEditingController montantController = TextEditingController();
  final TextEditingController noteController = TextEditingController();

  @override
  void initState() {
    super.initState();

    if (widget.transaction != null) {
      Transaction transaction = widget.transaction!;

      titreController.text = transaction.titre;
      montantController.text = transaction.montant.toString();
      noteController.text = transaction.note ?? '';

      typeSelectionne = transaction.type;
      dateSelectionnee = transaction.date;
      recurrente = transaction.recurrente;

      categorieSelectionnee = widget.categories.firstWhere(
        (categorie) => categorie.id == transaction.categorie.id,
        orElse: () => widget.categories.last,
      );
    }
  }

  // Ajouter ou modifier une transaction
  void enregistrerTransaction() {
    String titre = titreController.text.trim();

    double? montant = double.tryParse(
      montantController.text.replaceAll(',', '.'),
    );

    String note = noteController.text.trim();

    if (titre.isEmpty ||
        montant == null ||
        montant <= 0 ||
        categorieSelectionnee == null) {

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Veuillez remplir correctement les champs obligatoires.',
          ),
        ),
      );

      return;
    }

    Transaction transactionEnregistree = Transaction(
      id: widget.transaction?.id ??
          DateTime.now().millisecondsSinceEpoch.toString(),
      titre: titre,
      montant: montant,
      type: typeSelectionne,
      categorie: categorieSelectionnee!,
      date: dateSelectionnee,
      note: note.isEmpty ? null : note,
      recurrente: recurrente,
    );

    Navigator.pop(context, transactionEnregistree);
  }

  @override
  void dispose() {
    titreController.dispose();
    montantController.dispose();
    noteController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0F7FF),
      appBar: AppBar(
        title: Text(
          widget.transaction == null
              ? 'Nouvelle transaction'
              : 'Modifier la transaction',
        ),
        backgroundColor: const Color(0xFFF0F7FF),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Type de transaction'),

            RadioListTile<String>(
              title: const Text('Revenu'),
              value: 'Revenu',
              groupValue: typeSelectionne,
              onChanged: (value) {
                setState(() {
                  typeSelectionne = value!;
                });
              },
            ),

            RadioListTile<String>(
              title: const Text('Dépense'),
              value: 'Dépense',
              groupValue: typeSelectionne,
              onChanged: (value) {
                setState(() {
                  typeSelectionne = value!;
                });
              },
            ),

            const SizedBox(height: 10),

            TextField(
              controller: titreController,
              decoration: const InputDecoration(
                labelText: 'Titre',
                hintText: 'Ex : Courses alimentaires',
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 15),

            TextField(
              controller: montantController,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              decoration: const InputDecoration(
                labelText: 'Montant (DT)',
                hintText: '0.00',
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 15),

            DropdownButtonFormField<Categorie>(
              decoration: const InputDecoration(
                labelText: 'Catégorie',
                border: OutlineInputBorder(),
              ),
              value: categorieSelectionnee,
              hint: const Text('Choisir une catégorie'),
              items: widget.categories.map((categorie) {
                return DropdownMenuItem<Categorie>(
                  value: categorie,
                  child: Text(categorie.nom),
                );
              }).toList(),
              onChanged: (value) {
                setState(() {
                  categorieSelectionnee = value;
                });
              },
            ),

            const SizedBox(height: 15),

            const Text(
              'Date de la transaction',
              style: TextStyle(fontWeight: FontWeight.w500),
            ),

            const SizedBox(height: 8),

            OutlinedButton.icon(
              icon: const Icon(Icons.calendar_month),
              label: Text(
                '${dateSelectionnee.day}/${dateSelectionnee.month}/${dateSelectionnee.year}',
              ),
              onPressed: () async {
                DateTime? nouvelleDate = await showDatePicker(
                  context: context,
                  initialDate: dateSelectionnee,
                  firstDate: DateTime(2000),
                  lastDate: DateTime(2100),
                );

                if (nouvelleDate != null) {
                  setState(() {
                    dateSelectionnee = nouvelleDate;
                  });
                }
              },
            ),

            const SizedBox(height: 15),

            TextField(
              controller: noteController,
              maxLines: 3,
              decoration: const InputDecoration(
                labelText: 'Note (facultative)',
                hintText: 'Ajouter une description...',
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 15),

            CheckboxListTile(
              title: const Text('Transaction récurrente'),
              value: recurrente,
              onChanged: (value) {
                setState(() {
                  recurrente = value!;
                });
              },
            ),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: enregistrerTransaction,
                child: Text(
                  widget.transaction == null ? 'Ajouter' : 'Enregistrer',
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
