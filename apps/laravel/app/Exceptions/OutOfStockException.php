<?php

namespace App\Exceptions;

use Illuminate\Http\JsonResponse;
use RuntimeException;

class OutOfStockException extends RuntimeException
{
    public function __construct(public readonly string $productId)
    {
        parent::__construct("Stock insuffisant pour le produit {$productId}");
    }

    public function render(): JsonResponse
    {
        return response()->json(['message' => $this->getMessage(), 'product_id' => $this->productId], 409);
    }
}
