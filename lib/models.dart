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

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'category': category,
      'quantity': quantity,
      'threshold': threshold,
    };
  }

  factory Product.fromMap(Map<dynamic, dynamic> map) {
    return Product(
      id: map['id'],
      name: map['name'],
      category: map['category'],
      quantity: map['quantity'],
      threshold: map['threshold'],
    );
  }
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

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'productId': productId,
      'productName': productName,
      'isStockIn': isStockIn,
      'amount': amount,
      'date': date.toIso8601String(),
      'notes': notes,
    };
  }

  factory StockUpdate.fromMap(Map<dynamic, dynamic> map) {
    return StockUpdate(
      id: map['id'],
      productId: map['productId'],
      productName: map['productName'],
      isStockIn: map['isStockIn'],
      amount: map['amount'],
      date: DateTime.parse(map['date']),
      notes: map['notes'] ?? '',
    );
  }
}
