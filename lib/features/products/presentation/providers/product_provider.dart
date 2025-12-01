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

  // Nueva propiedad para la imagen temporal
  ImageFile? _temporaryImage;

  List<Product> get product => _product;
  Product? get selectedProduct => _selectedProduct;
  String? get errorMessage => _errorMessage;
  bool get isLoading => _isLoading;
  ImageFile? get temporaryImage => _temporaryImage;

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

  Future<void> capturePhoto() async {
    _errorMessage = null;
    notifyListeners();

    final result = await captureProductPhoto();

    result.fold(
          (failure) {
        _errorMessage = failure.message;
        notifyListeners();
      },
          (image) {
        if (image != null) {
          _temporaryImage = image;
          _errorMessage = null;
        }
        notifyListeners();
      },
    );
  }

  Future<void> pickPhoto() async {
    _errorMessage = null;
    notifyListeners();

    final result = await pickProductPhoto();

    result.fold(
          (failure) {
        _errorMessage = failure.message;
        notifyListeners();
      },
          (image) {
        if (image != null) {
          _temporaryImage = image;
          _errorMessage = null;
        }
        notifyListeners();
      },
    );
  }

  void removeTemporaryImage() {
    _temporaryImage = null;
    notifyListeners();
  }

  void clearTemporaryImage() {
    _temporaryImage = null;
  }

  Future<void> addProduct(Product product) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    final result = await createProduct(CreateProductParams(product: product));

    result.fold(
          (failure) {
        _isLoading = false;
        _errorMessage = failure.message;
        notifyListeners();
      },
          (newProduct) {
        _isLoading = false;
        _product.add(newProduct);
        _errorMessage = null;
        _temporaryImage = null;
        notifyListeners();
      },
    );
  }

  Future<void> editProduct(Product product) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    final result = await updateProduct(UpdateProductParams(product: product));

    result.fold(
          (failure) {
        _isLoading = false;
        _errorMessage = failure.message;
        notifyListeners();
      },
          (updatedProduct) {
        _isLoading = false;
        final index = _product.indexWhere((p) => p.id == updatedProduct.id);
        if (index != -1) {
          _product[index] = updatedProduct;
        }
        _errorMessage = null;
        _temporaryImage = null;
        notifyListeners();
      },
    );
  }

  Future<void> removeProduct(int productId) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    final result = await deleteProduct(DeleteProductParams(productId: productId));

    result.fold(
          (failure) {
        _isLoading = false;
        _errorMessage = failure.message;
        notifyListeners();
      },
          (_) {
        _isLoading = false;
        _product.removeWhere((product) => product.id == productId);
        _errorMessage = null;
        notifyListeners();
      },
    );
  }

  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }
}