import 'package:flutter/material.dart';
import '../utils/constants.dart';
import 'package:intl/intl.dart';

class PriceCard extends StatelessWidget {
  final String title;
  final double price;
  final double? previousPrice;
  final Color accentColor;
  final String unit;

  const PriceCard({
    super.key,
    required this.title,
    required this.price,
    this.previousPrice,
    required this.accentColor,
    this.unit = "per 10g",
  });

  @override
  Widget build(BuildContext context) {
    final currencyFormat = NumberFormat.currency(locale: 'en_IN', symbol: '₹');
    
    // Calculate difference if previous price is available
    double? difference;
    double? percentage;
    if (previousPrice != null) {
      difference = price - previousPrice!;
      percentage = (difference / previousPrice!) * 100;
    }

    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: accentColor.withOpacity(0.3), width: 1),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.2),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                title,
                style: AppTextStyles.priceLabel.copyWith(
                  color: accentColor,
                  fontWeight: FontWeight.bold,
                ),
              ),
              if (difference != null && difference != 0)
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: difference > 0 
                        ? AppColors.success.withOpacity(0.1) 
                        : AppColors.error.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        difference > 0 ? Icons.arrow_upward : Icons.arrow_downward,
                        size: 14,
                        color: difference > 0 ? AppColors.success : AppColors.error,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        '${percentage!.abs().toStringAsFixed(2)}%',
                        style: TextStyle(
                          color: difference > 0 ? AppColors.success : AppColors.error,
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                currencyFormat.format(price),
                style: AppTextStyles.priceLarge.copyWith(color: accentColor),
              ),
              const SizedBox(width: 8),
              Padding(
                padding: const EdgeInsets.only(bottom: 6),
                child: Text(
                  unit,
                  style: AppTextStyles.body.copyWith(color: AppColors.textSecondary),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
