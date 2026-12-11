# ShopLite API — Test technique live (Nikolai)

Backend **Laravel 13** de ShopLite, mini e-commerce : catalogue produits et commandes.
C'est l'API que consomme l'app mobile ShopLite : **le contrat JSON est décrit par les tests, il ne doit pas changer.**

```
apps/laravel/
├── routes/api.php                 routes de l'API
├── app/Http/Controllers/Api/      ProductController, OrderController
├── app/Http/Requests/             validation des entrées
├── app/Http/Resources/            format JSON des réponses (contrat)
├── app/Actions/PlaceOrder.php     passage de commande (stock, total)
├── app/Policies/OrderPolicy.php   qui peut lire une commande
├── app/Models/                    Product, Order, OrderLine
└── tests/Feature/                 ProductsApiTest, OrdersApiTest
```

Contrat :
- `GET /api/products?page=&limit=` → `{ data: [...], meta: { current_page, per_page, total } }`, 422 si page/limit invalides
- `GET /api/products/{id}` → `{ data: { id, name, description, price, stock, tags } }`, 404 si inconnu
- `POST /api/orders` (connecté) `{ lines: [{ product_id, quantity }] }` → 201 `{ data: { id, total, item_count, created_at } }`, 409 si stock insuffisant
- `GET /api/orders/{id}` (connecté) → la commande, seulement pour son propriétaire

Les tests décrivent le comportement attendu : **ils ne doivent pas être modifiés.**

## Consignes

Le projet ne compile pas et contient plusieurs bugs.

1. `composer install`
2. Faire passer `vendor/bin/phpstan analyse` sans erreur.
3. Faire passer `php artisan test`.

Explique à voix haute ton raisonnement : on évalue la démarche autant que la correction.

## Démarrage

### Option A — Dev Container (recommandé)

Prérequis : [Docker Desktop](https://www.docker.com/products/docker-desktop/) + [Dev Containers](https://marketplace.visualstudio.com/items?itemName=ms-vscode-remote.remote-containers) (VS Code / Cursor).

1. Ouvrir ce repo dans VS Code ou Cursor
2. `Cmd/Ctrl + Shift + P` → **Dev Containers: Reopen in Container**
3. Attendre la fin de `composer install` (automatique au premier lancement)

```bash
cd apps/laravel
vendor/bin/phpstan analyse
php artisan test
```

### Option B — Installation locale

Prérequis : PHP 8.4+, Composer

```bash
cd apps/laravel
composer install
cp .env.example .env
php artisan key:generate
vendor/bin/phpstan analyse
php artisan test
```
