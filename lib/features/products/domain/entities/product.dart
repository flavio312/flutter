import 'package:equatable/equatable.dart';
//Cohalesencia nula , opedadores de cortocuircuito
class Product extends Equatable {
  final int id;
  final String title;
  final String section;
  final String description;
  final int stock;
  final double price;
  final String? imageUrl;
  final String? imagePath;

  const Product({
    required this.id,
    required this.title,
    required this.section,
    required this.description,
    required this.stock,
    required this.price,
    this.imageUrl,
    this.imagePath,
  });

  @override
  List<Object?> get props => [
    id,
    title,
    section,
    description,
    stock,
    price,
    imageUrl,
    imagePath,
  ];
}
