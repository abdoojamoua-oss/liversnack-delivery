class OrderModel {
  final String orderId;
  final String customerId;
  final String restaurantId;
  final List<OrderItem> items;
  final double totalPrice;
  final double deliveryFee;
  final double tax;
  final String status; // 'pending', 'confirmed', 'preparing', 'on_way', 'delivered', 'cancelled'
  final String deliveryAddress;
  final double latitude;
  final double longitude;
  final String paymentMethod;
  final bool isPaid;
  final DateTime createdAt;
  final DateTime? estimatedDelivery;
  final String? driverId;
  final String notes;

  OrderModel({
    required this.orderId,
    required this.customerId,
    required this.restaurantId,
    required this.items,
    required this.totalPrice,
    required this.deliveryFee,
    required this.tax,
    required this.status,
    required this.deliveryAddress,
    required this.latitude,
    required this.longitude,
    required this.paymentMethod,
    required this.isPaid,
    required this.createdAt,
    this.estimatedDelivery,
    this.driverId,
    this.notes = '',
  });

  // Convert to JSON
  Map<String, dynamic> toJson() {
    return {
      'orderId': orderId,
      'customerId': customerId,
      'restaurantId': restaurantId,
      'items': items.map((item) => item.toJson()).toList(),
      'totalPrice': totalPrice,
      'deliveryFee': deliveryFee,
      'tax': tax,
      'status': status,
      'deliveryAddress': deliveryAddress,
      'latitude': latitude,
      'longitude': longitude,
      'paymentMethod': paymentMethod,
      'isPaid': isPaid,
      'createdAt': createdAt.toIso8601String(),
      'estimatedDelivery': estimatedDelivery?.toIso8601String(),
      'driverId': driverId,
      'notes': notes,
    };
  }

  // Create from JSON
  factory OrderModel.fromJson(Map<String, dynamic> json) {
    return OrderModel(
      orderId: json['orderId'] ?? '',
      customerId: json['customerId'] ?? '',
      restaurantId: json['restaurantId'] ?? '',
      items: (json['items'] as List<dynamic>?)
          ?.map((item) => OrderItem.fromJson(item))
          .toList() ?? [],
      totalPrice: (json['totalPrice'] as num?)?.toDouble() ?? 0.0,
      deliveryFee: (json['deliveryFee'] as num?)?.toDouble() ?? 0.0,
      tax: (json['tax'] as num?)?.toDouble() ?? 0.0,
      status: json['status'] ?? 'pending',
      deliveryAddress: json['deliveryAddress'] ?? '',
      latitude: (json['latitude'] as num?)?.toDouble() ?? 0.0,
      longitude: (json['longitude'] as num?)?.toDouble() ?? 0.0,
      paymentMethod: json['paymentMethod'] ?? 'card',
      isPaid: json['isPaid'] ?? false,
      createdAt: DateTime.parse(json['createdAt'] ?? DateTime.now().toIso8601String()),
      estimatedDelivery: json['estimatedDelivery'] != null ? DateTime.parse(json['estimatedDelivery']) : null,
      driverId: json['driverId'],
      notes: json['notes'] ?? '',
    );
  }
}

class OrderItem {
  final String itemId;
  final String itemName;
  final int quantity;
  final double price;
  final String? notes;

  OrderItem({
    required this.itemId,
    required this.itemName,
    required this.quantity,
    required this.price,
    this.notes,
  });

  Map<String, dynamic> toJson() {
    return {
      'itemId': itemId,
      'itemName': itemName,
      'quantity': quantity,
      'price': price,
      'notes': notes,
    };
  }

  factory OrderItem.fromJson(Map<String, dynamic> json) {
    return OrderItem(
      itemId: json['itemId'] ?? '',
      itemName: json['itemName'] ?? '',
      quantity: json['quantity'] ?? 1,
      price: (json['price'] as num?)?.toDouble() ?? 0.0,
      notes: json['notes'],
    );
  }
}
