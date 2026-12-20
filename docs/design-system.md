# Design system — Ahoe

La maquette est en fil de fer : elle fixe la **structure**, pas les couleurs finales.
Les couleurs de marque viennent du logo (`assets/brand/`). Tout ce qui est marqué **à confirmer** attend Rahim.

## Tokens

Tous les tokens vivent dans `lib/core/theme/`. Aucun widget n'utilise de couleur, de taille ou d'espacement en dur.

### Couleurs (`AppColors`)

| Token                     | Valeur                | Usage                                                   |
| ------------------------- | --------------------- | ------------------------------------------------------- |
| `primary`                 | `#BC4749`             | Boutons principaux, onglet actif, liens d'action forts. |
| `onPrimary`               | `#FFFFFF`             | Texte sur `primary`.                                    |
| `ink`                     | `#1E1E1E`             | Texte principal, icônes.                                |
| `inkMuted`                | `#868E96`             | Texte secondaire, légendes, onglets inactifs.           |
| `border`                  | `#CED4DA`             | Bordures de champs et cartes.                           |
| `divider`                 | `#E9ECEF`             | Séparateurs.                                            |
| `surface`                 | `#FFFFFF`             | Fond des écrans.                                        |
| `surfaceMuted`            | `#F1F3F5`             | Fonds de photos absentes, squelettes, encadrés neutres. |
| `info` / `infoSoft`       | `#1971C2` / `#E7F5FF` | Total à l'entrée, liens, bandeaux d'information.        |
| `success` / `successSoft` | `#2F9E44` / `#EBFBEE` | Numéro vérifié, statut En ligne, baisse de prix.        |
| `warning` / `warningSoft` | `#F08C00` / `#FFF4E6` | Hors connexion, À confirmer, caution trop haute.        |
| `danger` / `dangerSoft`   | `#E03131` / `#FFF5F5` | Erreurs, Suspendue, suppression, signalement.           |
| `scrim`                   | `#1E1E1E` à 35 %      | Fond derrière les feuilles du bas et les modales.       |

Le total à l'entrée est toujours en `info`. C'est le repère visuel d'Ahoe : ne pas l'utiliser pour autre chose qu'un montant d'entrée ou un lien.

### Typographie (`AppTextStyles`)

Police : Inter, embarquée dans l'app, jamais téléchargée au lancement.

| Style        | Taille / graisse | Usage                                               |
| ------------ | ---------------- | --------------------------------------------------- |
| `display`    | 28 / semi-bold   | Titres d'écran (A2, E1…), prix de la fiche.         |
| `title`      | 22 / semi-bold   | Titres de feuilles, prix des cartes pleine largeur. |
| `section`    | 20 / semi-bold   | Titres de section (« Le logement »).                |
| `body`       | 16 / regular     | Texte courant, valeurs des champs.                  |
| `bodyStrong` | 16 / semi-bold   | Libellés de lignes, titres de cartes.               |
| `label`      | 15 / medium      | Libellés de champs, puces.                          |
| `caption`    | 13 / regular     | Aides, dates, compteurs. Jamais plus petit que 12.  |

### Espacements (`AppSpacing`)

`xs 4` · `sm 8` · `md 12` · `lg 16` · `xl 24` · `xxl 32`. Marge latérale des écrans : `xl` (24).

### Rayons et tailles (`AppRadius`, `AppSizes`)

- Rayons : `sm 8` (puces, étiquettes) · `md 12` (champs, boutons, cartes) · `lg 20` (feuilles du bas) · `full` (avatars, interrupteurs).
- Hauteur des boutons : 50. Hauteur des champs : 52. Zone tactile minimale : 48 × 48.
- Icônes : 24 par défaut, 18 dans les lignes d'information, 20 dans les bandeaux.

### Icônes

Jeu unique dans toute l'app : **Unicons Line** (IconScout, v4.3.1), trait d'environ 2 px, arrondi. La maquette montre des Heroicons : elle fixe l'emplacement et le sens des icônes, pas leur dessin.

