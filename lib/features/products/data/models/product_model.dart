import '../../domain/entities/product.dart';

class ProductModel extends Product{
  const ProductModel({
    required super.id,
    required super.title,
    required super.section,
    required super.description,
    required super.stock,
    required super.price,
  });

  factory ProductModel.fromJson(Map<String, dynamic>json){
    return ProductModel(
      id: json['id'] ?? 0,
      title: json['title'],
      section: json['section'],
      description: json['description'],
      stock: json['stock'],
      price: (json['price']??0).toDouble(),
    );
  }

  Map<String, dynamic> toJson(){
    return {
      'id': id,
      'title': title,
      'section': section,
      'description': description,
      'stock': stock,
      'price':price,
    };
  }

  Map<String, dynamic> toJsonWithoutId() {
    return {
      'title': title,
      'section': section,
      'description': description,
      'stock': stock,
      'price': price,
    };
  }
}