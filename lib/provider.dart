import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'models.dart';

class InventoryProvider extends ChangeNotifier {
  List<Product> _products = [];
  List<StockUpdate> _history = [];
  
  final _box = Hive.box('sisr_box');

  String _searchQuery = '';
  String _selectedCategory = 'All';
  String _selectedStatus = 'Any';

  InventoryProvider() {
    _loadData();
  }

  void _loadData() {
    // Load products
    final prodsRaw = _box.get('products', defaultValue: []);
    if (prodsRaw.isEmpty) {
      // Default dummy data if empty
      _products = [
        Product(id: '1', name: 'Dell Monitor', category: 'Electronics', quantity: 15, threshold: 5),
        Product(id: '2', name: 'Logitech Mouse', category: 'Accessories', quantity: 0, threshold: 10),
      ];
      _saveProducts();
    } else {
      _products = List.from(prodsRaw).map((e) => Product.fromMap(Map<dynamic, dynamic>.from(e))).toList();
    }

    // Load history
    final histRaw = _box.get('history', defaultValue: []);
    if (histRaw.isEmpty) {
      _history = [
        StockUpdate(id: '1', productId: '1', productName: 'Dell Monitor', isStockIn: true, amount: 15, date: DateTime.now().subtract(const Duration(hours: 2))),
      ];
      _saveHistory();
    } else {
      _history = List.from(histRaw).map((e) => StockUpdate.fromMap(Map<dynamic, dynamic>.from(e))).toList();
    }
    
    notifyListeners();
  }

  void _saveProducts() {
    _box.put('products', _products.map((e) => e.toMap()).toList());
  }

  void _saveHistory() {
    _box.put('history', _history.map((e) => e.toMap()).toList());
  }

  List<Product> get products {
    return _products.where((p) {
      bool matchSearch = p.name.toLowerCase().contains(_searchQuery.toLowerCase());
      bool matchCat = _selectedCategory == 'All' || p.category == _selectedCategory;
      bool matchStat = true;
      if (_selectedStatus == 'Low Stock') matchStat = p.status == 'Low';
      if (_selectedStatus == 'Out of Stock') matchStat = p.status == 'Out';
      if (_selectedStatus == 'Available') matchStat = p.status == 'Normal';
      return matchSearch && matchCat && matchStat;
    }).toList();
  }

  List<Product> get allProducts => _products;
  List<StockUpdate> get history => _history.reversed.toList();
  
  int get totalItems => _products.length;
  List<Product> get lowStockItems => _products.where((p) => p.status == 'Low' || p.status == 'Out').toList();

  List<String> get categories {
    final cats = {'All'};
    for (var p in _products) {
      cats.add(p.category);
    }
    return cats.toList();
  }

  void setSearchFilters(String query, String cat, String status) {
    _searchQuery = query;
    _selectedCategory = cat;
    _selectedStatus = status;
    notifyListeners();
  }

  void addProduct(String name, String cat, int qty, int thresh) {
    final newId = DateTime.now().millisecondsSinceEpoch.toString();
    _products.add(Product(id: newId, name: name, category: cat, quantity: qty, threshold: thresh));
    _saveProducts();
    
    if (qty > 0) {
      _history.add(StockUpdate(id: DateTime.now().millisecondsSinceEpoch.toString(), productId: newId, productName: name, isStockIn: true, amount: qty, date: DateTime.now()));
      _saveHistory();
    }
    notifyListeners();
  }

  void updateStock(String productId, bool isStockIn, int amount, String notes) {
    final idx = _products.indexWhere((p) => p.id == productId);
    if (idx != -1) {
      if (isStockIn) {
        _products[idx].quantity += amount;
      } else {
        if (_products[idx].quantity >= amount) {
          _products[idx].quantity -= amount;
        } else {
          _products[idx].quantity = 0; // Prevent negative stock
        }
      }
      _saveProducts();

      _history.add(StockUpdate(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        productId: productId,
        productName: _products[idx].name,
        isStockIn: isStockIn,
        amount: amount,
        date: DateTime.now(),
        notes: notes,
      ));
      _saveHistory();

      notifyListeners();
    }
  }
}
