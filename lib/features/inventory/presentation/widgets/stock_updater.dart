import 'package:flutter/material.dart';

class StockUpdater extends StatefulWidget {
  final int initialQuantity;
  final Function(int) onQuantityChanged;

  const StockUpdater({
    super.key,
    required this.initialQuantity,
    required this.onQuantityChanged,
  });

  @override
  State<StockUpdater> createState() => _StockUpdaterState();
}

class _StockUpdaterState extends State<StockUpdater> {
  late int _currentQuantity;

  @override
  void initState() {
    super.initState();
    _currentQuantity = widget.initialQuantity;
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        IconButton(
          icon: const Icon(Icons.remove_circle_outline),
          onPressed: () {
            if (_currentQuantity > 0) {
              setState(() {
                _currentQuantity--;
              });
              widget.onQuantityChanged(_currentQuantity);
            }
          },
        ),
        Text(
          '$_currentQuantity',
          style: Theme.of(context).textTheme.headlineMedium,
        ),
        IconButton(
          icon: const Icon(Icons.add_circle_outline),
          onPressed: () {
            setState(() {
              _currentQuantity++;
            });
            widget.onQuantityChanged(_currentQuantity);
          },
        ),
      ],
    );
  }
}
