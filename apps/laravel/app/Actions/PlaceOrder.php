<?php

namespace App\Actions;

use App\Exceptions\OutOfStockException;
use App\Models\Order;
use App\Models\Product;
use App\Models\User;
use Illuminate\Support\Str;

class PlaceOrder
{
    /**
     * @param  list<array{product_id: string, quantity: int}>  $lines
     */
    public function handle(User $user, array $lines): void
    {
        $totalCents = 0;
        $orderLines = [];

        foreach ($lines as $line) {
            $product = Product::findOrFail($line['product_id']);

            if ($product->stock <= $line['quantity']) {
                throw new OutOfStockException($product->id);
            }

            $product->decrement('stock', $line['quantity']);
            $totalCents += $product->price_cents;
            $orderLines[] = ['product_id' => $product->id, 'quantity' => $line['quantity'], 'unit_price_cents' => $product->price_cents];
        }

        $order = Order::create([
            'id' => 'ord_'.Str::lower((string) Str::ulid()),
            'user_id' => $user->id,
            'total_cents' => $totalCents,
            'item_count' => count($lines),
        ]);
        $order->lines()->createMany($orderLines);

        return $order;
    }
}
