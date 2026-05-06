import 'package:flutter/material.dart';
import '../widgets.dart';

class UpdateStock extends StatefulWidget {
  const UpdateStock({super.key});

  @override
  State<UpdateStock> createState() => _UpdateStockState();
}

class _UpdateStockState extends State<UpdateStock> {
  bool inStock = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Update Stock')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Row(
            children: [
              Expanded(child: CustomBtn(text: 'Stock In', isPrimary: inStock, onTap: () => setState(() => inStock = true))),
              const SizedBox(width: 8),
              Expanded(child: CustomBtn(text: 'Stock Out', isPrimary: !inStock, onTap: () => setState(() => inStock = false))),
            ],
          ),
          const SizedBox(height: 24),
          const CustomInput(label: 'Product Name', hint: 'Type to search...'),
          const SizedBox(height: 16),
          const CustomInput(label: 'Quantity', hint: '0', type: TextInputType.number),
          const SizedBox(height: 16),
          const CustomInput(label: 'Notes', hint: 'Optional reason...'),
          const SizedBox(height: 32),
          CustomBtn(text: inStock ? 'Add Stock' : 'Remove Stock', onTap: () {}),
        ],
      ),
    );
  }
}
