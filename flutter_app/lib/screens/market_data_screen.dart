import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:pulsenow_flutter/widgets/custom_filter_chip.dart';
import 'package:pulsenow_flutter/widgets/market_state_view.dart';
import 'package:pulsenow_flutter/widgets/market_tile.dart';

import '../providers/market_data_provider.dart';

class MarketDataScreen extends StatefulWidget {
  const MarketDataScreen({super.key});

  @override
  State<MarketDataScreen> createState() => _MarketDataScreenState();
}

class _MarketDataScreenState extends State<MarketDataScreen> {
  final ValueNotifier<(String? label, bool descending)> _sortNotifier =
      ValueNotifier<(String? label, bool descending)>((null, false));

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        surfaceTintColor: Colors.white,
        shadowColor: Colors.transparent,
        title: const Text('Pulse Market Data'),
        toolbarHeight: 100,
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(0),
          child: Container(
            margin: const EdgeInsets.all(8.0),
            decoration: BoxDecoration(
              color: Colors.grey[300],
              borderRadius: BorderRadius.circular(8.0),
            ),
            height: 40,
            child: TextFormField(
              focusNode: FocusNode(),
              onTapOutside: (_) => FocusScope.of(context).unfocus(),
              decoration: const InputDecoration(
                hintText: 'Search by symbol',
                isDense: true,
                prefixIcon: Icon(Icons.search),
                border: InputBorder.none,
                contentPadding: EdgeInsets.symmetric(vertical: 10),
              ),
              onChanged: (value) =>
                  context.read<MarketDataProvider>().searchData(value),
            ),
          ),
        ),
      ),
      body: RefreshIndicator.adaptive(
        onRefresh: () {
          return context.read<MarketDataProvider>().loadMarketData();
        },
        child: Consumer<MarketDataProvider>(
          builder: (context, provider, child) {
            if (provider.isLoading) {
              return const Center(child: CircularProgressIndicator.adaptive());
            }
            if (provider.error != null) {
              return MarketStateView(
                icon: Icons.error_outline,
                title: 'Failed to load market data',
                message: 'Unable to load market data.\nPlease try again later.',
                onRetry: provider.loadMarketData,
              );
            }

            if (provider.marketData.isEmpty) {
              return MarketStateView(
                icon: Icons.show_chart_rounded,
                title: 'No market data',
                message: 'There is no market data available at the moment.',
                onRetry: provider.loadMarketData,
              );
            }
            return ValueListenableBuilder(
                valueListenable: _sortNotifier,
                builder: (context, value, child) {
                  return ListView.separated(
                    padding: const EdgeInsets.symmetric(vertical: 12.0),
                    itemBuilder: (context, index) {
                      if (index == 0) {
                        return Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 18.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            spacing: 8.0,
                            children: [
                              Text(
                                'Market Overview'.toUpperCase(),
                                style: Theme.of(context)
                                    .textTheme
                                    .labelMedium
                                    ?.copyWith(color: Colors.black87),
                              ),
                              Row(
                                spacing: 12.0,
                                children: [
                                  CustomFilterChip(
                                    label: 'Symbol',
                                    onTap: (bool? descending) {
                                      if (value.$1 == 'symbol') {
                                        _sortNotifier.value =
                                            (value.$1, !value.$2);
                                      } else {
                                        _sortNotifier.value = ('symbol', true);
                                      }
                                      provider.sortData(
                                        'symbol',
                                        _sortNotifier.value.$2,
                                      );
                                    },
                                    isSelected: value.$1 == 'symbol',
                                    sortDescending: value.$2,
                                  ),
                                  CustomFilterChip(
                                    label: 'Market Cap',
                                    onTap: (bool? descending) {
                                      if (value.$1 == 'market_cap') {
                                        _sortNotifier.value =
                                            (value.$1, !value.$2);
                                      } else {
                                        _sortNotifier.value =
                                            ('market_cap', true);
                                      }
                                      provider.sortData(
                                        'market_cap',
                                        _sortNotifier.value.$2,
                                      );
                                    },
                                    isSelected: value.$1 == 'market_cap',
                                    sortDescending: value.$2,
                                  ),
                                  CustomFilterChip(
                                    label: 'Price',
                                    isSelected: value.$1 == 'price',
                                    onTap: (bool? descending) {
                                      if (value.$1 == 'price') {
                                        _sortNotifier.value =
                                            (value.$1, !value.$2);
                                      } else {
                                        _sortNotifier.value = ('price', true);
                                      }
                                      provider.sortData(
                                        'price',
                                        _sortNotifier.value.$2,
                                      );
                                    },
                                    sortDescending: value.$2,
                                  ),
                                  CustomFilterChip(
                                    label: '24h Change',
                                    isSelected: value.$1 == 'change_24h',
                                    sortDescending: value.$2,
                                    onTap: (bool? descending) {
                                      if (value.$1 == 'change_24h') {
                                        _sortNotifier.value =
                                            (value.$1, !value.$2);
                                      } else {
                                        _sortNotifier.value =
                                            ('change_24h', true);
                                      }
                                      provider.sortData(
                                        'change_24h',
                                        _sortNotifier.value.$2,
                                      );
                                    },
                                  ),
                                ],
                              )
                            ],
                          ),
                        );
                      }
                      final data = provider.marketData[index - 1];

                      return TweenAnimationBuilder<double>(
                        duration: const Duration(milliseconds: 350),
                        tween: Tween(begin: 0, end: 1),
                        curve: Curves.easeOut,
                        builder: (context, value, child) {
                          return Opacity(
                            opacity: value,
                            child: Transform.translate(
                              offset: Offset(0, 20 * (1 - value)),
                              child: child,
                            ),
                          );
                        },
                        child: MarketTile(data: data),
                      );
                    },
                    separatorBuilder: (_, __) => Divider(
                      color: Colors.grey[300],
                    ),
                    itemCount: provider.marketData.length + 1,
                  );
                });
          },
        ),
      ),
    );
  }
}
