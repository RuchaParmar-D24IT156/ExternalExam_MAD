import 'package:flutter/material.dart';
import '../models/product_model.dart';
import '../models/stock_status.dart';
import '../core/theme/app_colors.dart';
import '../core/theme/app_text_styles.dart';

class InventoryCard extends StatelessWidget {
  final ProductModel product;
  final VoidCallback? onTap;

  const InventoryCard({Key? key, required this.product, this.onTap}) : super(key: key);

  Color _getStatusColor() {
    switch (product.status) {
      case StockStatus.healthy:
        return AppColors.success;
      case StockStatus.low:
        return AppColors.warning;
      case StockStatus.critical:
      case StockStatus.outOfStock:
        return AppColors.error;
    }
  }

  Color _getBgColor() {
    switch (product.status) {
      case StockStatus.healthy:
        return AppColors.successLight;
      case StockStatus.low:
        return AppColors.warningLight;
      case StockStatus.critical:
      case StockStatus.outOfStock:
        return AppColors.errorLight;
    }
  }

  IconData _getIcon() {
    switch (product.category) {
      case 'Electronics':
        return Icons.laptop_mac_rounded;
      case 'Peripherals':
        return Icons.mouse_rounded;
      case 'Office Gear':
        return Icons.chair_rounded;
      case 'Cables':
        return Icons.cable_rounded;
      case 'Accessories':
        return Icons.headphones_rounded;
      default:
        return Icons.inventory_2_rounded;
    }
  }

  @override
  Widget build(BuildContext context) {
    final statusColor = _getStatusColor();
    final bgColor = _getBgColor();

    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 16),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: AppColors.textMuted.withOpacity(0.1),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          children: [
            // Top Row
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    gradient: AppColors.primaryGradient,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(_getIcon(), color: Colors.white, size: 24),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        product.name,
                        style: AppTextStyles.bodyLarge.copyWith(fontWeight: FontWeight.w600),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        product.sku,
                        style: AppTextStyles.bodySmall,
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: bgColor,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    product.status.label.toUpperCase(),
                    style: AppTextStyles.label.copyWith(color: statusColor, fontSize: 10),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            // Middle Row
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Quantity', style: AppTextStyles.bodySmall),
                    Text('${product.quantity}', style: AppTextStyles.heading3),
                  ],
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text('Threshold', style: AppTextStyles.bodySmall),
                    Text('${product.threshold}', style: AppTextStyles.heading3.copyWith(color: AppColors.textMuted)),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 12),
            // Progress Bar
            LinearProgressIndicator(
              value: product.quantity == 0 ? 0 : product.quantity / (product.threshold * 3).clamp(1, 9999),
              backgroundColor: AppColors.divider,
              valueColor: AlwaysStoppedAnimation<Color>(statusColor),
              borderRadius: BorderRadius.circular(4),
              minHeight: 6,
            ),
          ],
        ),
      ),
    );
  }
}
