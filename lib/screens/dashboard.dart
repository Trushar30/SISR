import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../widgets.dart';
import '../provider.dart';

class Dashboard extends StatelessWidget {
  const Dashboard({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<InventoryProvider>();

    return Scaffold(
      appBar: AppBar(title: const Text('Dashboard')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Row(
            children: [
              Expanded(child: _stat('Total Items', '${provider.totalItems}', Icons.inventory, Colors.blue)),
              const SizedBox(width: 16),
              Expanded(child: _stat('Low Stock', '${provider.lowStockItems.length}', Icons.warning, Colors.orange)),
            ],
          ),
          const SizedBox(height: 24),
          const Text('Low Stock Alerts', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 12),
          if (provider.lowStockItems.isEmpty)
            const Text('All stock levels look good!', style: TextStyle(color: textGrey)),
          for (var p in provider.lowStockItems)
            Column(
              children: [
                _lowStockItem(p.name, p.quantity, p.threshold),
                const SizedBox(height: 8),
              ],
            ),
        ],
      ),
    );
  }

  Widget _stat(String title, String val, IconData icon, Color c) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: surfaceColor, borderRadius: BorderRadius.circular(12), border: Border.all(color: Colors.grey.shade200)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: c, size: 28),
          const SizedBox(height: 8),
          Text(val, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
          Text(title, style: const TextStyle(color: textGrey)),
        ],
      ),
    );
  }

  Widget _lowStockItem(String name, int qty, int min) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(color: surfaceColor, borderRadius: BorderRadius.circular(12), border: Border.all(color: Colors.grey.shade200)),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(child: Text(name, style: const TextStyle(fontWeight: FontWeight.bold), overflow: TextOverflow.ellipsis)),
          Row(
            children: [
              Text('$qty / $min  ', style: const TextStyle(fontWeight: FontWeight.bold)),
              StatusBadge(status: qty == 0 ? 'Out' : 'Low'),
            ],
          )
        ],
      ),
    );
  }
}
