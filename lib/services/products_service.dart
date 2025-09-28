import '../models/product_model.dart';

class ProductsService {
  final List<Product> _products = [
    Product(
      id: 1,
      name: 'iPhone 13',
      description: 'El último iPhone con tecnología A15 Bionic',
      price: 999.99,
      imageUrl: 'https://via.placeholder.com/300x200?text=iPhone+13',
      category: 'Electrónicos',
    ),
    Product(
      id: 2,
      name: 'Samsung Galaxy S21',
      description: 'Smartphone Android premium con cámara de alta calidad',
      price: 799.99,
      imageUrl: 'https://via.placeholder.com/300x200?text=Galaxy+S21',
      category: 'Electrónicos',
    ),
    Product(
      id: 3,
      name: 'MacBook Pro',
      description: 'Laptop profesional para desarrolladores y diseñadores',
      price: 1999.99,
      imageUrl: 'https://via.placeholder.com/300x200?text=MacBook+Pro',
      category: 'Computadoras',
    ),
    Product(
      id: 4,
      name: 'Nike Air Max',
      description: 'Zapatillas deportivas cómodas y elegantes',
      price: 129.99,
      imageUrl: 'https://via.placeholder.com/300x200?text=Nike+Air+Max',
      category: 'Deportes',
    ),
    Product(
      id: 5,
      name: 'Sony WH-1000XM4',
      description: 'Audífonos inalámbricos con cancelación de ruido',
      price: 349.99,
      imageUrl: 'https://via.placeholder.com/300x200?text=Sony+WH1000XM4',
      category: 'Audio',
    ),
    Product(
      id: 6,
      name: 'iPad Pro',
      description: 'Tablet profesional para creativos',
      price: 1099.99,
      imageUrl: 'https://via.placeholder.com/300x200?text=iPad+Pro',
      category: 'Electrónicos',
    ),
  ];

  Future<List<Product>> getProducts() async {
    await Future.delayed(Duration(seconds: 2));
    return _products;
  }

  Future<Product?> getProductById(int id) async {
    await Future.delayed(Duration(milliseconds: 500));
    try {
      return _products.firstWhere((product) => product.id == id);
    } catch (e) {
      return null;
    }
  }
}