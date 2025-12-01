import '../../domain/entities/product.dart';

class ProductModel extends Product {
  const ProductModel({
    required super.id,
    required super.title,
    required super.section,
    required super.description,
    required super.stock,
    required super.price,
    super.imageUrl,
    super.imagePath,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: json['id'] is int ? json['id'] : int.tryParse(json['id'].toString()) ?? 0,
      title: json['title'],
      section: json['section'],
      description: json['description'],
      stock: (json['stock']?? 0).toInt(),
      price: (json['price'] ?? 0).toDouble(),
      imageUrl: json['imageUrl'] ?? json['image_url'] ?? json['image'],
      imagePath: json['imagePath'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'section': section,
      'description': description,
      'stock': stock,
      'price': price,
      'imageUrl': imageUrl,
    };
  }

  Map<String, dynamic> toJsonWithoutId() {
    return {
      'title': title,
      'section': section,
      'description': description,
      'stock': stock,
      'price': price,
      'imageUrl': imageUrl,
    };
  }

  factory ProductModel.fromEntity(Product product) {
    return ProductModel(
      id: product.id,
      title: product.title,
      section: product.section,
      description: product.description,
      stock: product.stock,
      price: product.price,
      imageUrl: product.imageUrl,
      imagePath: product.imagePath,
    );
  }
}