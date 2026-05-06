import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/dashboard_provider.dart';
import '../../models/product_model.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../widgets/stat_card.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Consumer<DashboardProvider>(
          builder: (context, dashboard, child) {
            final analytics = dashboard.analytics;
            if (analytics == null) {
              return const Center(child: CircularProgressIndicator());
            }

            return SingleChildScrollView(
              padding: const EdgeInsets.only(left: 24, right: 24, top: 24, bottom: 120),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildHeader(),
                  const SizedBox(height: 32),
                  _buildHeroSection(analytics.lowStockCount),
                  const SizedBox(height: 32),
                  _buildStatCards(analytics),
                  const SizedBox(height: 32),
                  if (dashboard.restockSuggestions.isNotEmpty) ...[
                    Text('Smart Restock', style: AppTextStyles.heading2),
                    const SizedBox(height: 16),
                    ...dashboard.restockSuggestions.take(3).map((p) => _buildRestockCard(p)).toList(),
                    const SizedBox(height: 32),
                  ],
                  _buildAnalyticsSection(analytics),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Row(
      children: [
        const CircleAvatar(
          radius: 20,
          backgroundImage: NetworkImage('https://i.pravatar.cc/150?img=11'),
        ),
        const SizedBox(width: 12),
        Text('InventoryPro', style: AppTextStyles.heading3),
        const Spacer(),
        Text('SYNCED', style: AppTextStyles.label.copyWith(color: AppColors.success)),
        const SizedBox(width: 8),
        const Icon(Icons.notifications_none_rounded, color: AppColors.textPrimary),
      ],
    );
  }

  Widget _buildHeroSection(int lowStockCount) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Welcome back, Alex', style: AppTextStyles.heading1),
        const SizedBox(height: 8),
        Text(
          lowStockCount > 0 
              ? 'Your stock levels are stable, but $lowStockCount items require immediate attention.'
              : 'All stock levels are healthy. No immediate actions required.',
          style: AppTextStyles.subtitle,
        ),
      ],
    );
  }

  Widget _buildStatCards(analytics) {
    return Column(
      children: [
        StatCard(
          title: 'Total Stock',
          value: '${analytics.totalStock ?? 0}',
          subtitle: 'Available inventory items',
          icon: Icons.inventory_2_rounded,
          baseColor: AppColors.primary,
        ),
        StatCard(
          title: 'Low Stock',
          value: '${analytics.lowStockCount ?? 0}',
          subtitle: 'Requires replenishment soon',
          icon: Icons.warning_rounded,
          baseColor: AppColors.warning,
        ),
        if (analytics.restockNeeded > 0)
          StatCard(
            title: 'Units to Restock',
            value: '${analytics.restockNeeded ?? 0}',
            subtitle: 'Recommended order quantity',
            icon: Icons.add_shopping_cart_rounded,
            baseColor: AppColors.error,
          ),
      ],
    );
  }

  Widget _buildRestockCard(ProductModel product) {
    final isHighPriority = product.quantity <= product.threshold / 2;
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(color: AppColors.textMuted.withOpacity(0.1), blurRadius: 10, offset: const Offset(0, 4)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: isHighPriority ? AppColors.errorLight : AppColors.warningLight,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  isHighPriority ? 'HIGH PRIORITY' : 'MEDIUM PRIORITY',
                  style: AppTextStyles.label.copyWith(color: isHighPriority ? AppColors.error : AppColors.warning),
                ),
              ),
              const Spacer(),
              Text('Lead time: 3 days', style: AppTextStyles.bodySmall),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: AppColors.primaryLight.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(Icons.devices_other_rounded, color: AppColors.primary, size: 24),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(product.name, style: AppTextStyles.bodyLarge.copyWith(fontWeight: FontWeight.w600)),
                    const SizedBox(height: 4),
                    Text('Suggested: +${product.suggestedRestock} units', style: AppTextStyles.bodyMedium.copyWith(color: AppColors.primary)),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {},
              child: const Text('Create Purchase Order'),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAnalyticsSection(analytics) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [BoxShadow(color: AppColors.textMuted.withOpacity(0.1), blurRadius: 10, offset: const Offset(0, 4))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Analytics', style: AppTextStyles.heading3),
              const Icon(Icons.more_horiz_rounded),
            ],
          ),
          const SizedBox(height: 24),
          Text('Turnover Rate', style: AppTextStyles.bodyMedium),
          Text('${analytics.turnoverRate}x', style: AppTextStyles.heading1.copyWith(color: AppColors.primary)),
          const SizedBox(height: 8),
          Text('Outperforming sector average by 12%', style: AppTextStyles.bodySmall.copyWith(color: AppColors.success)),
        ],
      ),
    );
  }
}
