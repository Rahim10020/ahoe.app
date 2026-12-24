# Produit — Ahoe

## En une phrase

Ahoe aide les habitants de Lomé à trouver un logement en location en montrant, avant toute visite, ce qu'il faut vraiment payer pour entrer, et en rendant les annonces plus fiables.

## Le problème

- Le loyer affiché ne dit pas le coût réel : les bailleurs demandent souvent plusieurs mois d'avance, une caution, et des frais d'agent s'ajoutent.
- Beaucoup de logements passent par des démarcheurs. Les annonces sont souvent doublées, déjà louées ou trompeuses.
- Il n'y a pas d'adresses fiables : on se repère par quartier et par repère (« derrière la pharmacie… »).
- La connexion mobile est lente ou chère pour beaucoup d'utilisateurs.

## Pour qui

| Profil | Ce qu'il veut |
| --- | --- |
| Chercheur (étudiant, jeune travailleur, famille, nouvel arrivant) | Trouver vite un logement dans son budget, sans visite inutile ni arnaque. |
| Propriétaire | Louer vite à quelqu'un de sérieux, sans passer des heures au téléphone. |
| Agent (démarcheur, agence) | Publier ses logements et être contacté, en affichant ses frais. |

Un même compte peut chercher et publier. Le rôle Agent se choisit à l'inscription ou dans le profil.

## Périmètre de la V1

Dans la V1 :

- Location de logements d'habitation uniquement.
- Recherche par budget mensuel, budget d'entrée, type, quartier, nombre de chambres et commodités.
- Fiche logement avec les conditions d'entrée et le total à l'entrée.
- Contact par appel et WhatsApp (pas de messagerie interne).
- Publication en 5 étapes avec brouillon automatique.
- Espace publieur : annonces, statuts, demandes reçues, confirmation de disponibilité.
- Confiance : numéro vérifié, signalement, retour après visite, conseils anti-arnaque.
- Favoris et consultation hors connexion des favoris.

Hors V1 (ne pas développer) :

- Vente, locaux commerciaux (boutique, bureau), terrains.
- Messagerie interne.
- Paiement dans l'app (loyer, avance, mise en avant payante).
- Carte comme mode de recherche principal (la carte sert seulement sur la fiche et à la publication).
- Avis notés sur les propriétaires, réservation de visite.

## Vocabulaire local

| Terme | Sens dans Ahoe |
| --- | --- |
| Chambre simple | Une pièce. |
| Chambre salon | Une chambre et un salon. |
| 2 chambres salon | Deux chambres et un salon. |
| Cour commune | Plusieurs foyers partagent la même cour (et parfois les sanitaires). |
| Maison seule | Le locataire a la cour pour lui. |
| Douche / WC à l'intérieur ou dans la cour | Critère décisif pour les chercheurs. |
| TdE | Réseau d'eau public (Togolaise des Eaux). |
| Forage, puits | Autres sources d'eau. |
| Compteur individuel / partagé | Compteur d'électricité propre au logement ou commun à la cour. |
| Cash power | Compteur d'électricité prépayé. |
| Avance | Mois de loyer payés d'avance à l'entrée. |
| Caution | Somme rendue au départ, limitée à 3 mois de loyer dans le Grand Lomé. |
| Démarcheur | Intermédiaire qui fait visiter et perçoit des frais. Dans l'app : rôle **Agent**. |
| Repère | Indication pour trouver le logement sans adresse exacte. |

## Règles métier

### Coût d'entrée

- `total_entree = loyer × mois_avance + loyer × mois_caution + frais_agent_locataire`
- Le total est calculé par l'app, jamais saisi.
- Il apparaît sur chaque carte d'annonce, sur la fiche et pendant la publication.
- Montants en francs CFA, entiers, affichés avec une espace tous les 3 chiffres : `162 000 FCFA`.

### Caution

