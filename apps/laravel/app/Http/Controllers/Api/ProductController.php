<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Http\Requests\ListProductsRequest;
use App\Http\Resources\ProductResource;
use App\Models\Product;
use Illuminate\Http\Resources\Json\AnonymousResourceCollection;

class ProductController extends Controller
{
    public function index(ListProductsRequest $request): AnonymousResourceCollection
    {
        $page = $request->integer('page', 1);
        $limit = $request->integer('limit', 20);

        $products = Product::query()
            ->orderBy('id')
            ->skip($page * $limit)
            ->take($limit)
            ->get();

        return ProductResource::collection($products)->additional([
            'meta' => ['current_page' => $page, 'per_page' => $limit, 'total' => Product::count()],
        ]);
    }

    public function show(string $id): ProductResource
    {
        return new ProductResource(Product::find($id));
    }
}
