import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:uuid/uuid.dart';

import 'features/inventory/data/datasources/product_local_datasource.dart';
import 'features/inventory/data/repositories/product_repository_impl.dart';
import 'features/inventory/domain/repositories/product_repository.dart';
import 'features/inventory/presentation/pages/inventory_list_screen.dart';
import 'features/inventory/presentation/providers/product_provider.dart';

void main() {
  // Inyección de dependencias simple
  final ProductLocalDataSource localDataSource = ProductLocalDataSourceImpl(uuid: const Uuid());
  final ProductRepository productRepository = ProductRepositoryImpl(localDataSource: localDataSource);

  runApp(
    ChangeNotifierProvider(
      create: (context) => ProductProvider(productRepository: productRepository),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Gestor de Inventario',
      theme: ThemeData(
        primarySwatch: Colors.indigo,
        visualDensity: VisualDensity.adaptivePlatformDensity,
        cardTheme: const CardThemeData(
          elevation: 4,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(12))),
        ),
      ),
      home: const InventoryListScreen(),
    );
  }
}