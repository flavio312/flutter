import 'package:flutter/foundation.dart';
import '../../domain/entities/product.dart';
import '../../domain/usecases/get_product.dart';
import '../../domain/usecases/create_product.dart';
import '../../domain/usecases/update_product.dart';
import '../../domain/usecases/delete_product.dart';
import '../../../../core/usecase/usecase.dart';

class ProductProvider with ChangeNotifier {
  final GetProduct getProduct;
  final CreateProduct createProduct;
  final UpdateProduct updateProduct;
  final DeleteProduct deleteProduct;

  ProductProvider({
    required this.getProduct,
    required this.createProduct,
    required this.updateProduct,
    required this.deleteProduct,
  });

  List<Product> _product = [];
  String? _errorMessage;
  bool _isLoading = false;

  List<Product> get product => _product;
  String? get errorMessage => _errorMessage;
  bool get isLoading => _isLoading;

  Future<void> loadProduct() async {
    _isLoading = true;
    notifyListeners();

    final result = await getProduct(NoParams());

    result.fold(
          (failure) {
        _errorMessage = failure.message;
        _isLoading = false;
        notifyListeners();
      },
          (products) {
        _product = products;
        _errorMessage = null;
        _isLoading = false;
        notifyListeners();
      },
    );
  }

  Future<void> addProduct(Product product) async {
    final result = await createProduct(CreateProductParams(product: product));

    result.fold(
          (failure) {
        _errorMessage = failure.message;
        notifyListeners();
      },
          (newProduct) {
        _product.add(newProduct);
        _errorMessage = null;
        notifyListeners();
      },
    );
  }

  Future<void> editProduct(Product product) async {
    final result = await updateProduct(UpdateProductParams(product: product));

    result.fold(
          (failure) {
        _errorMessage = failure.message;
        notifyListeners();
      },
          (updatedProduct) {
        final index = _product.indexWhere((p) => p.id == updatedProduct.id);
        if (index != -1) {
          _product[index] = updatedProduct;
          _errorMessage = null;
          notifyListeners();
        }
      },
    );
  }

  Future<void> removeProduct(int productId) async {
    final result = await deleteProduct(DeleteProductParams(productId: productId));

    result.fold(
          (failure) {
        _errorMessage = failure.message;
        notifyListeners();
      },
          (_) {
        _product.removeWhere((product) => product.id == productId);
        _errorMessage = null;
        notifyListeners();
      },
    );
  }
}