import 'package:flutter/foundation.dart';
import 'menu_model.dart';
import 'restaurant_model.dart';
import 'location_model.dart';

enum OrderStatus {
  pending,
  confirmed,
  preparing,
  ready,
  assignedToDriver,
  pickedUp,
  delivered,
  cancelled
}

class CustomerOrder {
  final String id;
  final String customerName;
  final String customerPhone;
  final List<MenuItem> items;
  final int totalPrice;
  final Restaurant restaurant;
  final UserLocation deliveryLocation;
  final String paymentMethod;
  final String? notes;
  final DateTime orderTime;
  OrderStatus status;
  String? driverId;
  String? driverName;

  CustomerOrder({
    required this.id,
    required this.customerName,
    required this.customerPhone,
    required this.items, // ✅
    required this.totalPrice,
    required this.restaurant,
    required this.deliveryLocation,
    required this.paymentMethod,
    this.notes,
    required this.orderTime,
    this.status = OrderStatus.pending,
    this.driverId,
    this.driverName,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'customerName': customerName,
      'customerPhone': customerPhone,
      'totalPrice': totalPrice,
      'paymentMethod': paymentMethod,
      'notes': notes,
      'orderTime': orderTime.toIso8601String(),
      'status': describeEnum(status),
      'deliveryLocation': deliveryLocation.toMap(),
      'restaurant': restaurant.toMap(),
      'items': items.map((item) => item.toMap()).toList(), // ✅ must be here
    };
  }
  factory CustomerOrder.fromMap(Map<String, dynamic> map) {
    return CustomerOrder(
      id: map['id'] ?? '',
      customerName: map['customerName'] ?? '',
      customerPhone: map['customerPhone'] ?? '',
      totalPrice: map['totalPrice'] ?? 0,
      paymentMethod: map['paymentMethod'] ?? '',
      notes: map['notes'],
      orderTime: DateTime.parse(map['orderTime']),
      status: OrderStatus.values.firstWhere(
              (e) => describeEnum(e) == map['status'],
          orElse: () => OrderStatus.pending),
      deliveryLocation: UserLocation(
        latitude: map['deliveryLocation']['latitude'] ?? 0,
        longitude: map['deliveryLocation']['longitude'] ?? 0,
        address: map['deliveryLocation']['address'] ?? '',
      ),
      restaurant: Restaurant.fromMap(Map<String, dynamic>.from(map['restaurant'])),
      items: (map['items'] as List<dynamic>?)
          ?.map((item) => MenuItem.fromMap(Map<String, dynamic>.from(item)))
          .toList() ??
          [],
    );
  }

}
