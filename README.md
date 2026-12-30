# ColisTrack — Test technique live

Suivi de livraisons en **Dart pur** (pas de Flutter, pas de widgets), en Clean Architecture avec **Bloc**.

```
lib/
├── core/          Result, Failures, Exceptions, UseCase
├── domain/        entities, repositories (contrats), usecases
├── data/          models (JSON), datasources (fausse API), repositories (implémentations)
├── presentation/  DeliveriesBloc
└── injection.dart assemblage des dépendances
```

`FakeDeliveryApi` simule le backend Laravel : **c'est le contrat de l'API, il ne doit pas être modifié.**
Les tests fournis décrivent le comportement attendu : **ils ne doivent pas être modifiés non plus.**

## Démarrage

```bash
dart pub get
dart analyze
dart test
```

Le projet compile. Une partie des tests échoue : c'est normal, c'est le travail à faire.

## Étape 1 — Lecture

`GetDeliveries` est complet. Expliquez le trajet de `DeliveriesRequested`, depuis l'event jusqu'au state affiché.

## Étape 2 — Changer le statut d'une livraison

L'event, le state et le contrat du repository existent déjà. Complétez :

1. `UpdateDeliveryStatus` (use case)
2. `DeliveryRepositoryImpl.updateStatus`
3. `DeliveriesBloc._onStatusChanged`

Règles métier :

- `en attente → en cours → livré`, sans sauter d'étape ni revenir en arrière ;
- un changement interdit renvoie `InvalidTransitionFailure`, sans appeler l'API ;
- si le changement échoue, la liste reste affichée et `updateError` contient le message.

```bash
dart test test/update_delivery_status_test.dart
```

## Étape 3 — Un bug remonté par les livreurs

> « Quand je tape vite "paris" dans la recherche, je vois parfois aussi des colis de Pau. »

Expliquez d'abord la cause, puis corrigez.

```bash
dart test test/search_deliveries_test.dart
```

## Conditions

- Partage de l'intégralité de l'écran, caméra allumée
- Pas d'IA ni d'autocomplétion IA
- Documentation officielle autorisée (dart.dev, bloclibrary.dev, pub.dev)

Expliquez votre raisonnement à voix haute : la démarche compte autant que le résultat.
