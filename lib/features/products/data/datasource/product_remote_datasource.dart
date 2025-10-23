import '../../../../core/network/http_client.dart';
import '../../../../core/error/exceptions.dart';
import '../models/product_model.dart';

abstract class ProductRemoteDataSource {
  Future<List<ProductModel>> getProduct();
  Future<ProductModel> getProductById(int id);
  Future<ProductModel> createProduct(ProductModel product);
  Future<ProductModel> updateProduct(ProductModel product);
  Future<void> deleteProduct(int id);
}

class ProductRemoteDataSourceImpl implements ProductRemoteDataSource {
  final HttpClient httpClient;

  ProductRemoteDataSourceImpl({required this.httpClient});

  @override
  Future<List<ProductModel>> getProduct() async {
    try {
      final response = await httpClient.get(endpoint: '/products');
      final List<dynamic> productsJson = response;
      return productsJson.map((json) => ProductModel.fromJson(json)).toList();
    } catch (e) {
      throw ServerException(e.toString());
    }
  }

  @override
  Future<ProductModel> createProduct(ProductModel product) async {
    try {
      final response = await httpClient.post(
        endpoint: '/products',
        body: product.toJsonWithoutId(),
      );
      return ProductModel.fromJson(response);
    } catch (e) {
      throw ServerException(e.toString());
    }
  }

  @override
  Future<ProductModel> updateProduct(ProductModel product) async {
    try {
      final response = await httpClient.put(
        endpoint: '/products/${product.id}',
        body: product.toJson(),
      );
      return ProductModel.fromJson(response);
    } catch (e) {
      throw ServerException(e.toString());
    }
  }

  @override
  Future<void> deleteProduct(int id) async {
    try {
      await httpClient.delete(endpoint: '/products/$id');
    } catch (e) {
      throw ServerException(e.toString());
    }
  }

  @override
  Future<ProductModel> getProductById(int id) async {
    try {
      final response = await httpClient.get(endpoint: '/products/$id');
      return ProductModel.fromJson(response);
    } catch (e) {
      throw ServerException(e.toString());
    }
  }
}
