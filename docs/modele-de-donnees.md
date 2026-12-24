# Modèle de données — Ahoe V1

Ce fichier décrit les entités et leurs champs indépendamment du backend.
Les noms sont ceux du code (anglais). Les montants sont des entiers en FCFA. Les dates sont en UTC.
Toute nouvelle table ou tout nouveau champ se propose d'abord à Rahim.

## Vue d'ensemble

```
User 1──* Listing 1──* ListingPhoto
User 1──* Favorite *──1 Listing
User 1──* ContactRequest *──1 Listing
ContactRequest 1──0..1 VisitFeedback
User 1──* Report *──1 Listing
User 1──* AppNotification
District 1──* Listing
```

## Entités

### User

| Champ | Type | Règle |
| --- | --- | --- |
| `id` | uuid | |
| `phone` | texte ou null | Format E.164 (`+22890123456`), unique, vérifié. Vide tant que le numéro n'est pas vérifié |
| `phoneVerifiedAt` | date ou null | Requis pour contacter ou publier |
| `fullName` | texte ou null | Obligatoire pour terminer le profil |
| `photoUrl` | texte ou null | |
| `districtId` | id ou null | Quartier de résidence |
| `goal` | enum `UserGoal` | `seek`, `rent_out`, `agent` |
| `isAgent` | booléen | |
| `agentProfile` | objet ou null | Voir `AgentProfile` |
| `hidePhoneUntilContact` | booléen | Vrai par défaut |
| `acceptsWhatsApp` | booléen | Vrai par défaut |
| `createdAt` | date | Sert à « Sur Ahoe depuis » |

### AgentProfile (dans User)

| Champ | Type | Règle |
| --- | --- | --- |
| `displayName` | texte | |
| `agencyName` | texte ou null | |
| `districtIds` | liste d'id | Zones de travail |
| `defaultFeeType` | enum `AgentFeeType` | `one_month`, `half_month`, `fixed` |
| `defaultFeeAmount` | entier ou null | Si `fixed` |
| `visitFee` | entier | 0 si aucun |

### District

Liste fixe des quartiers du Grand Lomé, chargée au démarrage et gardée en cache.

| Champ | Type |
| --- | --- |
| `id` | id |
| `name` | texte (« Tokoin Solidarité ») |
| `area` | texte ou null (regroupement : « Tokoin », « Agoè »…) |
| `center` | latitude, longitude |
| `neighbors` | liste d'id (pour les suggestions de B5) |

### Listing

| Champ | Type | Règle |
| --- | --- | --- |
| `id` | uuid | |
| `reference` | texte | `AH-2481`, unique, affiché sur la fiche |
| `ownerId` | id User | |
| `publisherRole` | enum `PublisherRole` | `owner`, `agent` |
| `status` | enum `ListingStatus` | Voir cycle de vie dans `produit.md` |
| `type` | enum `HousingType` | `single_room`, `room_living`, `two_rooms_living`, `three_plus_rooms`, `villa`, `furnished_apartment` |
| `districtId` | id District | |
| `landmark` | texte | Repère, masqué avant contact |
| `location` | latitude, longitude ou null | Point exact, masqué avant contact |
| `bedrooms` | entier ≥ 1 | |
| `shower` | enum `Placement` | `inside`, `yard` |
| `toilet` | enum `Placement` | `inside`, `yard` |
| `yardType` | enum `YardType` | `private_house`, `shared_yard` |
| `householdsInYard` | entier ou null | Si cour commune |
| `waterSources` | liste d'enum `WaterSource` | `tde`, `borehole`, `well`, `none` |
| `electricity` | liste d'enum `ElectricityType` | `individual_meter`, `shared_meter`, `prepaid` |
| `roadAccess` | enum `RoadAccess` | `tarred`, `paved`, `dirt` |
| `distanceToMainRoadM` | entier ou null | En mètres |
| `extras` | liste d'enum `Extra` | `fenced`, `tiled`, `ceiling`, `furnished`, `moto_parking`, `air_conditioned` |
| `rent` | entier | Loyer mensuel en FCFA, > 0 |
| `advanceMonths` | entier | ≥ 0 |
| `depositMonths` | entier | 0 à 3 (voir décision E5) |
| `agentFee` | entier | Part du locataire, 0 si propriétaire |
| `visitFee` | entier | 0 si aucun |
| `entryTotal` | entier | **Calculé**, jamais saisi |
| `availableFrom` | date | |
| `description` | texte ou null | 1000 caractères maximum |
| `ownerAttestedAt` | date | Case « Je suis le propriétaire ou j'ai son accord » |
| `viewCount` | entier | |
| `lastConfirmedAt` | date | Remis à jour à chaque « toujours libre » ou modification |
| `publishedAt`, `updatedAt`, `rentedAt` | date ou null | |
| `rentedViaAhoe` | enum ou null | `yes`, `no`, `undisclosed` |

Règle : `entryTotal = rent × advanceMonths + rent × depositMonths + agentFee`.

### ListingPhoto

| Champ | Type | Règle |
| --- | --- | --- |
| `id` | uuid | |
| `listingId` | id | |
| `url`, `thumbnailUrl` | texte | WebP compressé |
| `room` | enum `RoomLabel` | `facade`, `living_room`, `bedroom`, `shower`, `toilet`, `yard`, `kitchen`, `street`, `other` |
| `position` | entier | 0 = photo principale |

Entre 3 et 10 photos par annonce publiée.

### Favorite

`userId`, `listingId`, `createdAt`, `priceAtSave` (pour détecter une baisse de prix).

### ContactRequest

| Champ | Type | Règle |
| --- | --- | --- |
| `id` | uuid | |
| `listingId`, `seekerId` | id | Un seul par couple chercheur–annonce, mis à jour à chaque contact |
| `channel` | enum `ContactChannel` | `call`, `whatsapp`, `copy` |
| `createdAt`, `lastContactAt` | date | |
| `seenByPublisherAt` | date ou null | Étiquette « Nouveau » |
| `feedbackDueAt` | date | `createdAt + 48 h` |

### VisitFeedback

`contactRequestId`, `answer` (enum `FeedbackAnswer` : `as_described`, `different`, `already_rented`, `asked_money_before_visit`, `not_yet`), `createdAt`.

### Report

| Champ | Type |
| --- | --- |
| `id` | uuid |
| `listingId`, `reporterId` | id |
| `reason` | enum `ReportReason` : `already_rented`, `wrong_price_or_fees`, `misleading_photos`, `money_before_visit`, `not_owner`, `other` |
| `details` | texte ou null |
| `status` | enum : `open`, `confirmed`, `dismissed` |
| `createdAt` | date |

Un utilisateur ne signale qu'une fois la même annonce. 3 signalements ouverts : l'annonce passe en `suspended`.

### AppNotification

| Champ | Type |
| --- | --- |
| `id` | uuid |
| `userId` | id |
| `type` | enum `NotificationType` |
| `listingId` | id ou null |
| `payload` | données pour le texte et l'action |
| `readAt` | date ou null |
| `createdAt` | date |

Types : `new_contact_request`, `confirm_availability`, `listing_hidden`, `listing_online`, `listing_suspended`, `favorite_price_drop`, `favorite_rented`, `visit_feedback_request`.

## Données privées

- `phone`, `landmark` et `location` exacte ne sont renvoyés à un autre utilisateur qu'après une demande de contact de sa part.
- Un utilisateur ne lit et ne modifie que ses propres favoris, demandes, signalements et notifications.
- Un publieur voit les demandes reçues sur ses annonces, avec le nom et le numéro du chercheur.
