# Architecture — Ahoe V1

Pile confirmée : **Flutter + Supabase + Riverpod + go_router**.
Toute dépendance absente de ce fichier se propose à Rahim avant d'être ajoutée.

## Principes

1. **Organisation par fonctionnalité** : tout ce qui concerne une fonctionnalité vit dans son dossier.
2. **Trois couches par fonctionnalité** : `data` (accès à Supabase), `domain` (modèles et règles), `presentation` (écrans, widgets, providers).
3. **Un seul modèle par entité** : une classe `freezed` dans `domain/models/`, avec sa conversion JSON. Pas de DTO en double.
4. **Les règles métier vivent dans `domain`**, sans Flutter ni Supabase. Elles sont testées en unitaire.
5. **Les écrans ne parlent jamais à Supabase** : écran → provider → repository → Supabase.

## Arborescence

```
lib/
  main.dart                    # Appelle bootstrap()
  app/
    bootstrap.dart             # Init Supabase, Firebase (push), logger, erreurs globales
    app.dart                   # MaterialApp.router, thème, l10n
    router.dart                # Toutes les routes go_router + redirections
  core/
    theme/                     # AppColors, AppTextStyles, AppSpacing, AppRadius, AppSizes, AppIcons, app_theme.dart
    widgets/                   # Composants génériques (liste dans design-system.md)
    utils/                     # money_format.dart, phone_format.dart, relative_date.dart, image_compress.dart
    errors/                    # AppFailure et sa conversion depuis les exceptions
    supabase/                  # supabase_provider.dart (client unique), table_names.dart
    connectivity/              # Provider d'état du réseau
  features/
    auth/                      # A2, A3, A5, A9 (Google, numéro vérifié, session)
    onboarding/                # A1, A6 à A8
    districts/                 # Liste des quartiers (cache)
    listings/                  # Modèle Listing partagé, ListingCard, ConditionsBlock, règles (total, statuts)
    search/                    # B1 à B7
    listing_detail/            # C1, C2, C4, C5, C9
    contact/                   # C3, C6, demandes de contact
    reports/                   # C7, C8
    favorites/                 # D1, D2
    publish/                   # E0 à E10
    my_listings/               # F1 à F8, F10
    notifications/             # F9, push
    profile/                   # D3 à D9, F11
    safety/                    # C10
  l10n/
    app_fr.arb
supabase/
  migrations/                  # SQL versionné : tables, index, RLS, fonctions, tâches planifiées
  functions/                   # Edge Functions (push, tâches)
  seed.sql                     # Quartiers et données de test
test/                          # Miroir de lib/
env/
  dev.example.json             # Modèle des variables, le vrai fichier n'est jamais commité
```

Dans chaque fonctionnalité :

```
features/publish/
  data/
    publish_repository.dart          # Appels Supabase (tables, storage)
  domain/
    models/listing_draft.dart        # freezed + JSON
    entry_total.dart                 # Règle métier pure
  presentation/
    providers/publish_draft_provider.dart
    screens/publish_conditions_screen.dart
    widgets/entry_total_card.dart
```

Une fonctionnalité peut importer `core/` et le `domain` de `listings/`. Elle n'importe jamais la `presentation` d'une autre fonctionnalité : un widget partagé par plusieurs fonctionnalités monte dans `core/widgets/` ou `listings/presentation/widgets/`.

## Dépendances

Versions vues sur pub.dev le 24 décembre 2026. Flutter 3.47.0 (Dart 3.13) minimum, à cause de `freezed` 4.

