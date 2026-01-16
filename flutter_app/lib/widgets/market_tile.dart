import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:pulsenow_flutter/models/market_data_model.dart';
import 'package:pulsenow_flutter/screens/market_detail_screen.dart';
import 'package:pulsenow_flutter/utils/extensions.dart';

class MarketTile extends StatelessWidget {
  const MarketTile({super.key, required this.data});
  final MarketData data;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: () {
        // Navigate to market detail screen
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => MarketDetailScreen(market: data),
          ),
        );
      },
      title: Text(
        data.symbol,
        style: Theme.of(context).textTheme.titleMedium,
      ),
      subtitle: Text(
        DateFormat.yMMMd()
            .add_jm()
            .format(DateTime.parse(data.lastUpdated).toLocal()),
        style: Theme.of(context)
            .textTheme
            .bodySmall
            ?.copyWith(color: Colors.blueGrey),
      ),
      trailing: Column(
        spacing: 4,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Hero(
            tag: 'price-${data.symbol}',
            child: Material(
              color: Colors.transparent,
              child: Text(
                '\$${data.price.formatNumberWithCommas()}',
                style: Theme.of(context).textTheme.titleMedium,
              ),
            ),
          ),
          AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            decoration: BoxDecoration(
              color: data.change24Color.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(4.0),
            ),
            padding:
                const EdgeInsets.symmetric(horizontal: 10.0, vertical: 4.0),
            child: Text(
              '${data.change24h.toStringAsFixed(2)}%',
              style: TextStyle(color: data.change24Color),
            ),
          ),
        ],
      ),
    );
  }
}
