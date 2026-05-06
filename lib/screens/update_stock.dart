import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../widgets.dart';
import '../provider.dart';
import '../models.dart';

class UpdateStock extends StatefulWidget {
  const UpdateStock({super.key});

  @override
  State<UpdateStock> createState() => _UpdateStockState();
}

class _UpdateStockState extends State<UpdateStock> {
  bool inStock = true;
  Product? selectedProduct;
  final qtyCtrl = TextEditingController();
  final notesCtrl = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<InventoryProvider>();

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
          const Text('Select Product', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14)),
          const SizedBox(height: 6),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            decoration: BoxDecoration(color: surfaceColor, borderRadius: BorderRadius.circular(12), border: Border.all(color: Colors.grey.shade200)),
            child: DropdownButtonHideUnderline(
              child: DropdownButton<Product>(
                isExpanded: true,
                hint: const Text('Choose a product...'),
                value: selectedProduct,
                items: provider.allProducts.map((p) {
                  return DropdownMenuItem(value: p, child: Text('${p.name} (Qty: ${p.quantity})'));
                }).toList(),
                onChanged: (p) => setState(() => selectedProduct = p),
              ),
            ),
          ),
          const SizedBox(height: 16),
          CustomInput(label: 'Quantity', hint: '0', type: TextInputType.number, controller: qtyCtrl),
          const SizedBox(height: 16),
          CustomInput(label: 'Notes', hint: 'Optional reason...', controller: notesCtrl),
          const SizedBox(height: 32),
          CustomBtn(
            text: inStock ? 'Add Stock' : 'Remove Stock',
            onTap: () {
              if (selectedProduct != null && qtyCtrl.text.isNotEmpty) {
                int q = int.tryParse(qtyCtrl.text) ?? 0;
                if (q > 0) {
                  context.read<InventoryProvider>().updateStock(selectedProduct!.id, inStock, q, notesCtrl.text);
                  ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Stock updated successfully!')));
                  qtyCtrl.clear();
                  notesCtrl.clear();
                  setState(() => selectedProduct = null);
                }
              }
            },
          ),
        ],
      ),
    );
  }
}
