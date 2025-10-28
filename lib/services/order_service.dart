// services/order_service.dart
import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/foundation.dart';
import '../models/order_model.dart'; // your CustomerOrder model
import 'package:firebase_core/firebase_core.dart';


class OrderService {
  final FirebaseDatabase _database = FirebaseDatabase.instanceFor(
    app: Firebase.app(), // Default Firebase app
    databaseURL: 'https://marketingproj-968d4-default-rtdb.europe-west1.firebasedatabase.app/',
  );

  // Reference to the root
  DatabaseReference get _dbRef => _database.ref();


  /// Create a new order
  Future<void> createOrder(CustomerOrder order) async {
    try {
      await _dbRef.child('orders').child(order.id).set(order.toMap());
    } catch (e) {
      print('Error creating order: $e');
      throw Exception('Failed to create order');
    }
  }
  Future<void> deleteOrder(String orderId) async {
    try {
      await _dbRef.child('orders').child(orderId).remove();
      print('Order $orderId deleted successfully');
    } catch (e) {
      print('Error deleting order: $e');
      throw Exception('Failed to delete order');
    }
  }

  /// Get all orders for a restaurant (Realtime)
  Stream<List<CustomerOrder>> getOrdersForRestaurant(String restaurantId) {
    // Here we listen to the entire "orders" node, filter manually
    return _dbRef.child('orders').onValue.map((event) {
      final data = event.snapshot.value as Map<dynamic, dynamic>? ?? {};
      final List<CustomerOrder> orders = [];
      data.forEach((key, value) {
        final map = Map<String, dynamic>.from(value);
        if (map['restaurant']['id'] == restaurantId) {
          orders.add(CustomerOrder.fromMap(map));
        }
      });
      // sort by orderTime descending if needed
      orders.sort((a, b) => b.orderTime.compareTo(a.orderTime));
      return orders;
    });
  }

  /// Update order status
  Future<void> updateOrderStatus(String orderId, OrderStatus status) async {
    try {
      await _dbRef.child('orders/$orderId').update({
        'status': describeEnum(status),
      });
    } catch (e) {
      print('Error updating order status: $e');
      throw Exception('Failed to update order status');
    }
  }

  /// Assign order to driver
  Future<void> assignOrderToDriver(String orderId, String driverId, String driverName) async {
    try {
      await _dbRef.child('orders/$orderId').update({
        'status': describeEnum(OrderStatus.assignedToDriver),
        'driverId': driverId,
        'driverName': driverName,
      });
    } catch (e) {
      print('Error assigning order to driver: $e');
      throw Exception('Failed to assign order to driver');
    }
  }

  /// Get orders for a specific driver
  Stream<List<CustomerOrder>> getOrdersForDriver(String driverId) {
    return _dbRef.child('orders').onValue.map((event) {
      final data = event.snapshot.value as Map<dynamic, dynamic>? ?? {};
      final List<CustomerOrder> orders = [];
      data.forEach((key, value) {
        final map = Map<String, dynamic>.from(value);
        if (map['driverId'] == driverId) {
          orders.add(CustomerOrder.fromMap(map));
        }
      });
      orders.sort((a, b) => b.orderTime.compareTo(a.orderTime));
      return orders;
    });
  }
  Stream<List<CustomerOrder>> getAllOrders() {
    final ref = _dbRef.child('orders');

    return ref.onValue.map((event) {
      final data = event.snapshot.value as Map<dynamic, dynamic>? ?? {};
      final List<CustomerOrder> orders = [];

      data.forEach((key, value) {
        try {
          if (value is Map) {
            // Convert Map<dynamic, dynamic> to Map<String, dynamic>
            final map = Map<String, dynamic>.from(value);
            orders.add(CustomerOrder.fromMap(map));
          }
        } catch (e, st) {
          print('Error parsing order $key: $e\n$st');
        }
      });

      // Sort descending by orderTime
      orders.sort((a, b) => b.orderTime.compareTo(a.orderTime));
      return orders;
    });
  }


}
