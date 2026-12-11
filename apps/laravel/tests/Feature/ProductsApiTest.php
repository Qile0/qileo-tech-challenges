<?php

namespace Tests\Feature;

use Database\Seeders\ProductSeeder;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Tests\TestCase;

class ProductsApiTest extends TestCase
{
    use RefreshDatabase;

    protected function setUp(): void
    {
        parent::setUp();
        $this->seed(ProductSeeder::class);
    }

    public function test_lists_products_with_pagination_meta(): void
    {
        $this->getJson('/api/products?page=1&limit=2')
            ->assertOk()
            ->assertJsonPath('meta', ['current_page' => 1, 'per_page' => 2, 'total' => 4])
            ->assertJsonPath('data.0.id', 'p1')
            ->assertJsonPath('data.1.id', 'p2');
    }

    public function test_second_page_starts_after_the_first_one(): void
    {
        $this->getJson('/api/products?page=2&limit=2')
            ->assertOk()
            ->assertJsonCount(2, 'data')
            ->assertJsonPath('data.0.id', 'p3')
            ->assertJsonPath('data.1.id', 'p4');
    }

    public function test_rejects_invalid_pagination(): void
    {
        $this->getJson('/api/products?page=0&limit=2')->assertUnprocessable();
        $this->getJson('/api/products?page=1&limit=0')->assertUnprocessable();
    }

    public function test_product_matches_the_api_contract(): void
    {
        $this->getJson('/api/products/p2')
            ->assertOk()
            ->assertExactJson(['data' => [
                'id' => 'p2',
                'name' => 'Souris sans fil',
                'description' => 'Capteur 16000 DPI',
                'price' => 19.99,
                'stock' => 0,
                'tags' => ['informatique'],
            ]]);

        $this->getJson('/api/products/p3')
            ->assertOk()
            ->assertJsonPath('data.description', null)
            ->assertJsonPath('data.price', 8.5)
            ->assertJsonPath('data.tags', []);
    }

    public function test_unknown_product_returns_404(): void
    {
        $this->getJson('/api/products/p999')->assertNotFound();
    }
}
