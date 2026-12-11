# ShopLite — Test technique live

Mini e-commerce en **Dart pur** (pas de Flutter, pas de widgets), en Clean Architecture avec **Bloc**.

```
lib/
├── core/          Result, Failures, Exceptions, UseCase
├── domain/        entities, repositories (contrats), usecases
├── data/          models (JSON), datasources (fausse API), repositories (implémentations)
├── presentation/  ProductsBloc, CartBloc
└── injection.dart composition root
```

Use cases : `GetProducts`, `GetProductDetail`, `AddToCart`, `Checkout`.

`FakeRemoteDataSource` simule le backend Laravel : **c'est le contrat de l'API, il ne doit pas être modifié.**
Les tests décrivent le comportement attendu : **ils ne doivent pas être modifiés non plus.**

## Consignes

Le projet ne compile pas et contient plusieurs bugs.

1. `dart pub get`
2. Faire passer `dart analyze` sans erreur.
3. Faire passer `dart test`.

Explique à voix haute ton raisonnement : on évalue la démarche autant que la correction.
