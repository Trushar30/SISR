class Product {
  final String id;
  final String name;
  final String category;
  int quantity;
  final int threshold;

  Product({
    required this.id,
    required this.name,
    required this.category,
    required this.quantity,
    required this.threshold,
  });

  String get status => quantity == 0 ? 'Out' : (quantity <= threshold ? 'Low' : 'Normal');
}

class StockUpdate {
  final String id;
  final String productId;
  final String productName;
  final bool isStockIn;
  final int amount;
  final DateTime date;
  final String notes;

  StockUpdate({
    required this.id,
    required this.productId,
    required this.productName,
    required this.isStockIn,
    required this.amount,
    required this.date,
    this.notes = '',
  });
}
