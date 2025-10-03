import 'package:uuid/uuid.dart';
import '../../domain/entities/product.dart';

abstract class ProductLocalDataSource {
  Future<List<Product>> getProducts();
  Future<void> addProduct(Product product);
  Future<void> updateProduct(Product product);
  Future<void> deleteProduct(String id);
}

class ProductLocalDataSourceImpl implements ProductLocalDataSource {
  final Uuid uuid;

  ProductLocalDataSourceImpl({required this.uuid});

  // Datos simulados en memoria
  final List<Product> _products = [
    Product(
      id: '1',
      name: 'Laptop Gamer XYZ',
      description: 'Potente laptop para juegos con RTX 4080.',
      imageUrl: 'https://via.placeholder.com/150/FF0000/FFFFFF?Text=Laptop',
      quantity: 15,
      price: 1899.99,
    ),
    Product(
      id: '2',
      name: 'Teclado Mecánico',
      description: 'Teclado con switches Cherry MX Blue.',
      imageUrl: 'https://via.placeholder.com/150/00FF00/FFFFFF?Text=Teclado',
      quantity: 35,
      price: 120.50,
    ),
    Product(
      id: '3',
      name: 'Monitor Curvo 27"',
      description: 'Monitor ultrawide con 144Hz de refresco.',
      imageUrl: 'https://via.placeholder.com/150/0000FF/FFFFFF?Text=Monitor',
      quantity: 8, // Stock bajo
      price: 450.00,
    ),
  ];

  @override
  Future<List<Product>> getProducts() async {
    // Simular una llamada de red
    await Future.delayed(const Duration(seconds: 1));
    return List<Product>.from(_products);
  }

  @override
  Future<void> addProduct(Product product) async {
    await Future.delayed(const Duration(milliseconds: 500));
    // Creamos un nuevo producto con un ID único
    final newProduct = Product(
        id: uuid.v4(),
        name: product.name,
        description: product.description,
        imageUrl: product.imageUrl,
        quantity: product.quantity,
        price: product.price);
    _products.add(newProduct);
  }

  @override
  Future<void> deleteProduct(String id) async {
    await Future.delayed(const Duration(milliseconds: 500));
    _products.removeWhere((product) => product.id == id);
  }

  @override
  Future<void> updateProduct(Product product) async {
    await Future.delayed(const Duration(milliseconds: 500));
    final index = _products.indexWhere((p) => p.id == product.id);
    if (index != -1) {
      _products[index] = product;
    }
  }
}