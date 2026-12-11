import 'dart:convert';

import '../../core/exceptions.dart';

/// Simule une API REST (Laravel) : renvoie du JSON brut, comme le ferait
/// un client HTTP. Ne pas modifier ce fichier : il représente le contrat du backend.
class FakeRemoteDataSource {
  final Duration latency;
  FakeRemoteDataSource({this.latency = const Duration(milliseconds: 50)});

  static const _productsJson = '''
[
  {"id": "p1", "name": "Clavier mécanique", "description": "Switches bruns, layout AZERTY", "price": 25, "stock": 5, "tags": ["informatique", "périphérique"]},
  {"id": "p2", "name": "Souris sans fil", "description": "Capteur 16000 DPI", "price": 19.99, "stock": 0, "tags": ["informatique"]},
  {"id": "p3", "name": "Tapis de souris XL", "price": 8.5, "stock": 42, "tags": []},
  {"id": "p4", "name": "Écran 27 pouces", "description": "IPS 144 Hz", "price": 120, "stock": 2, "tags": ["informatique", "écran"]}
]
''';

  Future<String> fetchProducts({required int page, required int limit}) async {
    await Future<void>.delayed(latency);
    if (page < 1 || limit < 1) {
      throw const ServerException('422 Unprocessable Entity: page/limit invalides');
    }
    final all = jsonDecode(_productsJson) as List<dynamic>;
    final start = (page - 1) * limit;
    final slice = all.skip(start).take(limit).toList();
    return jsonEncode({
      'data': slice,
      'meta': {'current_page': page, 'per_page': limit, 'total': all.length},
    });
  }

  Future<String> fetchProduct(String id) async {
    await Future<void>.delayed(latency);
    final all = jsonDecode(_productsJson) as List<dynamic>;
    final match = all.cast<Map<String, dynamic>>().where((p) => p['id'] == id);
    if (match.isEmpty) throw NotFoundException('Produit $id introuvable');
    return jsonEncode({'data': match.first});
  }

  /// [lines] : [{"product_id": "p1", "quantity": 2}, ...]
  Future<String> postOrder(List<Map<String, dynamic>> lines) async {
    await Future<void>.delayed(latency);
    final all = (jsonDecode(_productsJson) as List<dynamic>).cast<Map<String, dynamic>>();
    num total = 0;
    var count = 0;
    for (final line in lines) {
      final product = all.firstWhere((p) => p['id'] == line['product_id']);
      final qty = line['quantity'] as int;
      total += (product['price'] as num) * qty;
      count += qty;
    }
    return jsonEncode({
      'data': {
        'id': 'ord_${DateTime.utc(2026, 12, 11).millisecondsSinceEpoch}',
        'total': double.parse(total.toStringAsFixed(2)),
        'item_count': count,
        'created_at': '2026-12-11T16:00:00.000Z',
      },
    });
  }
}
