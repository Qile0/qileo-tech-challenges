part of 'products_bloc.dart';

sealed class ProductsEvent extends Equatable {
  const ProductsEvent();

  @override
  List<Object?> get props => [];
}

final class ProductsRequested extends ProductsEvent {
  final int page;
  final int limit;
  const ProductsRequested({this.page = 1, this.limit = 10});

  @override
  List<Object?> get props => [page, limit];
}

final class ProductDetailRequested extends ProductsEvent {
  final String id;
  const ProductDetailRequested(this.id);

  @override
  List<Object?> get props => [id];
}
