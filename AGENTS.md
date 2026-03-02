# AGENTS.md

## Objectif du dépôt
Ce dépôt contient une application Flutter de gestion de tontines avec stockage local.

## Règles de contribution
- Respecter une architecture en couches :
  - `lib/features` pour la présentation et la logique d'écran.
  - `lib/data` pour les modèles, repository et persistance.
  - `lib/core` pour le thème et les éléments transverses.
  - `lib/shared` pour les widgets réutilisables.
- Préférer des noms explicites en français métier (membre, cotisation, entrée, sortie).
- Toute nouvelle fonctionnalité doit inclure :
  1. modèle de données,
  2. accès repository,
  3. intégration UI.
- Pour la base locale, utiliser SQLite via `sqflite`.
- Garder une interface moderne (Material 3, cartes, espacement cohérent, couleurs lisibles).

## Vérification recommandée
- Exécuter les commandes Flutter habituelles (`flutter pub get`, `flutter analyze`, `flutter test`) quand l'environnement Flutter est disponible.
