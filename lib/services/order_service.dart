import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:liversnack/models/order_model.dart';

class OrderService {
  final FirebaseFirestore _firebaseFirestore = FirebaseFirestore.instance;

  // Create new order
  Future<OrderModel?> createOrder({
    required String customerId,
    required String restaurantId,
    required List<OrderItem> items,
    required double totalPrice,
    required double deliveryFee,
    required String deliveryAddress,
    required double latitude,
    required double longitude,
    required String paymentMethod,
    String notes = '',
  }) async {
    try {
      double tax = (totalPrice * 0.1); // 10% tax
      
      OrderModel order = OrderModel(
        orderId: DateTime.now().millisecondsSinceEpoch.toString(),
        customerId: customerId,
        restaurantId: restaurantId,
        items: items,
        totalPrice: totalPrice,
        deliveryFee: deliveryFee,
        tax: tax,
        status: 'pending',
        deliveryAddress: deliveryAddress,
        latitude: latitude,
        longitude: longitude,
        paymentMethod: paymentMethod,
        isPaid: false,
        createdAt: DateTime.now(),
        notes: notes,
      );

      await _firebaseFirestore
          .collection('orders')
          .doc(order.orderId)
          .set(order.toJson());

      return order;
    } catch (e) {
      print('Create order error: $e');
      return null;
    }
  }

  // Get user orders
  Future<List<OrderModel>> getUserOrders(String userId) async {
    try {
      QuerySnapshot snapshot = await _firebaseFirestore
          .collection('orders')
          .where('customerId', isEqualTo: userId)
          .orderBy('createdAt', descending: true)
          .get();

      return snapshot.docs
          .map((doc) => OrderModel.fromJson(doc.data() as Map<String, dynamic>))
          .toList();
    } catch (e) {
      print('Get user orders error: $e');
      return [];
    }
  }

  // Update order status
  Future<bool> updateOrderStatus({
    required String orderId,
    required String status,
    String? driverId,
  }) async {
    try {
      Map<String, dynamic> updateData = {'status': status};
      if (driverId != null) {
        updateData['driverId'] = driverId;
      }
      if (status == 'on_way') {
        updateData['estimatedDelivery'] = DateTime.now().add(Duration(minutes: 30)).toIso8601String();
      }

      await _firebaseFirestore
          .collection('orders')
          .doc(orderId)
          .update(updateData);
      return true;
    } catch (e) {
      print('Update order status error: $e');
      return false;
    }
  }

  // Mark order as paid
  Future<bool> markOrderAsPaid(String orderId) async {
    try {
      await _firebaseFirestore
          .collection('orders')
          .doc(orderId)
          .update({'isPaid': true});
      return true;
    } catch (e) {
      print('Mark as paid error: $e');
      return false;
    }
  }

  // Get order details
  Future<OrderModel?> getOrderDetails(String orderId) async {
    try {
      DocumentSnapshot doc = await _firebaseFirestore
          .collection('orders')
          .doc(orderId)
          .get();

      if (doc.exists) {
        return OrderModel.fromJson(doc.data() as Map<String, dynamic>);
      }
      return null;
    } catch (e) {
      print('Get order details error: $e');
      return null;
    }
  }

  // Stream for real-time order updates
  Stream<OrderModel?> streamOrderUpdates(String orderId) {
    return _firebaseFirestore
        .collection('orders')
        .doc(orderId)
        .snapshots()
        .map((doc) {
          if (doc.exists) {
            return OrderModel.fromJson(doc.data() as Map<String, dynamic>);
          }
          return null;
        });
  }
}
