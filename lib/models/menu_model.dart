class MenuItem {
  final String id;
  final String category;
  final String name;
  final int price;
  int quantity;

  MenuItem({
    required this.id,
    required this.category,
    required this.name,
    required this.price,
    this.quantity = 0,
  });

  Map<String, dynamic> toMap() => {
    'id': id,
    'category': category,
    'name': name,
    'price': price,
    'quantity': quantity,
  };

  factory MenuItem.fromMap(Map<String, dynamic> map) {
    return MenuItem(
      id: map['id'] ?? '',
      category: map['category'] ?? '',
      name: map['name'] ?? '',
      price: map['price'] is int
          ? map['price']
          : int.tryParse(map['price'].toString()) ?? 0,
      quantity: map['quantity'] is int
          ? map['quantity']
          : int.tryParse(map['quantity']?.toString() ?? '0') ?? 0,
    );
  }
}