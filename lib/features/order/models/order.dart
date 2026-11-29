// Persisted order model and time-based delivery status rules.
import 'package:cloud_firestore/cloud_firestore.dart' hide Order;

enum OrderStatus { preparing, onTheWay, delivered }

extension OrderStatusX on OrderStatus {
  String get label => switch (this) {
    OrderStatus.preparing => 'Preparing',
    OrderStatus.onTheWay => 'On the way',
    OrderStatus.delivered => 'Delivered',
  };

  static OrderStatus fromName(String? value) {
    for (final status in OrderStatus.values) {
      if (status.name == value) return status;
    }
    return OrderStatus.preparing;
  }
}

abstract final class OrderTiming {
  static const Duration preparingWindow = Duration(minutes: 2);
  static const Duration deliveryWindow = Duration(minutes: 5);
}

class OrderItem {
  const OrderItem({
    required this.name,
    required this.price,
    required this.quantity,
    required this.addOns,
    required this.imageUrl,
  });

  final String name;
  final double price;
  final int quantity;
  final List<String> addOns;
  final String imageUrl;

  double get lineTotal => price * quantity;

  Map<String, Object?> toMap() => <String, Object?>{
    'name': name,
    'price': price,
    'quantity': quantity,
    'addOns': addOns,
    'imageUrl': imageUrl,
  };

  factory OrderItem.fromMap(Map<String, dynamic> map) {
    return OrderItem(
      name: map['name'] as String? ?? '',
      price: _readDouble(map['price']),
      quantity: _readInt(map['quantity']),
      addOns: List<String>.from(
        (map['addOns'] as List<dynamic>? ?? const <dynamic>[]).map(
          (value) => value.toString(),
        ),
      ),
      imageUrl: map['imageUrl'] as String? ?? '',
    );
  }
}

class Order {
  const Order({
    required this.id,
    required this.userId,
    required this.items,
    required this.subtotal,
    required this.deliveryFee,
    required this.total,
    required this.address,
    required this.receiptText,
    required this.createdAt,
    this.storedStatus = OrderStatus.preparing,
  });

  final String id;
  final String userId;
  final List<OrderItem> items;
  final double subtotal;
  final double deliveryFee;
  final double total;
  final String address;
  final String receiptText;
  final DateTime? createdAt;
  final OrderStatus storedStatus;

  DateTime get placedAt => createdAt ?? DateTime.fromMillisecondsSinceEpoch(0);

  int get sortKey => placedAt.millisecondsSinceEpoch;

  OrderStatus get status => statusFrom(placedAt);

  String get shortId {
    final cleaned = id.replaceAll(RegExp(r'[^a-zA-Z0-9]'), '');
    final slice = cleaned.length > 6 ? cleaned.substring(0, 6) : cleaned;
    return '#${slice.toUpperCase()}';
  }

  String get itemsSummary {
    final labels = items
        .map((item) => '${item.quantity}x ${item.name}')
        .take(3)
        .toList();
    if (items.length > 3) labels.add('+${items.length - 3} more');
    return labels.join(', ');
  }

  static OrderStatus statusFrom(DateTime createdAt, [DateTime? now]) {
    final elapsed = (now ?? DateTime.now()).difference(createdAt);
    if (elapsed < OrderTiming.preparingWindow) return OrderStatus.preparing;
    if (elapsed < OrderTiming.deliveryWindow) return OrderStatus.onTheWay;
    return OrderStatus.delivered;
  }

  factory Order.fromDocument(DocumentSnapshot<Map<String, dynamic>> doc) {
    final data = doc.data() ?? <String, dynamic>{};
    final items = (data['items'] as List<dynamic>? ?? const <dynamic>[])
        .map(
          (value) => OrderItem.fromMap(
            Map<String, dynamic>.from(value as Map<dynamic, dynamic>),
          ),
        )
        .toList();

    return Order(
      id: doc.id,
      userId: data['userId'] as String? ?? '',
      items: items,
      subtotal: _readDouble(data['subtotal']),
      deliveryFee: _readDouble(data['deliveryFee']),
      total: _readDouble(data['total']),
      address: data['address'] as String? ?? '',
      receiptText: data['receiptText'] as String? ?? '',
      createdAt: _readDate(data['createdAt']),
      storedStatus: OrderStatusX.fromName(data['status'] as String?),
    );
  }
}

double _readDouble(Object? value) => value is num ? value.toDouble() : 0.0;

int _readInt(Object? value) => value is num ? value.toInt() : 0;

DateTime? _readDate(Object? value) {
  if (value is Timestamp) return value.toDate();
  if (value is DateTime) return value;
  return null;
}
