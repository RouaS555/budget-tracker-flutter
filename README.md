# Budget Tracker

## Présentation du projet

Budget Tracker est une application mobile développée avec **Flutter et Dart** dans le cadre d'un projet académique.

Elle permet aux utilisateurs de gérer leur budget personnel en suivant leurs revenus, leurs dépenses et leurs budgets mensuels par catégorie.

## Fonctionnalités principales

- **Tableau de bord :** affichage du solde, des revenus et des dépenses du mois.
- **Gestion des transactions :** ajout, modification et suppression des revenus et des dépenses.
- **Historique :** consultation de toutes les transactions.
- **Recherche et filtres :** recherche par titre et filtrage par type ou catégorie.
- **Gestion des catégories :** consultation des catégories et modification de leurs budgets mensuels.
- **Suivi du budget :** affichage de la progression des dépenses par catégorie.
- **Alertes budgétaires :** avertissement visuel lorsque le budget approche de sa limite ou la dépasse.
- **Transactions importantes :** possibilité de marquer une transaction comme importante par un appui prolongé.

## Catégories prédéfinies

L'application propose huit catégories :

1. Alimentation
2. Transport
3. Logement
4. Loisirs
5. Santé
6. Études
7. Salaire
8. Autre

## Technologies utilisées

- **Flutter :** développement de l'application mobile.
- **Dart :** langage de programmation.
- **Material Design :** composants et interface utilisateur.
- **Git et GitHub :** gestion et partage du code source.

## Structure du projet

```text
lib/
├── main.dart
├── models/
│   ├── transaction.dart
│   ├── categorie.dart
│   └── resume_mensuel.dart
├── screens/
│   ├── ecran_accueil.dart
│   ├── ecran_transactions.dart
│   ├── ecran_formulaire_transaction.dart
│   └── ecran_categories.dart
└── widgets/
    ├── carte_solde.dart
    ├── ligne_transaction.dart
    ├── fiche_transaction.dart
    ├── barre_progression_budget.dart
    ├── carte_categorie.dart
    └── barre_filtres.dart
```

## Installation et lancement

### Prérequis

- Flutter SDK installé.
- Dart SDK.
- Visual Studio Code ou Android Studio.

### Étapes

1. Cloner le dépôt :

```bash
git clone https://github.com/RouaS555/budget-tracker-flutter.git
```

2. Accéder au dossier du projet :

```bash
cd budget-tracker-flutter
```

3. Installer les dépendances :

```bash
flutter pub get
```

4. Lancer l'application :

```bash
flutter run
```

## Gestion des données

Les transactions sont gérées en mémoire pendant l'exécution de l'application. Elles ne sont pas conservées après la fermeture de l'application.

## Objectif pédagogique

Ce projet permet de mettre en pratique les concepts de Flutter, notamment la création de plusieurs écrans, l'utilisation de widgets, la gestion des événements, la mise à jour réactive de l'interface et la navigation entre les écrans.

---

**Projet académique – Budget Tracker**