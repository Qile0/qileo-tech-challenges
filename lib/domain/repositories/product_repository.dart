import '../../core/result.dart';
import '../entities/product.dart';

abstract interface class ProductRepository {
  Future<Result<List<Product>>> getProducts({required int page, required int limit});

  Future<Result<Product>> getProductById(String id);
}
