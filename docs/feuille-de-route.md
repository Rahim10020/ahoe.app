# Feuille de route — Ahoe V1

On construit dans cet ordre : d'abord ce qui permet de **publier**, parce qu'une app sans annonces ne sert à rien.
Chaque étape se termine par une démo sur un vrai téléphone Android avant de passer à la suivante.
Claude Code ne travaille que sur l'étape en cours (marquée ✱).

| Étape | Contenu | Terminé quand |
| --- | --- | --- |
| ✱ 0. Socle | Projet Flutter, `analysis_options.yaml`, thème et tokens, `l10n`, routeur, structure de dossiers, environnement backend, CI d'analyse et de tests | L'app démarre sur un écran vide stylé, `flutter analyze` et `flutter test` passent |
| 1. Composants de base | `AppButton`, `AppTextField`, `PhoneField`, `AppChip`, `OptionTile`, `MenuTile`, `AppBottomSheet`, `InfoBanner`, `StatusTag`, `MoneyText`, `AppNetworkImage`, `EmptyState`, `ErrorState`, `SkeletonList`, `AppBottomNav` | Une page de démo interne affiche chaque composant dans ses variantes, avec un test de widget chacun |
| 2. Compte | A1 à A9, D3 à D9 | Connexion Google, numéro vérifié par WhatsApp, profil, profil agent, suppression du compte |
| 3. Publication | E0 à E10, quartiers, photos compressées, brouillon | Un publieur crée une annonce complète en moins de 2 minutes, même avec une coupure réseau |
| 4. Espace publieur | F1 à F11 (sauf notifications push) | Statuts, louée, remise en location, demandes reçues visibles |
| 5. Recherche et fiche | B1 à B7, C1, C2, C4, C5, C9 | Recherche avec tous les filtres, fiche complète, favoris (D1, D2) hors connexion |
| 6. Contact et confiance | C3, C6, C7, C8, C10, demandes de contact | Contact par appel et WhatsApp, demande créée, retour après visite, signalement et suspension automatique |
| 7. Notifications et tâches planifiées | F9, push, confirmation tous les 15 jours, masquage après 7 jours, retour à 48 h, baisse de prix | Chaque notification mène au bon écran |
| 8. Préparation du lancement | Suivi des erreurs, mesures produit, textes relus, icône et écran de démarrage, publication Play Store en test fermé | Les premiers publieurs utilisent l'app en test fermé |

## Hors feuille de route V1

Messagerie interne, paiement Mobile Money, mise en avant payante, vente et locaux commerciaux, carte comme mode de recherche, version iOS publiée (le code reste compatible), outil d'administration dans l'app.

## Décisions encore ouvertes

Décidé le 20 décembre 2026 : Supabase, Riverpod, go_router (voir `architecture.md`).
Décidé le 24 décembre 2026 : connexion Google, puis numéro vérifié par un message WhatsApp envoyé à Ahoe. Aucun service payant.

| Décision | Bloque l'étape |
| --- | --- |
| Couleurs et police de marque (depuis le logo) | 0 |
| Branchement à l'API WhatsApp de Meta : à tester, notamment si la vérification d'entreprise est exigée pour recevoir des messages | 2 |
| Nouvelles captures de A2, A3, A5 et A9 | 2 |
| Caution au-delà de 3 mois : bloquer ou avertir (E5) | 3 |
| Fournisseur de tuiles pour la carte | 3 |
| Valeurs par défaut des frais d'agent (selon les entretiens) | 3 |
| Outil de vérification des annonces pour l'équipe | 4 |
