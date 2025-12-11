import 'dart:io';
import '../../../../core/network/http_client.dart';
import '../../../../core/error/exceptions.dart';
import '../models/product_model.dart';

abstract class ProductRemoteDataSource {
  Future<List<ProductModel>> getProduct();
  Future<ProductModel> getProductById(int id);
  Future<ProductModel> createProduct(ProductModel product, File? imageFile);
  Future<ProductModel> updateProduct(ProductModel product, File? imageFile);
  Future<void> deleteProduct(int id);
}

class ProductRemoteDataSourceImpl implements ProductRemoteDataSource {
  final HttpClient httpClient;

  ProductRemoteDataSourceImpl({required this.httpClient});

  @override
  Future<List<ProductModel>> getProduct() async {
    try {
      final response = await httpClient.get(endpoint: '/product');
      final List<dynamic> productsJson = response;
      return productsJson.map((json) => ProductModel.fromJson(json)).toList();
    } catch (e) {
      throw ServerException(e.toString());
    }
  }

  @override
  Future<ProductModel> createProduct(ProductModel product, File? imageFile) async {
    try {
      final response = await httpClient.multipart(
        endpoint: '/product',
        fields: {
          'title': product.title,
          'section': product.section,
          'description': product.description,
          'stock': product.stock.toString(),
          'price': product.price.toString(),
        },
        file: imageFile,
      );

      return ProductModel.fromJson(response);
    } catch (e) {
      throw ServerException(e.toString());
    }
  }

  @override
  Future<ProductModel> updateProduct(ProductModel product, File? imageFile) async {
    try {
      final response = await httpClient.multipart(
        endpoint: '/product/${product.id}',
        method: 'PUT',
        fields: {
          'title': product.title,
          'section': product.section,
          'description': product.description,
          'stock': product.stock.toString(),
          'price': product.price.toString(),
        },
        file: imageFile,
      );

      return ProductModel.fromJson(response);
    } catch (e) {
      throw ServerException(e.toString());
    }
  }

  @override
  Future<void> deleteProduct(int id) async {
    try {
      await httpClient.delete(endpoint: '/product/$id');
    } catch (e) {
      throw ServerException(e.toString());
    }
  }

  @override
  Future<ProductModel> getProductById(int id) async {
    try {
      final response = await httpClient.get(endpoint: '/product/$id');
      return ProductModel.fromJson(response);
    } catch (e) {
      throw ServerException(e.toString());
    }
  }
}
