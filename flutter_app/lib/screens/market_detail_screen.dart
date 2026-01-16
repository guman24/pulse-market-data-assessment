import 'package:flutter/material.dart';
import 'package:pulsenow_flutter/models/market_data_model.dart';
import 'package:pulsenow_flutter/utils/extensions.dart';

class MarketDetailScreen extends StatelessWidget {
  const MarketDetailScreen({super.key, required this.market});
  final MarketData market;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(market.symbol),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 18.0, vertical: 8.0),
        child: Column(
          spacing: 18.0,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildPriceAndChange(context),
            _buildStats(context),
          ],
        ),
      ),
    );
  }

  // build market price and 24h change column
  Widget _buildPriceAndChange(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        spacing: 4.0,
        children: [
          Hero(
            tag: 'price-${market.symbol}',
            child: Material(
              color: Colors.transparent,
              child: Text(
                '\$${market.price.formatNumberWithCommas()}',
                style: Theme.of(context).textTheme.displayMedium,
              ),
            ),
          ),
          DecoratedBox(
            decoration: BoxDecoration(
              color: market.change24Color.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(12.0),
              border: Border.all(
                  color: market.change24Color.withValues(alpha: 0.3)),
            ),
            child: Padding(
              padding:
                  const EdgeInsets.symmetric(horizontal: 12.0, vertical: 8.0),
              child: Text(
                '24h Change: ${market.changePercent24h.toStringAsFixed(2)}%',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: market.change24Color,
                    ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // build market statistics section
  Widget _buildStats(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 10.0,
      children: [
        Text(
          'Statistics',
          style: Theme.of(context).textTheme.titleLarge,
        ),
        GridView(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisSpacing: 12.0,
            crossAxisSpacing: 12.0,
            childAspectRatio: 2.5,
          ),
          children: [
            _buildStatItem(
              context,
              title: 'High 24h',
              value: '\$${market.high24h.formatShortNumberWithLetter()}',
              color: Colors.green,
            ),
            _buildStatItem(
              context,
              title: 'Low 24h',
              value: '\$${market.low24h.formatShortNumberWithLetter()}',
              color: Colors.red,
            ),
            _buildStatItem(
              context,
              title: 'Volume',
              value: '\$${market.volume.formatShortNumberWithLetter()}',
            ),
            _buildStatItem(
              context,
              title: 'Market Cap',
              value: '\$${market.marketCap.formatShortNumberWithLetter()}',
            ),
          ],
        ),
        Column(
          spacing: 10.0,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Description',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            Text(
              market.description,
              style: Theme.of(context).textTheme.bodyLarge,
            ),
          ],
        )
      ],
    );
  }

  // build individual statistic item
  Widget _buildStatItem(
    BuildContext context, {
    required String title,
    required String value,
    Color? color,
  }) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: Colors.blueGrey.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(8.0),
        border: Border.all(
          color: Colors.blueGrey.withValues(alpha: 0.2),
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 8.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title.toUpperCase(),
              style: Theme.of(context).textTheme.labelMedium,
            ),
            Text(
              value,
              style: Theme.of(context)
                  .textTheme
                  .titleMedium
                  ?.copyWith(color: color),
            ),
          ],
        ),
      ),
    );
  }
}
