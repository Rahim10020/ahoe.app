# Écrans — Ahoe V1

Chaque écran a un identifiant qui correspond à la maquette Excalidraw et aux captures de `docs/maquette/`.
Les noms de composants (`ListingCard`, `ConditionsBlock`…) renvoient à `docs/design-system.md`.

Navigation du bas (4 onglets) : **Accueil** · **Favoris** · **Publier** (devient **Mes annonces** dès la première annonce) · **Profil**.

---

## A. Onboarding et compte

| ID | Écran | Route | Contenu et comportement |
| --- | --- | --- | --- |
| A1 | Bienvenue | `/welcome` | Logo, accroche « Trouvez votre chez-vous à Lomé », 2 illustrations. Boutons « Découvrir les logements » (vers B1 sans compte) et « Me connecter / Créer un compte » (vers A2). Affiché seulement au premier lancement. |
| A2 | Numéro de téléphone | `/auth/phone` | Champ téléphone avec préfixe +228, bouton « Recevoir le code », séparateur « ou », bouton Google. Mention des conditions d'utilisation en bas. |
| A3 | Code de vérification | `/auth/code` | 6 cases, remplissage automatique sur Android, compte à rebours de renvoi (0:45), lien « Modifier le numéro », lien « Confirmer autrement » (A4). |
| A4 | Confirmer autrement | feuille sur A3 | Feuille du bas : par WhatsApp, par appel vocal, renvoyer un SMS (avec compte à rebours). |
| A5 | Code incorrect | état de A3 | Cases en rouge, « Code incorrect. Il vous reste 2 essais. » Après 3 essais : blocage 10 min. |
| A6 | Votre objectif | `/onboarding/goal` | 3 choix : je cherche un logement, je loue mon logement, je suis agent immobilier. Modifiable plus tard. |
| A7 | Votre profil | `/onboarding/profile` | Photo facultative, nom complet (obligatoire), quartier (liste). Bouton « Terminer ». |
| A8 | Profil agent | `/onboarding/agent` | Seulement si rôle Agent : nom affiché, agence (facultatif), zones de travail, frais habituels (puces), frais de visite (puces). |
| A9 | Compte demandé au contact | feuille sur C1 | Feuille « Connectez-vous pour contacter » avec champ téléphone et Google. Après le code, retour sur la fiche et ouverture de C3. |

## B. Recherche

| ID | Écran | Route | Contenu et comportement |
| --- | --- | --- | --- |
| B1 | Accueil | `/` | Barre « Ahoe » + cloche. Champ de recherche. Rangée de filtres (icône filtres, Budget, Type, Quartier). Sections : « Mis à jour récemment » (2 `ListingCard.compact`), « Par budget » (3 tuiles), « Près de [quartier] » (si quartier connu), « Par quartier » (6 tuiles avec nombre de logements). |
| B2 | Résultats | `/search` | Champ de recherche + rangée de filtres avec pastille du nombre de filtres actifs. Ligne « 124 logements · moins de 30 000 FCFA » et « Trier ». Liste de `ListingCard` pleine largeur. Pagination infinie. |
| B3 | Filtres | feuille plein écran | Loyer min/max, budget total à l'entrée, type (puces), quartiers (puces + « Ajouter »), chambres minimum (stepper), commodités (cases), publié par (tous, propriétaires, agents). Bouton « Voir N logements » (compte mis à jour en direct), lien « Effacer ». |
| B4 | Choisir des quartiers | `/search/districts` | Recherche, liste à cocher des quartiers, compteur « 2 sélectionnés », bouton « Valider ». |
| B5 | Aucun résultat | état de B2 | Icône, message, 2 suggestions en boutons (monter le budget, ajouter des quartiers voisins), « Modifier les filtres ». |
| B6 | Hors connexion | état de B1 | Bandeau orange « Pas de connexion… », favoris et dernières annonces en cache. |
| B7 | Chargement | état de B1/B2 | Squelettes gris à la place des cartes. |

## C. Fiche logement, contact et confiance

