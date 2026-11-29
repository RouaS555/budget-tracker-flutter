
import 'package:flutter/material.dart';

class Categorie {
  String id;
  String nom;
  IconData icone;
  Color couleur;
  double budgetMensuel;

  Categorie({
    required this.id,
    required this.nom,
    required this.icone,
    required this.couleur,
    required this.budgetMensuel,
  });
}