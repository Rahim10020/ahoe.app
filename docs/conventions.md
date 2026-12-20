# Conventions de code — Ahoe

Le but : un code qu'on lit vite, sans doublon, en petits morceaux réutilisables.

## Taille et découpage

| Règle | Limite |
| --- | --- |
| Lignes par fichier | 200 maximum (fichiers générés exclus) |
| Lignes par méthode `build` | 40 maximum |
| Lignes par fonction ou méthode | 30 maximum |
| Classes publiques par fichier | 1 (plus ses petites classes privées) |
| Paramètres d'un constructeur de widget | 6 maximum ; au-delà, regrouper dans un objet |
| Imbrication de widgets dans un `build` | 4 niveaux avant d'extraire un widget |

Quand une limite est atteinte : extraire un widget dans son propre fichier, pas une méthode `_buildXxx()`.

## Pas de doublon

1. Avant d'écrire un widget, chercher dans `lib/core/widgets/` et dans la feature, et relire `docs/design-system.md`.
2. Avant d'écrire une fonction utilitaire (format de prix, de date, de téléphone), chercher dans `lib/core/utils/`.
3. Deux blocs de code qui se ressemblent à plus de 80 % deviennent un composant ou une fonction paramétrée.
4. Une logique métier (calcul du total à l'entrée, transitions de statut) n'existe qu'à un seul endroit, dans la couche `domain`.
5. Un nouveau composant générique s'ajoute aussi au tableau de `docs/design-system.md` (après accord de Rahim).

## Composants réutilisables

- Un widget reçoit des données simples et des callbacks ; il ne lit pas directement un provider, sauf les écrans.
- Les écrans (`*_screen.dart`) assemblent ; les widgets affichent.
- Constructeurs `const` dès que possible.
- Pas de `BuildContext` passé à la logique métier.
- Les variantes passent par des constructeurs nommés (`ListingCard.full`, `ListingCard.compact`), pas par des booléens multiples.

## Nommage

| Élément | Style | Exemple |
| --- | --- | --- |
| Fichiers et dossiers | `snake_case` | `listing_card.dart` |
| Classes, enums, extensions | `PascalCase` | `ListingStatus` |
| Variables, fonctions, paramètres | `camelCase` | `entryTotal` |
| Constantes | `camelCase` | `maxDepositMonths` |
| Écrans | suffixe `Screen` | `ListingDetailScreen` |
| Feuilles du bas | suffixe `Sheet` | `ContactSheet` |
| Booléens | `is`, `has`, `can` | `isVerified` |

Noms en anglais, explicites, sans abréviation (`listing`, pas `lst`). Le vocabulaire métier suit `docs/modele-de-donnees.md`.

## Commentaires

- On commente le **pourquoi** : une règle métier, une contrainte, un choix non évident.
- On ne commente jamais ce que le code dit déjà.
- Une ligne suffit le plus souvent. Pas de bloc de commentaire en tête de fichier.
- Documentation `///` seulement sur les composants de `lib/core/` et les classes du `domain` : une phrase sur le rôle, une ligne d'exemple si utile.
- Pas de code commenté laissé dans le projet. Pas de `TODO` sans contexte : `// TODO(rahim): raison et étape de la feuille de route`.

Exemple attendu :

```dart
// The 2022 decree caps the deposit at 3 months of rent in Greater Lomé.
const maxDepositMonths = 3;
```

À éviter :

```dart
// Returns the total
int computeTotal() { ... }
```

## Qualité

- `flutter analyze` sans avertissement, avec les règles strictes de `analysis_options.yaml`.
- `dart format .` avant chaque commit.
- Aucun `print` : utiliser le logger du projet.
- Aucun `!` (null check) sans garantie évidente ; préférer un cas géré.
- Pas de `dynamic`. Pas de chaînes magiques pour les statuts : des `enum`.

## Tests

- Toute règle métier du `domain` a un test unitaire (total à l'entrée, plafond de caution, transitions de statut, format de prix et de téléphone).
- Chaque composant générique de `lib/core/widgets/` a un test de widget simple.
- Les écrans critiques (publication, contact) ont un test de widget du parcours principal.
- Les tests vivent dans `test/` en miroir de `lib/`.

## Commits

Format : `type(portée): description courte au présent`

Types : `feat`, `fix`, `refactor`, `test`, `docs`, `chore`, `style`.
Exemple : `feat(publish): add conditions step with entry total`.

Un commit = un changement cohérent. Pas de commit qui mélange une fonctionnalité et un refactor.