| Paquet | Version | Rôle |
| --- | --- | --- |
| `supabase_flutter` | ^2.18.5 | Auth, base, stockage, temps réel |
| `flutter_riverpod` | ^3.5.0 | Gestion d'état |
| `go_router` | ^18.2.1 | Navigation |
| `freezed` (dev) | ^4.0.3 | Modèles immuables |
| `freezed_annotation` | ^3.1.0 | Annotations de `freezed` (3.1.0 exigée par `freezed` 4.0.3) |
| `json_serializable` (dev) | ^6.15.2 | Conversion JSON |
| `json_annotation` | ^4.12.0 | Annotations JSON |
| `build_runner` (dev) | ^2.17.2 | Génération de code |
| `google_sign_in` | ^7.2.0 | Connexion Google |
| `phone_numbers_parser` | ^9.0.28 | Validation des numéros +228 |
| `flutter_svg` | ^2.6.0 | Icônes SVG (`AppIcon`) |
| `cached_network_image` | ^4.1.2 | Photos en cache |
| `image_picker` | ^1.2.4 | Galerie et appareil photo |
| `flutter_image_compress` | ^2.5.1 | Compression WebP avant envoi |
| `flutter_map` | ^8.4.0 | Carte (fiche et publication) |
| `latlong2` | ^0.10.1 | Coordonnées pour flutter_map |
| `geolocator` | ^14.2.0 | Position actuelle |
| `url_launcher` | ^6.3.3 | Appel et WhatsApp |
| `share_plus` | ^13.3.1 | Partager une annonce |
| `connectivity_plus` | ^7.3.1 | Détection hors connexion (7.3.2 est en conflit avec `geolocator` 14.2.0) |
| `shared_preferences` | ^2.5.6 | Favoris et dernières annonces en cache, brouillon local |
| `firebase_core` | ^5.3.0 | Base de Firebase |
| `firebase_messaging` | ^17.2.0 | Notifications push |
| `flutter_local_notifications` | ^22.3.3 | Notifications au premier plan |
| `skeletonizer` | ^3.0.0 | Squelettes de chargement |
| `intl` + `flutter_localizations` | ^0.20.3 / SDK | Textes, dates, nombres |
| `sentry_flutter` | ^10.2.0 | Suivi des erreurs (étape 8) |
| `flutter_lints` (dev) | ^6.0.0 | Règles d'analyse |

## Riverpod

- Providers écrits à la main (`Provider`, `NotifierProvider`, `AsyncNotifierProvider`), **sans génération de code**, pour limiter la magie. À revoir avec Rahim si les providers deviennent nombreux.
- Un repository = un `Provider` qui reçoit le client Supabase.
- Un écran de données = un `AsyncNotifier` qui expose un `AsyncValue`. L'écran gère les 4 états avec les composants communs (`SkeletonList`, `EmptyState`, `ErrorState`, `OfflineBanner`).
- Les formulaires multi-étapes (publication) = un `Notifier` qui tient le brouillon et l'enregistre à chaque étape.
- Pas de `ref.read` dans un `build`. Pas de logique métier dans un provider : il appelle le `domain`.
- Les providers liés à une session (favoris, mes annonces) se réinitialisent à la déconnexion.

## go_router

- Toutes les routes dans `app/router.dart`, avec les chemins de `docs/ecrans.md`.
- Les onglets du bas utilisent `StatefulShellRoute.indexedStack` (Accueil, Favoris, Publier ou Mes annonces, Profil).
- Redirections : premier lancement vers `/welcome` ; routes de publication, de contact et de l'espace publieur vers l'authentification si l'utilisateur n'est pas vérifié, avec retour à la route d'origine.
- Les feuilles du bas ne sont pas des routes, sauf si un lien de notification doit les ouvrir.
- Liens profonds : `/listing/:id` (partage WhatsApp), `/my-listings/:id/confirm` et `/feedback/:requestId` (notifications).

## Supabase

### Authentification

- Connexion : Google seulement, avec `google_sign_in` puis `signInWithIdToken`.
- Le numéro est vérifié au premier contact ou à la première publication, sans SMS et sans appel vocal. L'utilisateur envoie à Ahoe un message WhatsApp déjà écrit :
  1. une Edge Function crée un code à usage unique, valable 10 minutes, lié au compte et au numéro saisi ;
  2. l'app ouvre WhatsApp avec le message, qui contient le nom Ahoe et le code ;
  3. l'API WhatsApp de Meta (Cloud API) transmet le message et le numéro de l'expéditeur à une deuxième Edge Function ;
  4. cette fonction contrôle la signature de Meta, le code et le numéro, puis renseigne `phone` et `phoneVerifiedAt`.
