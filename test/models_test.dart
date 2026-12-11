import 'package:shoplite/data/models/order_model.dart';
import 'package:shoplite/data/models/product_model.dart';
import 'package:test/test.dart';

void main() {
  group('ProductModel.fromJson', () {
    test('accepte un prix entier venant de l\'API', () {
      final model = ProductModel.fromJson({
        'id': 'p1',
        'name': 'Clavier',
        'description': 'desc',
        'price': 25,
        'stock': 5,
        'tags': ['a'],
      });
      expect(model.price, 25.0);
    });

    test('parse la liste de tags', () {
      final model = ProductModel.fromJson({
        'id': 'p1',
        'name': 'Clavier',
        'description': 'desc',
        'price': 25.5,
        'stock': 5,
        'tags': <dynamic>['informatique', 'périphérique'],
      });
      expect(model.tags, ['informatique', 'périphérique']);
    });

    test('description absente -> chaîne vide', () {
      final model = ProductModel.fromJson({
        'id': 'p3',
        'name': 'Tapis',
        'price': 8.5,
        'stock': 42,
        'tags': <dynamic>[],
      });
      expect(model.description, '');
    });
  });

  group('OrderModel.fromJson', () {
    test('parse la date de création', () {
      final model = OrderModel.fromJson({
        'id': 'ord_1',
        'total': 58.5,
        'item_count': 3,
        'created_at': '2026-12-11T16:00:00.000Z',
      });
      expect(model.createdAt, DateTime.utc(2026, 12, 11, 16));
    });
  });
}
