import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

import '../../core/result.dart';
import '../../domain/entities/product.dart';
import '../../domain/usecases/get_product_detail.dart';
import '../../domain/usecases/get_products.dart';

part 'products_event.dart';
part 'products_state.dart';

class ProductsBloc extends Bloc<ProductsEvent, ProductsState> {
  final GetProducts _getProducts;
  final GetProductDetail _getProductDetail;

  ProductsBloc({
    required GetProducts getProducts,
    required GetProductDetail getProductDetail,
  })  : _getProducts = getProducts,
        _getProductDetail = getProductDetail,
        super(const ProductsInitial()) {
    on<ProductsRequested>(_onProductsRequested);
  }

  Future<void> _onProductsRequested(
    ProductsRequested event,
    Emitter<ProductsState> emit,
  ) async {
    emit(const ProductsLoading());
    final result = await _getProducts(GetProductsParams(page: event.page, limit: event.limit));
    switch (result) {
      case Success(:final value):
        emit(ProductsLoaded(value));
    }
  }

  Future<void> _onDetailRequested(
    ProductDetailRequested event,
    Emitter<ProductsState> emit,
  ) async {
    emit(const ProductsLoading());
    final result = await _getProductDetail(GetProductDetailParams(id: event.id));
    switch (result) {
      case Success(:final value):
        emit(ProductDetailLoaded(value));
      case Err(:final failure):
        emit(ProductsError(failure.message));
    }
  }
}
