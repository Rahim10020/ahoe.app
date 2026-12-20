# Ahoe — instructions pour Claude Code

Ahoe est une application mobile Flutter pour trouver et publier des logements en location à Lomé (Togo).
Elle montre le vrai coût d'entrée d'un logement (loyer, avance, caution, frais d'agent) et réduit les fausses annonces.

## À lire avant toute tâche

| Fichier | Quand le lire |
| --- | --- |
| `docs/produit.md` | Toujours. Vision, périmètre V1, règles métier. |
| `docs/ecrans.md` | Avant de créer ou modifier un écran. Chaque écran a un identifiant (A1, C1, E4…). |
| `docs/design-system.md` | Avant d'écrire un widget. Liste des composants existants et des tokens. |
| `docs/architecture.md` | Avant de créer un fichier, un provider, une route ou un accès aux données. |
| `docs/conventions.md` | Toujours. Règles de code, taille des fichiers, commentaires. |
| `docs/modele-de-donnees.md` | Avant de toucher aux modèles, aux tables ou aux requêtes. |
| `docs/feuille-de-route.md` | Pour savoir quelle étape est en cours et ce qui est hors sujet. |
| `docs/maquette/` | Captures PNG des écrans, nommées par identifiant (`C1-fiche-logement.png`). |

## Règles non négociables

1. **Demande avant de décider.** Toute décision qui n'est pas écrite dans `docs/` (nouveau paquet, nouvelle table, changement de navigation, choix d'architecture) se propose d'abord avec les options et ta recommandation. Tu n'implémentes qu'après accord.
2. **Planifie avant de coder.** Pour toute tâche de plus d'un fichier : liste les fichiers que tu vas créer ou modifier, les composants réutilisés, et attends le feu vert.
3. **La maquette fait foi.** Reproduis l'écran tel que dessiné dans `docs/maquette/` et décrit dans `docs/ecrans.md`. Si quelque chose manque ou se contredit, demande au lieu d'inventer.
4. **Aucun doublon.** Avant de créer un widget, une fonction ou un modèle, cherche s'il existe déjà (`lib/core/widgets/`, `lib/core/`, la feature concernée). Si un besoin ressemble à un composant existant à 80 %, étends le composant au lieu d'en créer un autre.
5. **Petits fichiers.** 200 lignes maximum par fichier, 40 lignes maximum par méthode `build`. Au-delà, découpe.
6. **Pas de valeurs en dur.** Couleurs, tailles, espacements, rayons et textes passent par les tokens (`AppColors`, `AppSpacing`, `AppTextStyles`…) et les fichiers de traduction.
7. **Commentaires rares et utiles.** On commente le *pourquoi*, jamais le *quoi*. Voir `docs/conventions.md`.
8. **Périmètre V1 seulement.** Pas de vente, pas de locaux commerciaux, pas de messagerie interne, pas de paiement. Si une tâche y mène, signale-le.
9. **Ne touche pas** aux fichiers `docs/`, à `pubspec.yaml` ni à `analysis_options.yaml` sans le demander.

## Façon de travailler

- Une tâche = une étape de `docs/feuille-de-route.md` ou une partie d'étape. Ne déborde pas sur la suivante.
- Termine chaque tâche par : `dart format .`, `flutter analyze` sans avertissement, et les tests concernés au vert.
- Résume à la fin : fichiers créés, fichiers modifiés, composants réutilisés, points à vérifier par Rahim.
- Commits courts au format `type(portée): description` (voir `docs/conventions.md`). Ne pousse rien sans accord.

## Commandes

```bash
flutter pub get
dart run build_runner build --delete-conflicting-outputs
dart format .
flutter analyze
flutter test
flutter run
```

## Langue

- Code, noms de fichiers, classes, variables et commits : **anglais**.
- Textes affichés à l'utilisateur : **français**, dans `lib/l10n/app_fr.arb`, jamais en dur dans les widgets.
- Commentaires : français ou anglais, mais un seul choix dans tout le projet (anglais par défaut).
