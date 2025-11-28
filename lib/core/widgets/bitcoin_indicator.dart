import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../data/services/bitcoin_service.dart';
import 'package:flutter_crypto/presentation/providers/bitcoin_provider.dart';

class BitcoinIndicator extends StatelessWidget {
  final bool showDetails;
  final double fontSize;

  const BitcoinIndicator({
    super.key,
    this.showDetails = true,
    this.fontSize = 16,
  });

  @override
  Widget build(BuildContext context) {
    return Consumer<BitcoinProvider>(
      builder: (context, bitcoinProvider, child) {
        if (bitcoinProvider.isLoading) {
          return const SizedBox(
            width: 20,
            height: 20,
            child: CircularProgressIndicator(strokeWidth: 2),
          );
        }

        final price = bitcoinProvider.currentPrice;
        final trend = bitcoinProvider.currentTrend;
        final percentChange = bitcoinProvider.getPercentageChange();
        final trendColor = Color(bitcoinProvider.getTrendColor());
        final trendIcon = bitcoinProvider.getTrendIcon();

        return Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          decoration: BoxDecoration(
            color: trendColor.withOpacity(0.1),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: trendColor, width: 2),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                trendIcon,
                style: TextStyle(fontSize: fontSize),
              ),
              const SizedBox(width: 8),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'BTC: \$${price?.toStringAsFixed(2) ?? '---'}',
                    style: TextStyle(
                      fontSize: fontSize,
                      fontWeight: FontWeight.bold,
                      color: trendColor,
                    ),
                  ),
                  if (showDetails && percentChange != 0)
                    Text(
                      '${percentChange > 0 ? '+' : ''}${percentChange.toStringAsFixed(2)}%',
                      style: TextStyle(
                        fontSize: fontSize * 0.75,
                        color: trendColor,
                      ),
                    ),
                ],
              ),
              if (showDetails) ...[
                const SizedBox(width: 8),
                AnimatedContainer(
                  duration: const Duration(milliseconds: 500),
                  width: 8,
                  height: 8,
                  decoration: BoxDecoration(
                    color: trendColor,
                    shape: BoxShape.circle,
                  ),
                ),
              ],
            ],
          ),
        );
      },
    );
  }
}
