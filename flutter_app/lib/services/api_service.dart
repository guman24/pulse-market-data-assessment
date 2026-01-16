import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:pulsenow_flutter/models/market_data_model.dart';
import 'package:pulsenow_flutter/utils/app_exception.dart';
import 'package:pulsenow_flutter/utils/result.dart';

import '../utils/constants.dart';

class ApiService {
  static const String baseUrl = AppConstants.baseUrl;

  Future<Result<List<MarketData>>> getMarketData() async {
    try {
      await Future.delayed(
          const Duration(seconds: 2)); // simulate network delay
      final response = await http
          .get(Uri.parse('$baseUrl${AppConstants.marketDataEndpoint}'));
      if (response.statusCode == 200) {
        final jsonData = response.body;
        final List<dynamic> dataList = jsonDecode(jsonData)['data'];
        final marketDataList =
            dataList.map((data) => MarketData.fromJson(data)).toList();
        return Result.ok(marketDataList);
      } else {
        return Result.error(
          DataException('Failed to load market data: ${response.statusCode}'),
        );
      }
    } catch (error) {
      return Result.error(
        DataException('Data Error: $error'),
      );
    }
  }
}
