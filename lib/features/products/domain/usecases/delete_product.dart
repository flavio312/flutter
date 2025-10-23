import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../repositories/product_repository.dart';

class DeleteProduct {
  final ProductRepository repository;

  DeleteProduct(this.repository);

  Future<Either<Failure, void>> call(DeleteProductParams params) {
    return repository.deleteProduct(params.productId);
  }
}

class DeleteProductParams {
  final int productId;

  DeleteProductParams({required this.productId});
}