- Le décret n°2022-001/PR du 5 janvier 2022 limite la caution à 3 mois de loyer dans le Grand Lomé.
- **Décision ouverte (écran E5)** : bloquer la publication au-delà de 3 mois, ou publier avec un avertissement. Tant que ce n'est pas tranché, bloquer.

### Rôles et frais d'agent

- Une annonce publiée par un agent affiche le badge **Agent**, ses frais (part du locataire) et ses frais de visite.
- Les frais d'agent font partie du total à l'entrée.
- Un propriétaire coche à la publication : « Je suis le propriétaire ou j'ai son accord pour le louer ».

### Cycle de vie d'une annonce

| Statut | Visible par les chercheurs | Passe à |
| --- | --- | --- |
| `draft` (Brouillon) | Non | `pending_review` à la publication |
| `pending_review` (En vérification) | Non | `online` après validation |
| `online` (En ligne) | Oui | `to_confirm`, `rented`, `paused`, `suspended` |
| `to_confirm` (À confirmer) | Oui | `online` si « toujours libre », `hidden` après 7 jours sans réponse |
| `hidden` (Masquée) | Non | `online` si le publieur confirme |
| `paused` (En pause) | Non | `online` à la reprise |
| `rented` (Louée) | Non (page « plus disponible ») | `pending_review` à la remise en location |
| `suspended` (Suspendue) | Non | `pending_review` après correction |

- Une annonce `online` passe en `to_confirm` tous les **15 jours** sans mise à jour.
- Modifier le type, le quartier ou les conditions renvoie l'annonce en `pending_review`.
- La vérification est faite à la main par l'équipe Ahoe (hors application mobile en V1).

### Contact

- On peut tout consulter sans compte.
- Appuyer sur **Appeler** ou **WhatsApp** demande un compte Google et un numéro vérifié par WhatsApp.
- Le numéro du publieur n'est révélé qu'à un utilisateur vérifié.
- Chaque ouverture de la feuille de contact crée une **demande** visible par le publieur.
- 48 heures après, le chercheur reçoit : « Avez-vous visité ? » (conforme, différent, déjà loué, argent demandé avant la visite, pas encore).
- « Argent demandé avant la visite » ouvre un signalement.

### Signalements

- Motifs : déjà loué, prix ou frais faux, photos trompeuses, argent demandé avant la visite, publieur qui n'est pas le propriétaire, autre.
- 3 signalements distincts sur une annonce : passage automatique en `suspended`.
- Vérification par l'équipe sous 48 heures.

### Vérification du numéro

- L'utilisateur envoie à Ahoe un message WhatsApp déjà écrit, valable 10 minutes. Pas de code par SMS ni par appel vocal.
- 5 demandes par jour, par numéro et par compte.
- Un numéro n'est vérifié que sur un seul compte. Numéros +228 seulement.

### Photos

- 3 minimum, 10 maximum, une photo principale.
- Chaque photo reçoit une légende de pièce (façade, salon, chambre, douche, WC, cour, cuisine, rue, autre).
- Compression avant envoi (WebP, environ 200 Ko).

### Localisation

- Quartier choisi dans une liste fixe du Grand Lomé.
- Repère écrit obligatoire, visible seulement après le contact.
- Point GPS facultatif. Avant le contact, la carte n'affiche qu'une zone approximative.

## Ce qu'on mesure

- Nombre de demandes de contact par annonce.
- Part des locations conclues grâce à Ahoe (question posée quand une annonce passe en « Louée »).
- Part des annonces en ligne confirmées depuis moins de 15 jours.
- Taux de retours « conforme » après visite.

## Ce que les entretiens ont appris

> À compléter par Rahim avec les résultats des 10 entretiens : montants réellement payés à l'entrée, frais habituels des démarcheurs et frais de visite, ce qui rend une annonce crédible, critères de logement les plus demandés. Ces réponses peuvent changer les valeurs par défaut (frais d'agent, commodités, filtres).
