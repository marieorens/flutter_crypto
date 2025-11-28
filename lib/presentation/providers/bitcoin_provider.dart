import 'package:flutter/foundation.dart';
import '../../data/services/bitcoin_service.dart';

class BitcoinProvider with ChangeNotifier {
  final BitcoinService _bitcoinService = BitcoinService.instance;

  double? _currentPrice;
  double? _previousPrice;
  BitcoinTrend _currentTrend = BitcoinTrend.stable;
  DateTime? _lastUpdateTime;
  bool _isLoading = true;

  double? get currentPrice => _currentPrice;
  double? get previousPrice => _previousPrice;
  BitcoinTrend get currentTrend => _currentTrend;
  DateTime? get lastUpdateTime => _lastUpdateTime;
  bool get isLoading => _isLoading;

  BitcoinProvider() {
    _initialize();
  }

  void _initialize() {
    _bitcoinService.addListener(_onPriceUpdate);

    _bitcoinService.startPriceUpdates();
  }

  void _onPriceUpdate(double price, BitcoinTrend trend) {
    _currentPrice = price;
    _previousPrice = _bitcoinService.previousPrice;
    _currentTrend = trend;
    _lastUpdateTime = _bitcoinService.lastUpdateTime;
    _isLoading = false;
    notifyListeners();
  }

  double getPercentageChange() {
    return _bitcoinService.getPercentageChange();
  }

  double convertUsdToBtc(double usdAmount) {
    return _bitcoinService.convertUsdToBtc(usdAmount);
  }

  double convertBtcToUsd(double btcAmount) {
    return _bitcoinService.convertBtcToUsd(btcAmount);
  }

  int getTrendColor() {
    return _bitcoinService.getTrendColor();
  }

  String getTrendIcon() {
    return _bitcoinService.getTrendIcon();
  }

  bool canUpdatePrices() {
    return _bitcoinService.canUpdatePrices();
  }

  bool hasDroppedSignificantly() {
    return _bitcoinService.hasDroppedSignificantly();
  }

  @override
  void dispose() {
    _bitcoinService.removeListener(_onPriceUpdate);
    super.dispose();
  }
}
