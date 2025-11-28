class AppConstants {
  static const String appName = 'ShopVerse';
  static const String appVersion = '1.0.0';

  static const String bitcoinApiUrl =
      'https://api.coingecko.com/api/v3/simple/price?ids=bitcoin&vs_currencies=usd';
  static const Duration bitcoinUpdateInterval = Duration(seconds: 30);

  static const double stableThresholdPercent = 0.5;
  static const double lootBoxTriggerPercent = 3.0; 

  static const String roleAdmin = 'admin';
  static const String roleMerchant = 'merchant';
  static const String roleClient = 'client';

  static const String databaseName = 'shopverse.db';
  static const int databaseVersion = 1;

  static const String tableUsers = 'users';
  static const String tableShops = 'shops';
  static const String tableProducts = 'products';
  static const String tableOrders = 'orders';
  static const String tableOrderItems = 'order_items';
  static const String tableFavorites = 'favorites';

  static const String keyUserId = 'user_id';
  static const String keyUserRole = 'user_role';
  static const String keyIsLoggedIn = 'is_logged_in';
  static const String keyLastBtcPrice = 'last_btc_price';

  static const String notificationChannelId = 'shopverse_channel';
  static const String notificationChannelName = 'ShopVerse Notifications';
  static const String notificationChannelDescription =
      'Notifications for orders and sales';

  static const String imageStoragePath = 'product_images';

  static const double defaultLatitude = 48.8566; 
  static const double defaultLongitude = 2.3522;
  static const double defaultZoom = 12.0;

  static const int colorGreen = 0xFF4CAF50; 
  static const int colorRed = 0xFFF44336; 
  static const int colorYellow = 0xFFFFC107; 
  static const int colorPrimary = 0xFF6200EE;

  static const int itemsPerPage = 20;

  static const String errorNetwork = 'Erreur réseau. Vérifiez votre connexion.';
  static const String errorBitcoinApi =
      'Impossible de récupérer le prix du Bitcoin.';
  static const String errorAuth = 'Erreur d\'authentification.';
  static const String errorGeneric = 'Une erreur est survenue.';
}
