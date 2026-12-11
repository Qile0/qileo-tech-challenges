<?php

namespace App\Http\Resources;

use App\Models\Order;
use Illuminate\Http\Request;
use Illuminate\Http\Resources\Json\JsonResource;

/** @mixin Order */
class OrderResource extends JsonResource
{
    /** @return array<string, mixed> */
    public function toArray(Request $request): array
    {
        return [
            'id' => $this->id,
            'total' => $this->total_cents / 100,
            'item_count' => $this->item_count,
            'createdAt' => $this->created_at->toIso8601ZuluString(),
        ];
    }
}
