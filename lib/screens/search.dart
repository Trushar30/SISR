import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../widgets.dart';
import '../provider.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  String selectedCat = 'All';
  String selectedStat = 'Any';

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<InventoryProvider>();
    final categories = provider.categories;

    return Scaffold(
      appBar: AppBar(title: const Text('Search & Filter')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CustomInput(
              label: '', 
              hint: 'Search products...', 
              onChanged: (val) {
                provider.setSearchFilters(val, selectedCat, selectedStat);
              },
            ),
            const SizedBox(height: 24),
            const Text('Categories', style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8, runSpacing: 8,
              children: categories.map((e) => GestureDetector(
                onTap: () {
                  setState(() => selectedCat = e);
                  provider.setSearchFilters('', selectedCat, selectedStat);
                },
                child: _chip(e, e == selectedCat),
              )).toList(),
            ),
            const SizedBox(height: 24),
            const Text('Status', style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8, runSpacing: 8,
              children: ['Any', 'Available', 'Low Stock', 'Out of Stock'].map((e) => GestureDetector(
                onTap: () {
                  setState(() => selectedStat = e);
                  provider.setSearchFilters('', selectedCat, selectedStat);
                },
                child: _chip(e, e == selectedStat),
              )).toList(),
            ),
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
