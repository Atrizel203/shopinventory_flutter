import 'package:flutter/material.dart';
import '../../domain/entities/product.dart';
import '../../domain/repositories/product_repository.dart';

enum NotifierState { initial, loading, loaded, error }

class ProductProvider extends ChangeNotifier {
  final ProductRepository productRepository;

  ProductProvider({required this.productRepository});

  // Estado
  NotifierState _state = NotifierState.initial;
  NotifierState get state => _state;

  List<Product> _products = [];
  List<Product> get products => _products;

  String _errorMessage = '';
  String get errorMessage => _errorMessage;
  
  // Lógica
  Future<void> fetchProducts() async {
    _setState(NotifierState.loading);
    try {
      _products = await productRepository.getProducts();
      _setState(NotifierState.loaded);
    } catch (e) {
      _errorMessage = e.toString();
      _setState(NotifierState.error);
    }
  }

  Future<void> addNewProduct(Product product) async {
    try {
      await productRepository.addProduct(product);
      // Refrescar la lista para mostrar el nuevo producto
      await fetchProducts();
    } catch (e) {
      // Manejar el error apropiadamente
      print(e);
    }
  }

  Future<void> removeProduct(String id) async {
    try {
      await productRepository.deleteProduct(id);
      _products.removeWhere((p) => p.id == id);
      notifyListeners(); // Actualización optimista para una UI más rápida
    } catch (e) {
      print(e);
    }
  }

  void _setState(NotifierState state) {
    _state = state;
    notifyListeners();
  }
}