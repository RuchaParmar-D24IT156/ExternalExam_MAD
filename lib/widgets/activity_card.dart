import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/stock_log_model.dart';
import '../core/theme/app_colors.dart';
import '../core/theme/app_text_styles.dart';

class ActivityCard extends StatelessWidget {
  final StockLogModel log;

  const ActivityCard({Key? key, required this.log}) : super(key: key);

  Color _getBorderColor() {
    switch (log.type) {
      case 'STOCK IN': return AppColors.success;
      case 'STOCK OUT': return const Color(0xFF8B5CF6); // Purple
      case 'ADJUSTMENT': return AppColors.textMuted;
      case 'CRITICAL': return AppColors.error;
      default: return AppColors.primary;
    }
  }

  IconData _getIcon() {
    switch (log.type) {
      case 'STOCK IN': return Icons.move_to_inbox_rounded;
      case 'STOCK OUT': return Icons.outbox_rounded;
      case 'ADJUSTMENT': return Icons.build_rounded;
      case 'CRITICAL': return Icons.warning_amber_rounded;
      default: return Icons.history_rounded;
    }
  }

  @override
  Widget build(BuildContext context) {
    final borderColor = _getBorderColor();

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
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
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: Container(
          decoration: BoxDecoration(
            border: Border(left: BorderSide(color: borderColor, width: 4)),
          ),
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: borderColor.withOpacity(0.1),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(_getIcon(), color: borderColor, size: 20),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          log.type == 'STOCK IN' ? 'Replenishment Received' :
                          log.type == 'STOCK OUT' ? 'Order Fulfillment' :
                          log.type == 'ADJUSTMENT' ? 'Manual Correction' : 'Low Stock Alert',
                          style: AppTextStyles.bodyLarge.copyWith(fontWeight: FontWeight.w600),
                        ),
                        const SizedBox(height: 4),
                        Text(log.description, style: AppTextStyles.bodyMedium),
                      ],
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: borderColor.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      log.type,
                      style: AppTextStyles.label.copyWith(color: borderColor, fontSize: 10),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Icon(Icons.person_outline, size: 14, color: AppColors.textMuted),
                      const SizedBox(width: 4),
                      Text(log.user, style: AppTextStyles.bodySmall),
                      const SizedBox(width: 12),
                      Icon(Icons.access_time_rounded, size: 14, color: AppColors.textMuted),
                      const SizedBox(width: 4),
                      Text(DateFormat('hh:mm a').format(log.timestamp), style: AppTextStyles.bodySmall),
                    ],
                  ),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.baseline,
                    textBaseline: TextBaseline.alphabetic,
                    children: [
                      Text(
                        log.quantityChange > 0 ? '+${log.quantityChange}' : '${log.quantityChange}',
                        style: AppTextStyles.heading2.copyWith(
                          color: log.quantityChange > 0 ? AppColors.success : (log.quantityChange < 0 ? AppColors.error : AppColors.textPrimary)
                        ),
                      ),
                      const SizedBox(width: 4),
                      Text('UNITS', style: AppTextStyles.label),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
