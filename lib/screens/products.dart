import 'package:flutter/material.dart';
import '../widgets.dart';

class Products extends StatelessWidget {
  const Products({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Inventory')),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: 5,
        itemBuilder: (ctx, i) => _prodItem(i),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _addProd(context),
        backgroundColor: primaryColor,
        icon: const Icon(Icons.add, color: Colors.white),
        label: const Text('Add', style: TextStyle(color: Colors.white)),
      ),
    );
  }

  Widget _prodItem(int i) {
    final list = [
      {'n': 'Dell Monitor', 'q': 15, 'm': 5},
      {'n': 'Logitech Mouse', 'q': 0, 'm': 10},
      {'n': 'MacBook Pro', 'q': 2, 'm': 5},
      {'n': 'USB-C Cable', 'q': 45, 'm': 20},
      {'n': 'Office Chair', 'q': 8, 'm': 10},
    ];
    final item = list[i];
    int qty = item['q'] as int;
    int min = item['m'] as int;
    String status = qty == 0 ? 'Out' : (qty <= min ? 'Low' : 'Normal');

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: surfaceColor, borderRadius: BorderRadius.circular(12), border: Border.all(color: Colors.grey.shade200)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(item['n'] as String, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              StatusBadge(status: status),
              Text('$qty in stock', style: const TextStyle(fontWeight: FontWeight.bold)),
            ],
          )
        ],
      ),
    );
  }

  void _addProd(BuildContext context) {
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
            const CustomInput(label: 'Name', hint: 'e.g. Mouse'),
            const SizedBox(height: 12),
            const CustomInput(label: 'Qty', hint: '0', type: TextInputType.number),
            const SizedBox(height: 24),
            CustomBtn(text: 'Save', onTap: () => Navigator.pop(context)),
          ],
        ),
      ),
    );
  }
}
