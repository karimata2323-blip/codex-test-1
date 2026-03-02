# Tontine Pro (Flutter)

Application Flutter de gestion de tontines avec stockage local SQLite.

## Fonctionnalités
- Ajout de membres.
- Enregistrement des cotisations.
- Gestion des entrées d'argent (don, apport).
- Gestion des sorties d'argent (dépense, retrait).
- Tableau de bord avec solde et récapitulatif financier.

## Architecture
- `lib/core` : thème et éléments transverses.
- `lib/data` : modèles + base locale + repository.
- `lib/features` : écrans et contrôleurs.
- `lib/shared` : widgets réutilisables.

## Lancement
```bash
flutter pub get
flutter run
```

## Vérifications
```bash
flutter analyze
flutter test
```
