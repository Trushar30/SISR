import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../widgets.dart';
import '../provider.dart';
import '../models.dart';

class Products extends StatelessWidget {
  const Products({super.key});

  @override
  Widget build(BuildContext context) {
    final products = context.watch<InventoryProvider>().products;

    return Scaffold(
      appBar: AppBar(title: const Text('Inventory')),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: products.length,
        itemBuilder: (ctx, i) => _prodItem(products[i]),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _addProd(context),
        backgroundColor: primaryColor,
        icon: const Icon(Icons.add, color: Colors.white),
        label: const Text('Add', style: TextStyle(color: Colors.white)),
      ),
    );
  }

  Widget _prodItem(Product product) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: surfaceColor, borderRadius: BorderRadius.circular(12), border: Border.all(color: Colors.grey.shade200)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(product.name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          Text(product.category, style: const TextStyle(color: textGrey, fontSize: 12)),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              StatusBadge(status: product.status),
              Text('${product.quantity} in stock', style: const TextStyle(fontWeight: FontWeight.bold)),
            ],
          )
        ],
      ),
    );
  }

  void _addProd(BuildContext context) {
    final nameCtrl = TextEditingController();
    final catCtrl = TextEditingController();
    final qtyCtrl = TextEditingController();
    final minCtrl = TextEditingController();

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (ctx) => Padding(
        padding: EdgeInsets.fromLTRB(24, 24, 24, MediaQuery.of(context).viewInsets.bottom + 24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Add Product', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 16),
            CustomInput(label: 'Name', hint: 'e.g. Mouse', controller: nameCtrl),
            const SizedBox(height: 12),
            CustomInput(label: 'Category', hint: 'e.g. Electronics', controller: catCtrl),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(child: CustomInput(label: 'Qty', hint: '0', type: TextInputType.number, controller: qtyCtrl)),
                const SizedBox(width: 16),
                Expanded(child: CustomInput(label: 'Min Threshold', hint: '5', type: TextInputType.number, controller: minCtrl)),
              ],
            ),
            const SizedBox(height: 24),
            CustomBtn(
              text: 'Save',
              onTap: () {
                if (nameCtrl.text.isNotEmpty && catCtrl.text.isNotEmpty) {
                  int q = int.tryParse(qtyCtrl.text) ?? 0;
                  int m = int.tryParse(minCtrl.text) ?? 0;
                  context.read<InventoryProvider>().addProduct(nameCtrl.text, catCtrl.text, q, m);
                  Navigator.pop(context);
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}
