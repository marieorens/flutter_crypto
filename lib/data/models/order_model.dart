class OrderModel {
  final String id;
  final String clientId;
  final String shopId;
  final double totalPriceBtc; 
  final double btcPriceAtPurchase; 
  final String status; 
  final DateTime createdAt;
  final DateTime updatedAt;

  OrderModel({
    required this.id,
    required this.clientId,
    required this.shopId,
    required this.totalPriceBtc,
    required this.btcPriceAtPurchase,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'client_id': clientId,
      'shop_id': shopId,
      'total_price_btc': totalPriceBtc,
      'btc_price_at_purchase': btcPriceAtPurchase,
      'status': status,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
    };
  }

  factory OrderModel.fromMap(Map<String, dynamic> map) {
    return OrderModel(
      id: map['id'] as String,
      clientId: map['client_id'] as String,
      shopId: map['shop_id'] as String,
      totalPriceBtc: map['total_price_btc'] as double,
      btcPriceAtPurchase: map['btc_price_at_purchase'] as double,
      status: map['status'] as String,
      createdAt: DateTime.parse(map['created_at'] as String),
      updatedAt: DateTime.parse(map['updated_at'] as String),
    );
  }

  OrderModel copyWith({
    String? id,
    String? clientId,
    String? shopId,
    double? totalPriceBtc,
    double? btcPriceAtPurchase,
    String? status,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return OrderModel(
      id: id ?? this.id,
      clientId: clientId ?? this.clientId,
      shopId: shopId ?? this.shopId,
      totalPriceBtc: totalPriceBtc ?? this.totalPriceBtc,
      btcPriceAtPurchase: btcPriceAtPurchase ?? this.btcPriceAtPurchase,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  String toString() {
    return 'OrderModel(id: $id, totalPriceBtc: ₿$totalPriceBtc, status: $status)';
  }
}

class OrderItemModel {
  final String id;
  final String orderId;
  final String productId;
  final String productName;
  final int quantity;
  final double priceBtcPerUnit;

  OrderItemModel({
    required this.id,
    required this.orderId,
    required this.productId,
    required this.productName,
    required this.quantity,
    required this.priceBtcPerUnit,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'order_id': orderId,
      'product_id': productId,
      'product_name': productName,
      'quantity': quantity,
      'price_btc_per_unit': priceBtcPerUnit,
    };
  }

  factory OrderItemModel.fromMap(Map<String, dynamic> map) {
    return OrderItemModel(
      id: map['id'] as String,
      orderId: map['order_id'] as String,
      productId: map['product_id'] as String,
      productName: map['product_name'] as String,
      quantity: map['quantity'] as int,
      priceBtcPerUnit: map['price_btc_per_unit'] as double,
    );
  }

  @override
  String toString() {
    return 'OrderItemModel(productName: $productName, quantity: $quantity)';
  }
}
