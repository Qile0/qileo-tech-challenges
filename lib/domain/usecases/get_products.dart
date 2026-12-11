import '../../core/result.dart';
import '../../core/usecase.dart';
import '../entities/product.dart';
import '../repositories/product_repository.dart';

final class GetProductsParams {
  final int page;
  final int limit;
  const GetProductsParams({this.page = 1, this.limit = 10});
}

class GetProducts implements UseCase<List<Product>, GetProductsParams> {
  final ProductRepository repository;
  const GetProducts(this.repository);

  @override
  Future<Result<List<Product>>> call(GetProductsParams params) =>
      repository.getProducts(page: params.page, limit: params.limit);
}
