import '../../core/result.dart';
import '../../core/usecase.dart';
import '../entities/product.dart';
import '../repositories/product_repository.dart';

final class GetProductDetailParams {
  final String id;
  const GetProductDetailParams({required this.id});
}

class GetProductDetail implements UseCase<Product, GetProductDetailParams> {
  final ProductRepository repository;
  const GetProductDetail(this.repository);

  @override
  Future<Result<Product>> call(GetProductDetailParams params) =>
      repository.getProductById(params.id);
}
