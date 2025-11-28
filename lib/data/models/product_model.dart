class ProductModel {
  final String id;
  final String name;
  final String description;
  final String shopId;
  final double basePriceUsd; 
  final double currentPriceBtc; 
  final String? imagePath;
  final DateTime lastPriceUpdate; 
  final DateTime createdAt;
  final DateTime updatedAt;

  ProductModel({
    required this.id,
    required this.name,
    required this.description,
    required this.shopId,
    required this.basePriceUsd,
    required this.currentPriceBtc,
    this.imagePath,
    required this.lastPriceUpdate,
    required this.createdAt,
    required this.updatedAt,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'shop_id': shopId,
      'base_price_usd': basePriceUsd,
      'current_price_btc': currentPriceBtc,
      'image_path': imagePath,
      'last_price_update': lastPriceUpdate.toIso8601String(),
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
    };
  }

  factory ProductModel.fromMap(Map<String, dynamic> map) {
    return ProductModel(
      id: map['id'] as String,
      name: map['name'] as String,
      description: map['description'] as String,
      shopId: map['shop_id'] as String,
      basePriceUsd: map['base_price_usd'] as double,
      currentPriceBtc: map['current_price_btc'] as double,
      imagePath: map['image_path'] as String?,
      lastPriceUpdate: DateTime.parse(map['last_price_update'] as String),
      createdAt: DateTime.parse(map['created_at'] as String),
      updatedAt: DateTime.parse(map['updated_at'] as String),
    );
  }

  ProductModel copyWith({
    String? id,
    String? name,
    String? description,
    String? shopId,
    double? basePriceUsd,
    double? currentPriceBtc,
    String? imagePath,
    DateTime? lastPriceUpdate,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return ProductModel(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      shopId: shopId ?? this.shopId,
      basePriceUsd: basePriceUsd ?? this.basePriceUsd,
      currentPriceBtc: currentPriceBtc ?? this.currentPriceBtc,
      imagePath: imagePath ?? this.imagePath,
      lastPriceUpdate: lastPriceUpdate ?? this.lastPriceUpdate,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  String toString() {
    return 'ProductModel(id: $id, name: $name, basePriceUsd: \$$basePriceUsd, currentPriceBtc: ₿$currentPriceBtc)';
  }
}
