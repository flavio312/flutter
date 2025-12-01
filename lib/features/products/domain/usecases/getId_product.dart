import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecase/usecase.dart';
import '../entities/product.dart';
import '../repositories/product_repository.dart';

class GetProductById implements UseCase<Product, GetIdProductsParams> {
  final ProductRepository repository;

  GetProductById(this.repository);

  @override
  Future<Either<Failure, Product>> call(GetIdProductsParams params) async {
    return await repository.getProductById(params.id);
  }
}

class GetIdProductsParams {
  final int id;

  GetIdProductsParams({required this.id});
}