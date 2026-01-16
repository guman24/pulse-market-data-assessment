import 'package:flutter/material.dart';
import 'package:pulsenow_flutter/utils/json_extension.dart';

class MarketData {
  final String symbol;
  final String description;
  final double price;
  final double change24h;
  final double changePercent24h;
  final int volume;
  final int high24h;
  final int low24h;
  final int marketCap;
  final String lastUpdated;
  MarketData({
    required this.symbol,
    required this.description,
    required this.price,
    required this.change24h,
    required this.changePercent24h,
    required this.volume,
    required this.high24h,
    required this.low24h,
    required this.marketCap,
    required this.lastUpdated,
  });

  factory MarketData.fromJson(Map<String, dynamic> json) {
    return MarketData(
      symbol: json.getStringFromJson('symbol'),
      description: json.getStringFromJson('description'),
      price: json.getDoubleFromJson('price'),
      change24h: json.getDoubleFromJson('change24h'),
      changePercent24h: json.getDoubleFromJson('changePercent24h'),
      volume: json.getIntFromJson('volume'),
      high24h: json.getIntFromJson('high24h'),
      low24h: json.getIntFromJson('low24h'),
      marketCap: json.getIntFromJson('marketCap'),
      lastUpdated: json.getStringFromJson('lastUpdated'),
    );
  }

  MarketData copyWith({
    String? symbol,
    String? description,
    double? price,
    double? change24h,
    double? changePercent24h,
    int? volume,
    int? high24h,
    int? low24h,
    int? marketCap,
    String? lastUpdated,
  }) {
    return MarketData(
      symbol: symbol ?? this.symbol,
      description: description ?? this.description,
      price: price ?? this.price,
      change24h: change24h ?? this.change24h,
      changePercent24h: changePercent24h ?? this.changePercent24h,
      volume: volume ?? this.volume,
      high24h: high24h ?? this.high24h,
      low24h: low24h ?? this.low24h,
      marketCap: marketCap ?? this.marketCap,
      lastUpdated: lastUpdated ?? this.lastUpdated,
    );
  }
}

extension MarketDataModelx on MarketData {
  Color get change24Color => change24h >= 0 ? Colors.green : Colors.red;
}
