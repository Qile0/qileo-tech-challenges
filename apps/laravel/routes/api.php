<?php

use App\Http\Controllers\Api\OrderController;
use App\Http\Controllers\Api\ProductController;
use Illuminate\Support\Facades\Route;

Route::get('products', [ProductController::class, 'index']);
Route::get('products/{id}', [ProductController::class, 'show']);

Route::post('orders', [OrderController::class, 'store']);

Route::middleware('auth')->group(function () {
    Route::get('orders/{order}', [OrderController::class, 'show']);
});
