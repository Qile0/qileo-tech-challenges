<?php

namespace Tests\Feature;

use App\Models\Product;
use App\Models\User;
use Database\Seeders\ProductSeeder;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Tests\TestCase;

class OrdersApiTest extends TestCase
{
    use RefreshDatabase;

    private User $user;

    protected function setUp(): void
    {
        parent::setUp();
        $this->seed(ProductSeeder::class);
        $this->user = User::factory()->create();
    }

    private function stockOf(string $id): int
    {
        return Product::findOrFail($id)->stock;
    }

    public function test_guest_cannot_place_an_order(): void
    {
        $this->postJson('/api/orders', ['lines' => [['product_id' => 'p1', 'quantity' => 1]]])
            ->assertUnauthorized();

        $this->assertSame(5, $this->stockOf('p1'));
    }

    public function test_places_an_order_and_decrements_stock(): void
    {
        $this->actingAs($this->user)
            ->postJson('/api/orders', ['lines' => [
                ['product_id' => 'p1', 'quantity' => 2],
                ['product_id' => 'p3', 'quantity' => 3],
            ]])
            ->assertCreated()
            ->assertJsonPath('data.total', 75.5)
            ->assertJsonPath('data.item_count', 5)
            ->assertJsonStructure(['data' => ['id', 'total', 'item_count', 'created_at']]);

        $this->assertSame(3, $this->stockOf('p1'));
        $this->assertSame(39, $this->stockOf('p3'));
    }

    public function test_the_same_product_twice_is_summed(): void
    {
        $this->actingAs($this->user)
            ->postJson('/api/orders', ['lines' => [
                ['product_id' => 'p4', 'quantity' => 1],
                ['product_id' => 'p4', 'quantity' => 1],
            ]])
            ->assertCreated()
            ->assertJsonPath('data.total', 240)
            ->assertJsonPath('data.item_count', 2);

        $this->assertSame(0, $this->stockOf('p4'));
    }

    public function test_out_of_stock_rejects_the_whole_order(): void
    {
        $this->actingAs($this->user)
            ->postJson('/api/orders', ['lines' => [
                ['product_id' => 'p1', 'quantity' => 1],
                ['product_id' => 'p4', 'quantity' => 3],
            ]])
            ->assertStatus(409)
            ->assertJsonPath('product_id', 'p4');

        $this->assertSame(5, $this->stockOf('p1'), "Aucun stock ne doit être décrémenté si la commande échoue");
        $this->assertSame(2, $this->stockOf('p4'));
        $this->assertDatabaseCount('orders', 0);
    }

    public function test_rejects_invalid_lines(): void
    {
        $this->actingAs($this->user)->postJson('/api/orders', ['lines' => []])->assertUnprocessable();
        $this->actingAs($this->user)->postJson('/api/orders', ['lines' => [['product_id' => 'p1', 'quantity' => 0]]])->assertUnprocessable();
        $this->actingAs($this->user)->postJson('/api/orders', ['lines' => [['product_id' => 'p999', 'quantity' => 1]]])->assertUnprocessable();
    }

    public function test_user_cannot_read_someone_elses_order(): void
    {
        $orderId = $this->actingAs($this->user)
            ->postJson('/api/orders', ['lines' => [['product_id' => 'p3', 'quantity' => 1]]])
            ->assertCreated()
            ->json('data.id');

        $this->actingAs($this->user)->getJson("/api/orders/{$orderId}")->assertOk()->assertJsonPath('data.id', $orderId);
        $this->actingAs(User::factory()->create())->getJson("/api/orders/{$orderId}")->assertForbidden();
    }
}
