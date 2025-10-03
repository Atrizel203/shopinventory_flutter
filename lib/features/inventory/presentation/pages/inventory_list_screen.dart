import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/product_provider.dart';

class InventoryListScreen extends StatefulWidget {
  const InventoryListScreen({super.key});

  @override
  State<InventoryListScreen> createState() => _InventoryListScreenState();
}

class _InventoryListScreenState extends State<InventoryListScreen> {
  @override
  void initState() {
    super.initState();
    // Usamos addPostFrameCallback para llamar al provider después de que el widget se haya construido
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<ProductProvider>(context, listen: false).fetchProducts();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mi Inventario'),
        centerTitle: true,
      ),
      body: Consumer<ProductProvider>(
        builder: (context, provider, child) {
          if (provider.state == NotifierState.loading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (provider.state == NotifierState.error) {
            return Center(child: Text('Error: ${provider.errorMessage}'));
          }

          if (provider.products.isEmpty) {
            return const Center(child: Text('No hay productos en el inventario.'));
          }
          
          return RefreshIndicator(
            onRefresh: () => provider.fetchProducts(),
            child: ListView.builder(
              padding: const EdgeInsets.all(8.0),
              itemCount: provider.products.length,
              itemBuilder: (context, index) {
                final product = provider.products[index];
                final stockColor = product.quantity < 10 ? Colors.red.shade700 : Colors.green.shade700;

                return Card(
                  margin: const EdgeInsets.symmetric(vertical: 8.0),
                  child: ListTile(
                    leading: Image.network(
                      product.imageUrl,
                      width: 50,
                      height: 50,
                      fit: BoxFit.cover,
                    ),
                    title: Text(product.name, style: const TextStyle(fontWeight: FontWeight.bold)),
                    subtitle: Text(product.description),
                    trailing: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          'Stock: ${product.quantity}',
                          style: TextStyle(color: stockColor, fontWeight: FontWeight.bold),
                        ),
                        Text('\$${product.price.toStringAsFixed(2)}'),
                      ],
                    ),
                    onTap: () {
                      // TODO: Navegar a la pantalla de detalles
                    },
                  ),
                );
              },
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // TODO: Navegar a la pantalla de añadir producto
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}