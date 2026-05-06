import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/product_provider.dart';
import '../../widgets/custom_search_bar.dart';
import '../../widgets/inventory_card.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';

class ProductManagementScreen extends StatelessWidget {
  const ProductManagementScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Consumer<ProductProvider>(
          builder: (context, provider, child) {
            return Padding(
              padding: const EdgeInsets.only(left: 24, right: 24, top: 24),
              child: Column(
                children: [
                  _buildHeader(),
                  const SizedBox(height: 24),
                  CustomSearchBar(
                    hintText: 'Search products, SKUs, or categories',
                    onChanged: provider.setSearchQuery,
                  ),
                  const SizedBox(height: 16),
                  _buildFilterChips(provider),
                  const SizedBox(height: 24),
                  Expanded(
                    child: provider.products.isEmpty
                        ? const Center(child: Text('No products found.'))
                        : ListView.builder(
                            padding: const EdgeInsets.only(bottom: 120),
                            itemCount: provider.products.length,
                            itemBuilder: (context, index) {
                              final product = provider.products[index];
                              return InventoryCard(product: product);
                            },
                          ),
                  ),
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
        Text('Inventory Pro', style: AppTextStyles.heading3),
        const Spacer(),
        const Icon(Icons.sync_rounded, color: AppColors.primary),
      ],
    );
  }

  Widget _buildFilterChips(ProductProvider provider) {
    final statuses = ['All', 'Healthy', 'Low', 'Critical'];
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: statuses.map((status) {
          final isSelected = false; // Add actual logic here
          return Padding(
            padding: const EdgeInsets.only(right: 8),
            child: ChoiceChip(
              label: Text(status),
              selected: isSelected, // Simplified for brevity
              onSelected: (selected) {
                if (selected) provider.setStatusFilter(status);
              },
              backgroundColor: const Color(0xFFF1F5F9),
              selectedColor: AppColors.primary,
              labelStyle: TextStyle(color: isSelected ? Colors.white : AppColors.textPrimary),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
              side: BorderSide.none,
            ),
          );
        }).toList(),
      ),
    );
  }
}
