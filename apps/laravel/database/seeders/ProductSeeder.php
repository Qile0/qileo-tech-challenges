<?php

namespace Database\Seeders;

use App\Models\Product;
use Illuminate\Database\Seeder;

class ProductSeeder extends Seeder
{
    public function run(): void
    {
        $products = [
            ['id' => 'p1', 'name' => 'Clavier mécanique', 'description' => 'Switches bruns, layout AZERTY', 'price_cents' => 2500, 'stock' => 5, 'tags' => ['informatique', 'périphérique']],
            ['id' => 'p2', 'name' => 'Souris sans fil', 'description' => 'Capteur 16000 DPI', 'price_cents' => 1999, 'stock' => 0, 'tags' => ['informatique']],
            ['id' => 'p3', 'name' => 'Tapis de souris XL', 'description' => null, 'price_cents' => 850, 'stock' => 42, 'tags' => []],
            ['id' => 'p4', 'name' => 'Écran 27 pouces', 'description' => 'IPS 144 Hz', 'price_cents' => 12000, 'stock' => 2, 'tags' => ['informatique', 'écran']],
        ];

        foreach ($products as $product) {
            Product::create($product);
        }
    }
}
