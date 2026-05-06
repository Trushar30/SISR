import 'package:flutter/material.dart';
import '../widgets.dart';

class Dashboard extends StatelessWidget {
  const Dashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Dashboard')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Row(
            children: [
              Expanded(child: _stat('Total Items', '1,248', Icons.inventory, Colors.blue)),
              const SizedBox(width: 16),
              Expanded(child: _stat('Low Stock', '12', Icons.warning, Colors.orange)),
            ],
          ),
          const SizedBox(height: 24),
          const Text('Low Stock Alerts', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 12),
          _lowStockItem('Dell UltraSharp 27"', 2, 5),
          const SizedBox(height: 8),
          _lowStockItem('Logitech MX Master 3S', 0, 10),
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
          Text(name, style: const TextStyle(fontWeight: FontWeight.bold)),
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