- Si l'utilisateur cache son numéro sur WhatsApp, Meta ne le transmet pas. La fonction lui répond avec le bouton de partage du numéro prévu par l'API.
- Meta ne facture pas les messages reçus. Ne jamais envoyer de message payant (modèle) depuis Ahoe sans l'accord de Rahim.
- Le numéro WhatsApp d'Ahoe ne doit pas déjà être utilisé dans l'application WhatsApp.
- Secours si le branchement à Meta est bloqué : l'équipe vérifie les premiers publieurs à la main, avec le même message.
- La table des codes en attente se propose à Rahim avant d'être créée.
- Le profil utilisateur vit dans une table `profiles` liée à `auth.users`.

### Base de données

- Tables et champs : `docs/modele-de-donnees.md`, en `snake_case` côté base.
- Toute modification passe par un fichier de `supabase/migrations/`, jamais par le tableau de bord.
- **Row Level Security activée sur toutes les tables.** Les règles de `modele-de-donnees.md` (données privées) sont appliquées par des politiques RLS, pas seulement par l'app.
- Le numéro du publieur, le repère et la position exacte passent par une fonction SQL `reveal_contact(listing_id)` qui crée la demande de contact et renvoie ces champs. Ils ne sont jamais lisibles directement.
- `entry_total` est une colonne générée par la base. Le même calcul existe dans `listings/domain/entry_total.dart` pour l'aperçu en direct de l'écran E4 ; les deux sont couverts par un test avec les mêmes cas.
- Recherche : une fonction SQL `search_listings(filtres, page)` pour combiner les filtres et paginer.

### Stockage des photos

- Bucket `listing-photos`. Chemin : `{listing_id}/{photo_id}.webp`.
- Compression côté app avant envoi (WebP, environ 200 Ko, largeur maximale 1600 px) et miniature (400 px).
- Envoi photo par photo, avec reprise si la connexion tombe (écran E9).

### Tâches planifiées

Avec `pg_cron` et des Edge Functions :

- toutes les heures : passer en `to_confirm` les annonces non confirmées depuis 15 jours, passer en `hidden` celles restées 7 jours en `to_confirm` ;
- toutes les heures : envoyer « Avez-vous visité ? » pour les demandes de plus de 48 h ;
- à chaque signalement : suspendre l'annonce à partir de 3 signalements ouverts (déclencheur SQL).

### Notifications push

Firebase Cloud Messaging pour l'envoi. Une Edge Function reçoit les événements (nouvelle demande, statut changé…) et envoie la notification avec la route à ouvrir dans les données.

## Environnements et secrets

- Deux projets Supabase : `dev` et `prod`.
- Variables passées par `--dart-define-from-file=env/dev.json` (URL Supabase, clé publique `anon`).
- Aucune clé secrète (`service_role`, clés de l'API WhatsApp) dans l'app ni dans Git : elles restent dans Supabase.

## Gestion des erreurs

- Les repositories transforment les exceptions (réseau, Supabase, auth) en `AppFailure` (classe scellée : `network`, `unauthorized`, `notFound`, `validation`, `unknown`).
- Les écrans affichent un message traduit par type d'erreur, jamais le message brut.
- Les erreurs inattendues remontent au logger, puis à Sentry à l'étape 8.

## Hors connexion

- Images : `cached_network_image`.
- Favoris et 20 dernières annonces vues : copie locale dans `shared_preferences` (JSON), affichée quand le réseau manque (B6).
- Brouillon de publication : enregistré localement à chaque étape et sur Supabase dès que possible.
- Toute action d'écriture hors connexion est refusée avec un message clair, sauf le brouillon.
