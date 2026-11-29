// Live, signed-in orders with a timer that recomputes time-based status.
import 'dart:async';

import 'package:flutter/foundation.dart';

import 'package:food_delivery_app/features/order/data/firestore_service.dart';
import 'package:food_delivery_app/features/order/models/order.dart';

class OrdersProvider extends ChangeNotifier {
  OrdersProvider([FirestoreService? service])
    : _service = service ?? FirestoreService();

  static const Duration refreshInterval = Duration(seconds: 15);

  final FirestoreService _service;
  StreamSubscription<List<Order>>? _subscription;
  Timer? _timer;
  String? _userId;
  List<Order> _orders = <Order>[];
  bool _loading = false;
  String? _error;
  bool _disposed = false;

  List<Order> get orders => List<Order>.unmodifiable(_orders);
  List<Order> get activeOrders =>
      _orders.where((order) => order.status != OrderStatus.delivered).toList();
  List<Order> get pastOrders =>
      _orders.where((order) => order.status == OrderStatus.delivered).toList();
  bool get isLoading => _loading;
  String? get error => _error;

  Order? find(String orderId) {
    for (final order in _orders) {
      if (order.id == orderId) return order;
    }
    return null;
  }

  void listen(String userId, {bool force = false}) {
    if (_userId == userId && _subscription != null && !force) return;

    _cancelStream();
    _userId = userId;
    _loading = true;
    _error = null;
    notifyListeners();

    _subscription = _service
        .watchUserOrders(userId)
        .listen(
          (orders) {
            if (_disposed) return;
            _orders = orders;
            _loading = false;
            _error = null;
            notifyListeners();
          },
          onError: (Object error) {
            if (_disposed) return;
            _loading = false;
            _error = 'Orders could not be loaded.';
            notifyListeners();
          },
        );

    _timer ??= Timer.periodic(refreshInterval, (_) {
      if (_disposed || _orders.isEmpty) return;
      notifyListeners();
    });
  }

  void stop() {
    _cancelStream();
    _timer?.cancel();
    _timer = null;
    _userId = null;
    _orders = <Order>[];
    _loading = false;
    _error = null;
    notifyListeners();
  }

  void refresh() {
    final userId = _userId;
    if (userId == null) return;
    listen(userId, force: true);
  }

  Future<String> placeOrder({
    required String userId,
    required List<OrderItem> items,
    required double subtotal,
    required double deliveryFee,
    required double total,
    required String address,
    required String receiptText,
  }) {
    return _service.createOrder(
      userId: userId,
      items: items,
      subtotal: subtotal,
      deliveryFee: deliveryFee,
      total: total,
      address: address,
      receiptText: receiptText,
    );
  }

  Future<void> cancelOrder(String orderId) => _service.deleteOrder(orderId);

  void _cancelStream() {
    _subscription?.cancel();
    _subscription = null;
  }

  @override
  void dispose() {
    _disposed = true;
    _cancelStream();
    _timer?.cancel();
    super.dispose();
  }
}
