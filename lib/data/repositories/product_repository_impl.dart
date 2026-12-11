import 'dart:convert';

import '../../core/exceptions.dart';
import '../../core/failures.dart';
import '../../core/result.dart';
import '../../domain/entities/product.dart';
import '../../domain/repositories/product_repository.dart';
import '../datasources/fake_remote_datasource.dart';
import '../models/product_model.dart';

class ProductRepositoryImpl implements ProductRepository {
  final FakeRemoteDataSource remote;
  const ProductRepositoryImpl(this.remote);

  @override
  Future<List<Product>> getProducts({required int page, required int limit}) async {
    final raw = await remote.fetchProducts(page: page, limit: limit);
    final body = jsonDecode(raw) as Map<String, dynamic>;
    return (body['data'] as List<dynamic>)
        .map((e) => ProductModel.fromJson(e as Map<String, dynamic>).toEntity())
        .toList();
  }

  @override
  Future<Result<Product>> getProductById(String id) async {
    try {
      final raw = await remote.fetchProduct(id);
      final body = jsonDecode(raw) as Map<String, dynamic>;
      return Success(ProductModel.fromJson(body['data'] as Map<String, dynamic>).toEntity());
    } on NotFoundException catch (e) {
      return Err(NotFoundFailure(e.message));
    } on ServerException catch (e) {
      return Err(ServerFailure(e.message));
    }
  }
}
