import '../../domain/entities/product.dart';

class ProductModel {
  final String id;
  final String name;
  final String description;
  final double price;
  final int stock;
  final List<String> tags;

  const ProductModel({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.stock,
    required this.tags,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: json['id'] as String,
      name: json['name'] as String,
      description: json['description'] as String?,
      price: json['price'] as double,
      stock: json['stock'] as int,
      tags: json['tags'] as List<String>,
    );
  }

  Product toEntity() => Product(
        id: id,
        name: name,
        description: description,
        price: price,
        stock: stock,
        tags: tags,
      );
}
