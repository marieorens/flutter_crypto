import 'dart:async';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import '../../core/constants/app_constants.dart';

enum BitcoinTrend { up, down, stable }

class BitcoinService {
  static final BitcoinService instance = BitcoinService._init();
  BitcoinService._init();

  Timer? _timer;
  double? _currentPrice;
  double? _previousPrice;
  BitcoinTrend _currentTrend = BitcoinTrend.stable;
  DateTime? _lastUpdateTime;
  bool _hasUpdatedThisCycle = false;

  final List<Function(double, BitcoinTrend)> _listeners = [];

  double? get currentPrice => _currentPrice;
  double? get previousPrice => _previousPrice;
  BitcoinTrend get currentTrend => _currentTrend;
  DateTime? get lastUpdateTime => _lastUpdateTime;

  void startPriceUpdates() {
    fetchBitcoinPrice();

    _timer = Timer.periodic(AppConstants.bitcoinUpdateInterval, (timer) {
      fetchBitcoinPrice();
      _hasUpdatedThisCycle = false;
    });
  }

  void stopPriceUpdates() {
    _timer?.cancel();
    _timer = null;
  }

  void addListener(Function(double, BitcoinTrend) callback) {
    _listeners.add(callback);
  }

  void removeListener(Function(double, BitcoinTrend) callback) {
    _listeners.remove(callback);
  }

  void _notifyListeners() {
    if (_currentPrice != null) {
      for (var listener in _listeners) {
        listener(_currentPrice!, _currentTrend);
      }
    }
  }

  Future<void> fetchBitcoinPrice() async {
    try {
      final response = await http
          .get(Uri.parse(AppConstants.bitcoinApiUrl))
          .timeout(const Duration(seconds: 10));

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final newPrice = (data['bitcoin']['usd'] as num).toDouble();

        _previousPrice = _currentPrice;
        _currentPrice = newPrice;
        _lastUpdateTime = DateTime.now();

        _detectTrend();

        await _saveLastPrice(newPrice);

        _notifyListeners();

        print('Bitcoin price updated: \$$newPrice (Trend: $_currentTrend)');
      } else {
        print('Failed to fetch Bitcoin price: ${response.statusCode}');
        await _loadLastPrice(); 
      }
    } catch (e) {
      print('Error fetching Bitcoin price: $e');
      await _loadLastPrice(); 
    }
  }

  void _detectTrend() {
    if (_previousPrice == null || _currentPrice == null) {
      _currentTrend = BitcoinTrend.stable;
      return;
    }

    final percentChange =
        ((_currentPrice! - _previousPrice!) / _previousPrice!) * 100;

    if (percentChange > AppConstants.stableThresholdPercent) {
      _currentTrend = BitcoinTrend.up;
    } else if (percentChange < -AppConstants.stableThresholdPercent) {
      _currentTrend = BitcoinTrend.down;
    } else {
      _currentTrend = BitcoinTrend.stable;
    }
  }

  double getPercentageChange() {
    if (_previousPrice == null || _currentPrice == null) return 0.0;
    return ((_currentPrice! - _previousPrice!) / _previousPrice!) * 100;
  }

  bool canUpdatePrices() {
    if (_hasUpdatedThisCycle) {
      return false;
    }
    _hasUpdatedThisCycle = true;
    return true;
  }

  double convertUsdToBtc(double usdAmount) {
    if (_currentPrice == null || _currentPrice == 0) {
      return 0.0;
    }
    return usdAmount / _currentPrice!;
  }

  double convertBtcToUsd(double btcAmount) {
    if (_currentPrice == null) {
      return 0.0;
    }
    return btcAmount * _currentPrice!;
  }

  bool hasDroppedSignificantly() {
    final percentChange = getPercentageChange();
    return percentChange < -AppConstants.lootBoxTriggerPercent;
  }

  Future<void> _saveLastPrice(double price) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setDouble(AppConstants.keyLastBtcPrice, price);
  }

  Future<void> _loadLastPrice() async {
    final prefs = await SharedPreferences.getInstance();
    final lastPrice = prefs.getDouble(AppConstants.keyLastBtcPrice);

    if (lastPrice != null && _currentPrice == null) {
      _currentPrice = lastPrice;
      _currentTrend = BitcoinTrend.stable;
      print(' Loaded cached Bitcoin price: \$$lastPrice');
    }
  }

  int getTrendColor() {
    switch (_currentTrend) {
      case BitcoinTrend.up:
        return AppConstants.colorGreen;
      case BitcoinTrend.down:
        return AppConstants.colorRed;
      case BitcoinTrend.stable:
        return AppConstants.colorYellow;
    }
  }

  String getTrendIcon() {
    switch (_currentTrend) {
      case BitcoinTrend.up:
        return '📈';
      case BitcoinTrend.down:
        return '📉';
      case BitcoinTrend.stable:
        return '➡️';
    }
  }

  void dispose() {
    stopPriceUpdates();
    _listeners.clear();
  }
}
