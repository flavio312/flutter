import 'dart:io';
import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/product.dart';
import '../repositories/product_repository.dart';

class UpdateProduct {
  final ProductRepository repository;

  UpdateProduct(this.repository);

  Future<Either<Failure, Product>> call(UpdateProductParams params) {
    return repository.updateProduct(params.product, params.imageFile);
  }
}

class UpdateProductParams {
  final Product product;
  final File? imageFile;

  UpdateProductParams({
    required this.product,
    this.imageFile,
  });
}
