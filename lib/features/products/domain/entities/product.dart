import 'package:equatable/equatable.dart';

class Product extends Equatable {
  final int id;
  final String title;
  final String section;
  final String description;
  final int stock;
  final double price;

  const Product({
    required this.id,
    required this.title,
    required this.section,
    required this.description,
    required this.stock,
    required this.price,
  });

  Product copyWith({
    int? id,
    String? title,
    String? section,
    String? description,
    int? stock,
    double? price,
  }) {
    return Product(
      id: id ?? this.id,
      title: title ?? this.title,
      section: section ?? this.section,
      description: description ?? this.description,
      stock: stock ?? this.stock,
      price: price ?? this.price,
    );
  }

  @override
  List<Object?> get props => [
    id,
    title,
    section,
    description,
    stock,
    price,
  ];
}
