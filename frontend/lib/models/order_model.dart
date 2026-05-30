enum OrderStatus {
  confirmed,    // Confirmado
  preparing,   // En preparación
  packing,     // Empaquetando
  onTheWay,    // En ruta
  nearYou,     // Cerca de ti
  delivered,   // Entregado
}

class OrderModel {
  final String id;
  final List<OrderItem> items;
  final double total;
  final OrderStatus status;
  final String deliveryType; // 'delivery' | 'pickup'
  final String? address;
  final DateTime createdAt;

  OrderModel({
    required this.id,
    required this.items,
    required this.total,
    required this.status,
    required this.deliveryType,
    this.address,
    required this.createdAt,
  });

  factory OrderModel.fromJson(Map<String, dynamic> json) => OrderModel(
    id: json['id'],
    items: (json['items'] as List).map((i) => OrderItem.fromJson(i)).toList(),
    total: (json['total'] as num).toDouble(),
    status: OrderStatus.values.firstWhere(
      (s) => s.name == json['status'],
      orElse: () => OrderStatus.confirmed,
    ),
    deliveryType: json['delivery_type'],
    address: json['address'],
    createdAt: DateTime.parse(json['created_at']),
  );

  String get statusLabel {
    switch (status) {
      case OrderStatus.confirmed:  return 'Pedido confirmado';
      case OrderStatus.preparing:  return 'En preparación';
      case OrderStatus.packing:    return 'Empaquetando';
      case OrderStatus.onTheWay:   return 'En ruta';
      case OrderStatus.nearYou:    return 'A pocos minutos';
      case OrderStatus.delivered:  return 'Entregado';
    }
  }
}

class OrderItem {
  final String menuItemId;
  final String name;
  final int quantity;
  final double price;

  OrderItem({
    required this.menuItemId,
    required this.name,
    required this.quantity,
    required this.price,
  });

  factory OrderItem.fromJson(Map<String, dynamic> json) => OrderItem(
    menuItemId: json['menu_item_id'],
    name: json['name'],
    quantity: json['quantity'],
    price: (json['price'] as num).toDouble(),
  );

  double get subtotal => price * quantity;
}
