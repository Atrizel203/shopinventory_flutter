import '../../domain/entities/product.dart';
import '../../domain/repositories/product_repository.dart';
import '../datasources/product_local_datasource.dart';

class ProductRepositoryImpl implements ProductRepository {
  final ProductLocalDataSource localDataSource;
  // En Fase 2, añadiremos: final ProductRemoteDataSource remoteDataSource;

  ProductRepositoryImpl({required this.localDataSource});

  @override
  Future<List<Product>> getProducts() async {
    // En Fase 2, aquí iría la lógica de decidir si llamar a la API o a la caché local.
    // Por ahora, solo llamamos a la fuente de datos local.
    return await localDataSource.getProducts();
  }

  @override
  Future<void> addProduct(Product product) async {
    await localDataSource.addProduct(product);
  }

  @override
  Future<void> deleteProduct(String id) async {
    await localDataSource.deleteProduct(id);
  }

  @override
  Future<void> updateProduct(Product product) async {
    await localDataSource.updateProduct(product);
  }
}