- Fichiers SVG dans `assets/icons/`, licence dans `third_party/unicons/LICENSE`.
- Exceptions dessinées pour Ahoe dans le même style : `borehole`, `well`, `motorcycle`, `flag`, `shower`, et `heart-solid` (dérivée d'Unicons).
- Chaque icône est déclarée dans `AppIcons` (`lib/core/theme/app_icons.dart`), nommée selon son usage (`favorite`, pas `heart`).
- Affichage uniquement avec `AppIcon`, jamais `Icon(Icons.…)` ni `SvgPicture` directement dans un écran.

## Composants réutilisables

Composants génériques dans `lib/core/widgets/`, composants propres à une fonctionnalité dans `lib/features/<feature>/presentation/widgets/`.
Avant d'en créer un nouveau, vérifier cette liste.

### Génériques (`lib/core/widgets/`)

| Composant               | Variantes et paramètres clés                                                                                  | Écrans                          |
| ----------------------- | ------------------------------------------------------------------------------------------------------------- | ------------------------------- |
| `AppIcon`               | `asset` (constante `AppIcons`), `size`, `color`, `semanticLabel` ; suit l'`IconTheme` par défaut              | Partout                         |
| `AppButton`             | `primary`, `secondary` (contour), `danger`, `text` ; `icon`, `loading`, `expanded`                            | Partout                         |
| `AppTextField`          | `label`, `hint`, `helper`, `error`, `prefix` (texte ou icône), `suffix` (icône ou unité « FCFA »), `required` | A2, A7, B3, E1, E4, D7          |
| `PhoneField`            | Préfixe +228 fixe, format `90 12 34 56`                                                                       | A2, A9, D7                      |
| `OtpInput`              | 6 cases, état erreur, remplissage automatique                                                                 | A3, A5                          |
| `SelectField`           | Ouvre une liste ou une feuille du bas                                                                         | A7, E1, E4                      |
| `AppChip` / `ChipGroup` | Simple ou multiple, `icon`, `chevron`                                                                         | B1, B3, A8, E1, E3              |
| `FilterBar`             | Icône filtres avec pastille + puces Budget, Type, Quartier                                                    | B1, B2                          |
| `SegmentedChoice`       | 2 ou 3 options exclusives                                                                                     | E3                              |
| `CounterField`          | Libellé, aide, boutons − et +                                                                                 | B3, E3, E4                      |
| `OptionTile`            | Titre, sous-titre, icône ; fin : radio, case, chevron                                                         | A4, A6, C6, C7, F5, F6          |
| `MenuTile`              | Icône, libellé, valeur, chevron, `danger`                                                                     | D3, D8, F4, F11                 |
| `AppSwitchTile`         | Libellé + interrupteur                                                                                        | D8                              |
| `CheckTile`             | Libellé + case à cocher                                                                                       | B3, B4, E7                      |
| `AppBottomSheet`        | Poignée, titre, croix ; contenu libre                                                                         | A4, A9, C3, E10, F6, F7         |
| `AppDialog`             | Titre, texte, action principale et annulation                                                                 | D9                              |
| `InfoBanner`            | `info`, `success`, `warning`, `danger` ; icône + texte                                                        | B6, C1, C3, D4, E5, E9, F5, F10 |
| `StatusTag`             | Pastille de statut ou de rôle, couleurs selon le statut                                                       | B2, C1, F1, F4                  |
| `StepHeader`            | Croix, « Étape n sur N », « Brouillon enregistré », barre de progression                                      | E1 à E6                         |
| `BottomActionBar`       | Bouton principal seul, ou « Retour » + bouton principal                                                       | A6, A7, E1 à E7, C6             |
| `SectionHeader`         | Titre + lien « Voir tout » facultatif                                                                         | B1, C1                          |
| `AppNetworkImage`       | Cache, placeholder gris avec icône, erreur                                                                    | Partout                         |
| `EmptyState`            | Icône, titre, texte, action                                                                                   | B5, D2                          |
| `ErrorState`            | Message + « Réessayer »                                                                                       | Tous les écrans de données      |
| `OfflineBanner`         | Bandeau hors connexion                                                                                        | B6, E9                          |
| `SkeletonList`          | Squelettes pour cartes et lignes                                                                              | B7                              |
| `AppBottomNav`          | 4 onglets, libellé « Publier » ou « Mes annonces »                                                            | Écrans principaux               |
| `MoneyText`             | Formate un entier en `162 000 FCFA` ; style au choix                                                          | Partout où il y a un montant    |

### Propres aux annonces (`lib/features/listings/presentation/widgets/`)

| Composant            | Rôle                                                                                                                                                                                   | Écrans         |
| -------------------- | -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | -------------- |
| `ListingCard`        | Variante `full` (liste) et `compact` (grille) : photo, favori, badge rôle, prix, total à l'entrée, type · quartier, 2 étiquettes de commodités, date de mise à jour, état grisé (Loué) | B1, B2, C9, D1 |
| `ConditionsBlock`    | Loyer, avance, caution, frais d'agent, total à l'entrée                                                                                                                                | C1, C2         |
| `FeatureGrid`        | Grille 2 colonnes icône + libellé                                                                                                                                                      | C1             |
| `PublisherCard`      | Avatar, nom, rôle, numéro vérifié, ancienneté, nombre d'annonces, agence                                                                                                               | C1, C2         |
| `PhotoGallery`       | Carrousel avec compteur, plein écran                                                                                                                                                   | C1, C4, C5     |
| `StickyContactBar`   | Prix, total à l'entrée, Appeler, WhatsApp                                                                                                                                              | C1, C2         |
| `ApproximateMap`     | Carte avec zone floue ou point exact                                                                                                                                                   | C1, E1         |
| `EntryTotalCard`     | Encadré du total calculé en direct                                                                                                                                                     | E4             |
| `PhotoPickerGrid`    | Ajout, légende, suppression, réorganisation                                                                                                                                            | E2             |
| `OwnerListingTile`   | Photo, statut, prix, titre, chiffres, action                                                                                                                                           | F1, F2         |
| `ContactRequestTile` | Chercheur, date, annonce, Appeler, WhatsApp                                                                                                                                            | F3             |
| `NotificationTile`   | Icône, texte, date, action, point non lu                                                                                                                                               | F9             |

## Règles de rendu

- Les prix sont toujours suivis de « FCFA » et formatés par `MoneyText`.
- Les photos s'affichent avec `AppNetworkImage` et une taille demandée au serveur adaptée à l'écran (miniature en liste).
- Les feuilles du bas utilisent `AppBottomSheet`, jamais `showModalBottomSheet` brut dans un écran.
- Les textes viennent de `lib/l10n/app_fr.arb`.
- Accessibilité : contraste AA, `Semantics` sur les boutons-icônes (favori, partager, retour), tailles de texte système respectées.
