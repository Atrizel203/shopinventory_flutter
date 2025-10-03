import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../domain/entities/product.dart';
import '../providers/product_provider.dart';

class AddEditProductScreen extends StatefulWidget {
  // Si `product` no es nulo, estamos en modo edición
  final Product? product;

  const AddEditProductScreen({super.key, this.product});

  @override
  State<AddEditProductScreen> createState() => _AddEditProductScreenState();
}

class _AddEditProductScreenState extends State<AddEditProductScreen> {
  final _formKey = GlobalKey<FormState>();
  
  late String _name;
  late String _description;
  late int _quantity;
  late double _price;

  @override
  void initState() {
    super.initState();
    // Pre-llenar el formulario si estamos editando
    _name = widget.product?.name ?? '';
    _description = widget.product?.description ?? '';
    _quantity = widget.product?.quantity ?? 0;
    _price = widget.product?.price ?? 0.0;
  }

  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();
      
      // Creamos un producto temporal sin ID, ya que la fuente de datos lo asignará
      final newProduct = Product(
        id: widget.product?.id ?? '', // Si editamos, mantenemos el id
        name: _name,
        description: _description,
        quantity: _quantity,
        price: _price,
        imageUrl: 'https://via.placeholder.com/150/CCCCCC/FFFFFF?Text=New', // URL por defecto
      );

      final provider = Provider.of<ProductProvider>(context, listen: false);
      
      // Lógica para añadir o actualizar
      if (widget.product == null) {
        provider.addNewProduct(newProduct).then((_) {
          Navigator.of(context).pop();
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Producto añadido con éxito')),
          );
        });
      } else {
        // TODO: Lógica para actualizar (llamar a updateProduct en el provider)
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final isEditing = widget.product != null;

    return Scaffold(
      appBar: AppBar(
        title: Text(isEditing ? 'Editar Producto' : 'Añadir Producto'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: ListView(
            children: <Widget>[
              TextFormField(
                initialValue: _name,
                decoration: const InputDecoration(labelText: 'Nombre del Producto'),
                validator: (value) => value!.isEmpty ? 'Por favor, introduce un nombre' : null,
                onSaved: (value) => _name = value!,
              ),
              const SizedBox(height: 16),
              TextFormField(
                initialValue: _description,
                decoration: const InputDecoration(labelText: 'Descripción'),
                validator: (value) => value!.isEmpty ? 'Por favor, introduce una descripción' : null,
                onSaved: (value) => _description = value!,
              ),
              const SizedBox(height: 16),
              TextFormField(
                initialValue: _quantity.toString(),
                decoration: const InputDecoration(labelText: 'Cantidad'),
                keyboardType: TextInputType.number,
                validator: (value) {
                  if (value!.isEmpty || int.tryParse(value) == null || int.parse(value) < 0) {
                    return 'Por favor, introduce una cantidad válida';
                  }
                  return null;
                },
                onSaved: (value) => _quantity = int.parse(value!),
              ),
              const SizedBox(height: 16),
              TextFormField(
                initialValue: _price.toString(),
                decoration: const InputDecoration(labelText: 'Precio'),
                keyboardType: const TextInputType.numberWithOptions(decimal: true),
                validator: (value) {
                  if (value!.isEmpty || double.tryParse(value) == null || double.parse(value) < 0) {
                    return 'Por favor, introduce un precio válido';
                  }
                  return null;
                },
                onSaved: (value) => _price = double.parse(value!),
              ),
              const SizedBox(height: 32),
              ElevatedButton(
                onPressed: _submitForm,
                child: Text(isEditing ? 'Actualizar' : 'Guardar'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}