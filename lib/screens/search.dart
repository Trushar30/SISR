import 'package:flutter/material.dart';
import '../widgets.dart';

class SearchScreen extends StatelessWidget {
  const SearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Search & Filter')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const CustomInput(label: '', hint: 'Search products...'),
            const SizedBox(height: 24),
            const Text('Categories', style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8, runSpacing: 8,
              children: ['All', 'Electronics', 'Furniture', 'Laptops'].map((e) => _chip(e, e == 'All')).toList(),
            ),
            const SizedBox(height: 24),
            const Text('Status', style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8, runSpacing: 8,
              children: ['Any', 'Low Stock', 'Out of Stock'].map((e) => _chip(e, e == 'Any')).toList(),
            ),
            const Spacer(),
            CustomBtn(text: 'Apply Filters', onTap: () {}),
          ],
        ),
      ),
    );
  }

  Widget _chip(String label, bool sel) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(color: sel ? textColor : surfaceColor, borderRadius: BorderRadius.circular(20), border: Border.all(color: Colors.grey.shade300)),
      child: Text(label, style: TextStyle(color: sel ? Colors.white : textGrey)),
    );
  }
}