| ID | Écran | Route | Contenu et comportement |
| --- | --- | --- | --- |
| C1 | Fiche logement | `/listing/:id` | Galerie (compteur 1/8, retour, favori, partager, menu). Prix + « / mois » + « Mis à jour il y a 2 j ». Titre type · quartier, repère (masqué avant contact : afficher seulement le quartier), date de disponibilité. `ConditionsBlock`. Ligne sur la caution maximale. Section « Le logement » et « Eau, électricité, accès » en `FeatureGrid`. Description (3 lignes + « Lire la suite »). Carte avec zone approximative. `PublisherCard`. Bandeau « Ne payez rien avant d'avoir visité ». Lien « Signaler cette annonce ». Numéro d'annonce et nombre de vues. Barre fixe en bas : prix, total à l'entrée, boutons Appeler et WhatsApp. |
| C2 | Fiche d'un agent | même route | Comme C1, avec badge Agent sur la photo, ligne « Frais d'agent (votre part) » dans `ConditionsBlock`, bandeau d'information sur les frais, `PublisherCard` avec agence. |
| C3 | Contacter le publieur | feuille sur C1 | Nom + « numéro vérifié », numéro avec « Copier », boutons Appeler et « Écrire sur WhatsApp ». Message pré-rempli : « Bonjour, je vous contacte depuis Ahoe pour la [type] à [quartier] ([référence]). Est-elle toujours libre ? ». Rappel « Ne versez aucune avance avant la visite ». L'ouverture crée une demande. |
| C4 | Toutes les photos | `/listing/:id/photos` | Grille légendée par pièce (première photo en grand). |
| C5 | Photo plein écran | `/listing/:id/photos/:index` | Fond noir, « 4 / 8 · Douche », zoom et balayage. |
| C6 | Retour après contact | `/feedback/:requestId` | Ouvert depuis une notification 48 h après le contact. 5 choix (conforme, différent, déjà loué, argent demandé avant, pas encore). « Argent demandé » mène à C7. |
| C7 | Signaler l'annonce | `/listing/:id/report` | 6 motifs (radio), détails facultatifs, « Envoyer le signalement ». |
| C8 | Signalement envoyé | après C7 | Confirmation, délai de 48 h, conseil de garder ses reçus. |
| C9 | Annonce plus disponible | même route que C1 | Photo grisée avec « Loué », titre, logements similaires. Pour les annonces louées, masquées ou suspendues. |
| C10 | Conseils de sécurité | `/safety` | 5 règles numérotées (visiter avant de payer, contrat écrit, caution 3 mois max, reçu, méfiance face à l'urgence). |

## D. Favoris et profil

| ID | Écran | Route | Contenu et comportement |
| --- | --- | --- | --- |
| D1 | Favoris | `/favorites` | Grille de `ListingCard.compact`. Favori loué : grisé avec « Loué ». Baisse de prix : étiquette verte. Lisible hors connexion. |
| D2 | Favoris vides | état de D1 | Cœur, message, bouton « Explorer les logements ». |
| D3 | Profil | `/profile` | Avatar, nom, rôle, numéro vérifié. Menu : mes demandes (compteur), mettre un logement en location, informations personnelles, sécurité et confidentialité, conseils, à propos, aide. Se déconnecter. |
| D4 | Profil incomplet | état de D3 | Bandeau bleu + bouton « Compléter mon profil » quand le nom ou le quartier manque. |
| D5 | Profil sans compte | état de D3 | « Vous n'êtes pas connecté », bouton de connexion, menu réduit. |
| D6 | Mes demandes | `/profile/requests` | Liste des annonces contactées : prix, type, quartier, date, état (« Avez-vous visité ? », en attente, déjà loué). |
| D7 | Informations personnelles | `/profile/edit` | Photo, nom, téléphone (changer = nouveau code), quartier, objectif (puces). Boutons Annuler / Enregistrer visibles seulement après une modification. |
| D8 | Sécurité et confidentialité | `/profile/security` | Interrupteurs : numéro visible seulement aux utilisateurs vérifiés, demandes par WhatsApp. Changer de numéro, utilisateurs bloqués, télécharger mes données, supprimer mon compte. |
| D9 | Supprimer le compte | modale sur D8 | Texte : annonces, favoris et demandes supprimés d'Ahoe. Bouton rouge « Supprimer mon compte » et « Annuler ». |

## E. Publication

Barre d'étapes commune (`StepHeader`) : croix pour quitter, « Étape n sur 5 », « Brouillon enregistré », barre de progression. Le brouillon est enregistré à chaque étape.

| ID | Écran | Route | Contenu et comportement |
| --- | --- | --- | --- |
| E0 | Publier (première fois) | `/publish` | Illustration, « Mettez votre logement en location », 3 choses à préparer, « Commencer ». Si brouillon existant : E10. |
| E1 | Type et lieu | `/publish/1` | Type (puces), quartier (liste), repère (obligatoire, aide « visible après le contact »), point sur la carte (facultatif). |
| E2 | Photos | `/publish/2` | Photo principale + grille, légende de pièce, suppression, réorganisation par appui long, ajout (galerie ou appareil). 3 minimum, 10 maximum. |
| E3 | Le logement | `/publish/3` | Chambres (stepper, aide), douche et WC (intérieur / cour), type de cour, foyers dans la cour, eau (puces multiples), électricité (puces multiples), accès (puces), distance du goudron, autres (puces). |
| E4 | Conditions | `/publish/4` | Loyer, mois d'avance, mois de caution, frais d'agent (si agent), date de disponibilité, encadré « Total à verser à l'entrée » calculé en direct. |
| E5 | Caution au-delà de la loi | état de E4 | Bandeau orange sur le décret, bouton « Mettre la caution à 3 mois ». Publication bloquée (voir décision dans `produit.md`). |
| E6 | Description | `/publish/5` | Champ libre (1000 caractères), « Aide à la rédaction » (IA, plus tard), idées à mentionner. Facultatif. |
| E7 | Récapitulatif | `/publish/review` | 5 blocs avec « Modifier », case « Je suis le propriétaire ou j'ai son accord », mention de la vérification, « Publier ». |
| E8 | Annonce envoyée | `/publish/done` | Confirmation, « Partager sur WhatsApp », « Voir mes annonces », « Publier une autre annonce ». |
| E9 | Envoi interrompu | état de E2/E7 | Bandeau « Connexion perdue. 2 photos sur 4 envoyées », reprise automatique, « Réessayer maintenant ». |
| E10 | Reprendre un brouillon | feuille sur E0 | « Reprendre », « Commencer une nouvelle annonce », « Supprimer le brouillon ». |

## F. Espace publieur

| ID | Écran | Route | Contenu et comportement |
| --- | --- | --- | --- |
| F1 | Mes annonces | `/my-listings` | 2 chiffres (demandes cette semaine, annonces en ligne), encadré « 1 annonce à confirmer », onglets En ligne / À confirmer / Louées / Brouillons, `OwnerListingTile`, bouton flottant « + ». |
| F2 | Onglet Louées | même route | Annonce louée avec « Remettre en location » ; brouillon avec « Continuer la publication ». |
| F3 | Demandes reçues | `/my-listings/requests` | Nom, numéro vérifié, date, annonce concernée, boutons Appeler et WhatsApp. Étiquette « Nouveau ». |
| F4 | Gérer une annonce | `/my-listings/:id` | Photo, statut, date de prochaine confirmation, 3 chiffres (demandes, vues, favoris), actions : modifier, marquer comme louée, mettre en pause, voir les demandes, supprimer. |
| F5 | Modifier l'annonce | `/my-listings/:id/edit` | 5 blocs ouvrant les écrans de publication. Bandeau : certaines modifications renvoient en vérification. |
| F6 | Marquer comme louée | feuille sur F4 | « Avez-vous trouvé votre locataire grâce à Ahoe ? » (3 choix). Les chercheurs qui ont contacté sont prévenus. |
| F7 | Remettre en location | feuille sur F2 | Loyer, date de disponibilité, ajout de photos récentes, « Remettre en ligne ». |
| F8 | Toujours libre ? | `/my-listings/:id/confirm` | Ouvert depuis la notification des 15 jours. « Oui, toujours libre », « Non, elle est louée », « Mettre en pause ». |
| F9 | Notifications | `/notifications` | Liste avec point bleu pour les non lues. Chaque notification a une action (Voir, Répondre, Corriger). Types dans `modele-de-donnees.md`. |
| F10 | Annonce suspendue | état de F4 | Étiquette rouge, bandeau sur la raison, « Corriger les conditions », « Contester le signalement ». |
| F11 | Profil d'un publieur | état de D3 | Badge du rôle, menu avec « Mes annonces » et « Demandes reçues » en tête. |

---

## États communs à tous les écrans de données

Chaque écran qui charge des données gère 4 états avec les composants communs : chargement (`SkeletonList`), vide (`EmptyState`), erreur (`ErrorState` avec « Réessayer »), hors connexion (`OfflineBanner`).
