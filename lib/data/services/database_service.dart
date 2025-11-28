import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../../core/constants/app_constants.dart';
import '../models/user_model.dart';
import '../models/shop_model.dart';
import '../models/product_model.dart';
import '../models/order_model.dart';

class DatabaseService {
  static final DatabaseService instance = DatabaseService._init();
  static Database? _database;

  DatabaseService._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB(AppConstants.databaseName);
    return _database!;
  }

  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);

    return await openDatabase(
      path,
      version: AppConstants.databaseVersion,
      onCreate: _createDB,
    );
  }

  Future<void> _createDB(Database db, int version) async {
    const idType = 'TEXT PRIMARY KEY';
    const textType = 'TEXT NOT NULL';
    const textTypeNullable = 'TEXT';
    const realType = 'REAL NOT NULL';
    const intType = 'INTEGER NOT NULL';

    await db.execute('''
      CREATE TABLE ${AppConstants.tableUsers} (
        id $idType,
        email $textType,
        display_name $textTypeNullable,
        role $textType,
        photo_url $textTypeNullable,
        created_at $textType,
        updated_at $textType
      )
    ''');

    await db.execute('''
      CREATE TABLE ${AppConstants.tableShops} (
        id $idType,
        name $textType,
        description $textType,
        merchant_id $textType,
        latitude $realType,
        longitude $realType,
        address $textTypeNullable,
        image_url $textTypeNullable,
        created_at $textType,
        updated_at $textType,
        FOREIGN KEY (merchant_id) REFERENCES ${AppConstants.tableUsers} (id) ON DELETE CASCADE
      )
    ''');

    await db.execute('''
      CREATE TABLE ${AppConstants.tableProducts} (
        id $idType,
        name $textType,
        description $textType,
        shop_id $textType,
        base_price_usd $realType,
        current_price_btc $realType,
        image_path $textTypeNullable,
        last_price_update $textType,
        created_at $textType,
        updated_at $textType,
        FOREIGN KEY (shop_id) REFERENCES ${AppConstants.tableShops} (id) ON DELETE CASCADE
      )
    ''');

    await db.execute('''
      CREATE TABLE ${AppConstants.tableOrders} (
        id $idType,
        client_id $textType,
        shop_id $textType,
        total_price_btc $realType,
        btc_price_at_purchase $realType,
        status $textType,
        created_at $textType,
        updated_at $textType,
        FOREIGN KEY (client_id) REFERENCES ${AppConstants.tableUsers} (id) ON DELETE CASCADE,
        FOREIGN KEY (shop_id) REFERENCES ${AppConstants.tableShops} (id) ON DELETE CASCADE
      )
    ''');

    await db.execute('''
      CREATE TABLE ${AppConstants.tableOrderItems} (
        id $idType,
        order_id $textType,
        product_id $textType,
        product_name $textType,
        quantity $intType,
        price_btc_per_unit $realType,
        FOREIGN KEY (order_id) REFERENCES ${AppConstants.tableOrders} (id) ON DELETE CASCADE
      )
    ''');

    await db.execute('''
      CREATE TABLE ${AppConstants.tableFavorites} (
        id $idType,
        user_id $textType,
        shop_id $textType,
        created_at $textType,
        FOREIGN KEY (user_id) REFERENCES ${AppConstants.tableUsers} (id) ON DELETE CASCADE,
        FOREIGN KEY (shop_id) REFERENCES ${AppConstants.tableShops} (id) ON DELETE CASCADE
      )
    ''');

    await db.execute(
        'CREATE INDEX idx_shops_merchant ON ${AppConstants.tableShops}(merchant_id)');
    await db.execute(
        'CREATE INDEX idx_products_shop ON ${AppConstants.tableProducts}(shop_id)');
    await db.execute(
        'CREATE INDEX idx_orders_client ON ${AppConstants.tableOrders}(client_id)');
    await db.execute(
        'CREATE INDEX idx_favorites_user ON ${AppConstants.tableFavorites}(user_id)');
  }

  // ========== USER CRUD ==========
  Future<void> createUser(UserModel user) async {
    final db = await instance.database;
    await db.insert(AppConstants.tableUsers, user.toMap());
  }

  Future<UserModel?> getUserById(String id) async {
    final db = await instance.database;
    final maps = await db.query(
      AppConstants.tableUsers,
      where: 'id = ?',
      whereArgs: [id],
    );

    if (maps.isNotEmpty) {
      return UserModel.fromMap(maps.first);
    }
    return null;
  }

  Future<UserModel?> getUserByEmail(String email) async {
    final db = await instance.database;
    final maps = await db.query(
      AppConstants.tableUsers,
      where: 'email = ?',
      whereArgs: [email],
    );

    if (maps.isNotEmpty) {
      return UserModel.fromMap(maps.first);
    }
    return null;
  }

  Future<List<UserModel>> getAllUsers() async {
    final db = await instance.database;
    final result = await db.query(AppConstants.tableUsers);
    return result.map((map) => UserModel.fromMap(map)).toList();
  }

  Future<List<UserModel>> getUsersByRole(String role) async {
    final db = await instance.database;
    final result = await db.query(
      AppConstants.tableUsers,
      where: 'role = ?',
      whereArgs: [role],
    );
    return result.map((map) => UserModel.fromMap(map)).toList();
  }

  Future<void> updateUser(UserModel user) async {
    final db = await instance.database;
    await db.update(
      AppConstants.tableUsers,
      user.toMap(),
      where: 'id = ?',
      whereArgs: [user.id],
    );
  }

  Future<void> deleteUser(String id) async {
    final db = await instance.database;
    await db.delete(
      AppConstants.tableUsers,
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  // ========== SHOP CRUD ==========
  Future<void> createShop(ShopModel shop) async {
    final db = await instance.database;
    await db.insert(AppConstants.tableShops, shop.toMap());
  }

  Future<ShopModel?> getShopById(String id) async {
    final db = await instance.database;
    final maps = await db.query(
      AppConstants.tableShops,
      where: 'id = ?',
      whereArgs: [id],
    );

    if (maps.isNotEmpty) {
      return ShopModel.fromMap(maps.first);
    }
    return null;
  }

  Future<List<ShopModel>> getAllShops() async {
    final db = await instance.database;
    final result = await db.query(AppConstants.tableShops);
    return result.map((map) => ShopModel.fromMap(map)).toList();
  }

  Future<List<ShopModel>> getShopsByMerchant(String merchantId) async {
    final db = await instance.database;
    final result = await db.query(
      AppConstants.tableShops,
      where: 'merchant_id = ?',
      whereArgs: [merchantId],
    );
    return result.map((map) => ShopModel.fromMap(map)).toList();
  }

  Future<void> updateShop(ShopModel shop) async {
    final db = await instance.database;
    await db.update(
      AppConstants.tableShops,
      shop.toMap(),
      where: 'id = ?',
      whereArgs: [shop.id],
    );
  }

  Future<void> deleteShop(String id) async {
    final db = await instance.database;
    await db.delete(
      AppConstants.tableShops,
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  // ========== PRODUCT CRUD ==========
  Future<void> createProduct(ProductModel product) async {
    final db = await instance.database;
    await db.insert(AppConstants.tableProducts, product.toMap());
  }

  Future<ProductModel?> getProductById(String id) async {
    final db = await instance.database;
    final maps = await db.query(
      AppConstants.tableProducts,
      where: 'id = ?',
      whereArgs: [id],
    );

    if (maps.isNotEmpty) {
      return ProductModel.fromMap(maps.first);
    }
    return null;
  }

  Future<List<ProductModel>> getAllProducts() async {
    final db = await instance.database;
    final result = await db.query(AppConstants.tableProducts);
    return result.map((map) => ProductModel.fromMap(map)).toList();
  }

  Future<List<ProductModel>> getProductsByShop(String shopId) async {
    final db = await instance.database;
    final result = await db.query(
      AppConstants.tableProducts,
      where: 'shop_id = ?',
      whereArgs: [shopId],
    );
    return result.map((map) => ProductModel.fromMap(map)).toList();
  }

  Future<void> updateProduct(ProductModel product) async {
    final db = await instance.database;
    await db.update(
      AppConstants.tableProducts,
      product.toMap(),
      where: 'id = ?',
      whereArgs: [product.id],
    );
  }

  Future<void> deleteProduct(String id) async {
    final db = await instance.database;
    await db.delete(
      AppConstants.tableProducts,
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  Future<void> updateAllProductsPrices(
      List<ProductModel> updatedProducts) async {
    final db = await instance.database;
    final batch = db.batch();

    for (var product in updatedProducts) {
      batch.update(
        AppConstants.tableProducts,
        product.toMap(),
        where: 'id = ?',
        whereArgs: [product.id],
      );
    }

    await batch.commit(noResult: true);
  }

  // ========== ORDER CRUD ==========
  Future<void> createOrder(OrderModel order) async {
    final db = await instance.database;
    await db.insert(AppConstants.tableOrders, order.toMap());
  }

  Future<void> createOrderItem(OrderItemModel item) async {
    final db = await instance.database;
    await db.insert(AppConstants.tableOrderItems, item.toMap());
  }

  Future<OrderModel?> getOrderById(String id) async {
    final db = await instance.database;
    final maps = await db.query(
      AppConstants.tableOrders,
      where: 'id = ?',
      whereArgs: [id],
    );

    if (maps.isNotEmpty) {
      return OrderModel.fromMap(maps.first);
    }
    return null;
  }

  Future<List<OrderModel>> getAllOrders() async {
    final db = await instance.database;
    final result = await db.query(AppConstants.tableOrders,
        orderBy: 'created_at DESC');
    return result.map((map) => OrderModel.fromMap(map)).toList();
  }

  Future<List<OrderModel>> getOrdersByClient(String clientId) async {
    final db = await instance.database;
    final result = await db.query(
      AppConstants.tableOrders,
      where: 'client_id = ?',
      whereArgs: [clientId],
      orderBy: 'created_at DESC',
    );
    return result.map((map) => OrderModel.fromMap(map)).toList();
  }

  Future<List<OrderModel>> getOrdersByShop(String shopId) async {
    final db = await instance.database;
    final result = await db.query(
      AppConstants.tableOrders,
      where: 'shop_id = ?',
      whereArgs: [shopId],
      orderBy: 'created_at DESC',
    );
    return result.map((map) => OrderModel.fromMap(map)).toList();
  }

  Future<List<OrderItemModel>> getOrderItems(String orderId) async {
    final db = await instance.database;
    final result = await db.query(
      AppConstants.tableOrderItems,
      where: 'order_id = ?',
      whereArgs: [orderId],
    );
    return result.map((map) => OrderItemModel.fromMap(map)).toList();
  }

  Future<void> updateOrder(OrderModel order) async {
    final db = await instance.database;
    await db.update(
      AppConstants.tableOrders,
      order.toMap(),
      where: 'id = ?',
      whereArgs: [order.id],
    );
  }

  Future<void> deleteOrder(String id) async {
    final db = await instance.database;
    await db.delete(
      AppConstants.tableOrders,
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  // ========== FAVORITES ==========
  Future<void> addFavorite(String userId, String shopId) async {
    final db = await instance.database;
    await db.insert(AppConstants.tableFavorites, {
      'id': '${userId}_$shopId',
      'user_id': userId,
      'shop_id': shopId,
      'created_at': DateTime.now().toIso8601String(),
    });
  }

  Future<void> removeFavorite(String userId, String shopId) async {
    final db = await instance.database;
    await db.delete(
      AppConstants.tableFavorites,
      where: 'user_id = ? AND shop_id = ?',
      whereArgs: [userId, shopId],
    );
  }

  Future<bool> isFavorite(String userId, String shopId) async {
    final db = await instance.database;
    final result = await db.query(
      AppConstants.tableFavorites,
      where: 'user_id = ? AND shop_id = ?',
      whereArgs: [userId, shopId],
    );
    return result.isNotEmpty;
  }

  Future<List<String>> getFavoriteShopIds(String userId) async {
    final db = await instance.database;
    final result = await db.query(
      AppConstants.tableFavorites,
      columns: ['shop_id'],
      where: 'user_id = ?',
      whereArgs: [userId],
    );
    return result.map((map) => map['shop_id'] as String).toList();
  }

  Future<void> close() async {
    final db = await instance.database;
    db.close();
  }
}
