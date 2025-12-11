import 'dart:io';
import 'package:flutter/foundation.dart';
import '../../domain/entities/product.dart';
import '../../domain/entities/image_file.dart';
import '../../domain/usecases/get_product.dart';
import '../../domain/usecases/create_product.dart';
import '../../domain/usecases/update_product.dart';
import '../../domain/usecases/delete_product.dart';
import '../../domain/usecases/getId_product.dart';
import '../../domain/usecases/capture_product_photo.dart';
import '../../domain/usecases/pick_product_photo.dart';
import '../../../../core/usecase/usecase.dart';

class ProductProvider with ChangeNotifier {
  final GetProduct getProduct;
  final GetProductById getProductById;
  final CreateProduct createProduct;
  final UpdateProduct updateProduct;
  final DeleteProduct deleteProduct;
  final CaptureProductPhoto captureProductPhoto;
  final PickProductPhoto pickProductPhoto;

  ProductProvider({
    required this.getProduct,
    required this.getProductById,
    required this.createProduct,
    required this.updateProduct,
    required this.deleteProduct,
    required this.captureProductPhoto,
    required this.pickProductPhoto,
  });

  List<Product> _product = [];
  Product? _selectedProduct;
  String? _errorMessage;
  bool _isLoading = false;

  ImageFile? _temporaryImage;

  List<Product> get product => _product;
  Product? get selectedProduct => _selectedProduct;
  String? get errorMessage => _errorMessage;
  bool get isLoading => _isLoading;
  ImageFile? get temporaryImage => _temporaryImage;

  void clearTemporaryImage() {
    _temporaryImage = null;
    notifyListeners();
  }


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

  // ---------------------------
  // LOAD PRODUCT BY ID
  // ---------------------------
  Future<void> getProductId(int id) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    final result = await getProductById(GetIdProductsParams(id: id));

    result.fold(
          (failure) {
        _isLoading = false;
        _errorMessage = failure.message;
        _selectedProduct = null;
        notifyListeners();
      },
          (product) {
        _isLoading = false;
        _selectedProduct = product;
        _errorMessage = null;
        notifyListeners();
      },
    );
  }

  // ---------------------------
  // CAPTURE PHOTO
  // ---------------------------
  Future<void> capturePhoto() async {
    final result = await captureProductPhoto();

    result.fold(
          (failure) {
        _errorMessage = failure.message;
        notifyListeners();
      },
          (image) {
        if (image != null) {
          _temporaryImage = image;
        }
        notifyListeners();
      },
    );
  }

  // ---------------------------
  // PICK PHOTO
  // ---------------------------
  Future<void> pickPhoto() async {
    final result = await pickProductPhoto();

    result.fold(
          (failure) {
        _errorMessage = failure.message;
        notifyListeners();
      },
          (image) {
        if (image != null) {
          _temporaryImage = image;
        }
        notifyListeners();
      },
    );
  }

  void removeTemporaryImage() {
    _temporaryImage = null;
    notifyListeners();
  }

  // ---------------------------
  // CREATE PRODUCT
  // ---------------------------
  Future<void> addProduct(Product product) async {
    _isLoading = true;
    notifyListeners();

    final result = await createProduct(CreateProductParams(product: product));

    result.fold(
          (failure) {
        _errorMessage = failure.message;
        _isLoading = false;
        notifyListeners();
      },
          (newProduct) {
        _product.add(newProduct);
        _temporaryImage = null;
        _isLoading = false;
        notifyListeners();
      },
    );
  }

  // ---------------------------
  // UPDATE PRODUCT (CORREGIDO)
  // ---------------------------
  Future<void> editProduct(Product product) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    final File? imageFile = _temporaryImage != null
        ? File(_temporaryImage!.path)
        : null;

    final result = await updateProduct(
      UpdateProductParams(
        product: product,
        imageFile: imageFile,
      ),
    );

    result.fold(
          (failure) {
        _isLoading = false;
        _errorMessage = failure.message;
        notifyListeners();
      },
          (updatedProduct) {
        final index = _product.indexWhere((p) => p.id == updatedProduct.id);
        if (index != -1) {
          _product[index] = updatedProduct;
        }

        _temporaryImage = null;
        _isLoading = false;
        notifyListeners();
      },
    );
  }

  // ---------------------------
  // DELETE PRODUCT
  // ---------------------------
  Future<void> removeProduct(int productId) async {
    _isLoading = true;
    notifyListeners();

    final result = await deleteProduct(DeleteProductParams(productId: productId));

    result.fold(
          (failure) {
        _errorMessage = failure.message;
        _isLoading = false;
        notifyListeners();
      },
          (_) {
        _product.removeWhere((p) => p.id == productId);
        _isLoading = false;
        notifyListeners();
      },
    );
  }

  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }
}
