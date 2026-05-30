import 'package:flutter/foundation.dart';
import 'api_service.dart';
import '../models/order_model.dart';

class OrderService extends ChangeNotifier {
  List<OrderModel> _orders = [];
  OrderModel? _currentOrder;

  List<OrderModel> get orders => _orders;
  OrderModel? get currentOrder => _currentOrder;

  Future<OrderModel> placeOrder({
    required List<Map<String, dynamic>> items,
    required double total,
    required String deliveryType,
    String? address,
  }) async {
    final data = await ApiService.post('/orders', {
      'items': items,
      'total': total,
      'delivery_type': deliveryType,
      'address': address,
    });
    _currentOrder = OrderModel.fromJson(data['order']);
    notifyListeners();
    return _currentOrder!;
  }

  Future<void> fetchOrders() async {
    final data = await ApiService.get('/orders');
    _orders = (data['orders'] as List).map((o) => OrderModel.fromJson(o)).toList();
    notifyListeners();
  }

  Future<void> trackOrder(String orderId) async {
    final data = await ApiService.get('/orders/$orderId');
    _currentOrder = OrderModel.fromJson(data['order']);
    notifyListeners();
  }
}
