import 'package:flutter/foundation.dart';
import 'package:pulsenow_flutter/utils/result.dart';

import '../models/market_data_model.dart';
import '../services/api_service.dart';

class MarketDataProvider with ChangeNotifier {
  final ApiService _apiService = ApiService();

  List<MarketData> _marketData = [];
  List<MarketData> _unmutableMarketData = [];
  bool _isLoading = false;
  String? _error;

  List<MarketData> get marketData => _marketData;
  bool get isLoading => _isLoading;
  String? get error => _error;

  // TODO: Implement loadMarketData() method
  // This should:
  // 1. Set _isLoading = true and _error = null
  // 2. Call notifyListeners()
  // 3. Call _apiService.getMarketData()
  // 4. Convert the response to List<MarketData> using MarketData.fromJson
  // 5. Set _marketData with the result
  // 6. Handle errors by setting _error
  // 7. Set _isLoading = false
  // 8. Call notifyListeners() again

  Future<void> loadMarketData() async {
    _isLoading = true;
    _error = null;
    notifyListeners();
    try {
      // call get market data from api service
      final result = await _apiService.getMarketData();

      // handle result using pattern matching
      switch (result) {
        case Ok<List<MarketData>>():
          _marketData = result.value;

          // save a copy of unmutable data for search and sort operations
          _unmutableMarketData = result.value;
          break;
        case Error<List<MarketData>>():
          _error = result.error.toString();
          break;
      }
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Search data based on query
  void searchData(String query) {
    if (query.isEmpty) {
      _marketData = _unmutableMarketData;
    } else {
      _marketData = _unmutableMarketData
          .where(
              (data) => data.symbol.toLowerCase().contains(query.toLowerCase()))
          .toList();
    }
    notifyListeners();
  }

  // Sort data based on label and order
  void sortData(String label, bool descending) {
    _marketData.sort((a, b) {
      int comparison = 0;
      switch (label) {
        case 'symbol':
          comparison = a.symbol.compareTo(b.symbol);
          break;
        case 'price':
          comparison = a.price.compareTo(b.price);
          break;
        case 'market_cap':
          comparison = a.marketCap.compareTo(b.marketCap);
          break;
        case 'change_24h':
          comparison = a.change24h.compareTo(b.change24h);
          break;
      }
      return descending ? -comparison : comparison;
    });
    notifyListeners();
  }
}
