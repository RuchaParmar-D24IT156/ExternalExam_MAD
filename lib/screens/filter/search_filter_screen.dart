import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../../providers/product_provider.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';

class SearchFilterScreen extends StatefulWidget {
  const SearchFilterScreen({super.key});

  @override
  State<SearchFilterScreen> createState() => _SearchFilterScreenState();
}

class _SearchFilterScreenState extends State<SearchFilterScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Consumer<ProductProvider>(
          builder: (context, provider, child) {
            return SingleChildScrollView(
              padding: const EdgeInsets.only(left: 24, right: 24, top: 24, bottom: 120),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const _TopHeaderSection(),
                  const SizedBox(height: 32),
                  const _HeroSection(),
                  const SizedBox(height: 32),
                  _SmartSearchCard(provider: provider),
                  const SizedBox(height: 24),
                  const _FiltersCard(),
                  const SizedBox(height: 32),
                  if (!provider.hasResults) const _EmptyStateSection(),
                  if (!provider.hasResults) const SizedBox(height: 32),
                  const _SmartTipsSection(),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}

class _TopHeaderSection extends StatelessWidget {
  const _TopHeaderSection();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text('Inventory Pro', style: AppTextStyles.heading3),
        const Spacer(),
        const Icon(Icons.sync_rounded, color: AppColors.primary),
        const SizedBox(width: 8),
        const CircleAvatar(
          radius: 20,
          backgroundImage: NetworkImage('https://i.pravatar.cc/150?img=11'),
        ),
      ],
    );
  }
}

class _HeroSection extends StatelessWidget {
  const _HeroSection();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Smart Inventory Discovery', style: AppTextStyles.heading1),
        const SizedBox(height: 12),
        Text(
          'Refine your stock view using intelligent filters and multi-dimensional sorting to maintain optimal fulfillment levels.',
          style: AppTextStyles.subtitle,
        ),
      ],
    );
  }
}

class _SmartSearchCard extends StatefulWidget {
  final ProductProvider provider;
  const _SmartSearchCard({required this.provider});

  @override
  State<_SmartSearchCard> createState() => _SmartSearchCardState();
}

class _SmartSearchCardState extends State<_SmartSearchCard> {
  String _selectedSort = 'Newest';
  final List<String> _sortOptions = ['Newest', 'Price: Low to High', 'Stock: Low to High', 'Alphabetical'];

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [BoxShadow(color: AppColors.textMuted.withOpacity(0.1), blurRadius: 20, offset: const Offset(0, 10))],
      ),
      child: Column(
        children: [
          Container(
            decoration: BoxDecoration(
              color: const Color(0xFFF1F5F9),
              borderRadius: BorderRadius.circular(16),
            ),
            child: TextField(
              onChanged: widget.provider.setSearchQuery,
              decoration: InputDecoration(
                hintText: 'Search by SKU, item name, or category',
                hintStyle: AppTextStyles.bodyMedium,
                prefixIcon: const Icon(Icons.search_rounded, color: AppColors.textSecondary),
                border: InputBorder.none,
                contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
              ),
            ),
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              Expanded(
                flex: 5,
                child: Container(
                  height: 52,
                  decoration: BoxDecoration(border: Border.all(color: AppColors.border), borderRadius: BorderRadius.circular(16)),
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: DropdownButtonHideUnderline(
                    child: DropdownButton<String>(
                      value: _selectedSort,
                      icon: const Icon(Icons.keyboard_arrow_down_rounded, color: AppColors.textSecondary),
                      isExpanded: true,
                      style: AppTextStyles.bodyMedium.copyWith(fontWeight: FontWeight.w500, color: AppColors.textPrimary),
                      onChanged: (String? newValue) {
                        if (newValue != null) setState(() => _selectedSort = newValue);
                      },
                      items: _sortOptions.map<DropdownMenuItem<String>>((String value) {
                        return DropdownMenuItem<String>(value: value, child: Text('Sort by: $value'));
                      }).toList(),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                flex: 4,
                child: Container(
                  height: 52,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    gradient: AppColors.primaryGradient,
                    boxShadow: [BoxShadow(color: AppColors.primary.withOpacity(0.3), blurRadius: 12, offset: const Offset(0, 4))],
                  ),
                  child: ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(backgroundColor: Colors.transparent, shadowColor: Colors.transparent),
                    child: Text('Search', style: AppTextStyles.buttonText),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _FiltersCard extends StatefulWidget {
  const _FiltersCard();

  @override
  State<_FiltersCard> createState() => _FiltersCardState();
}

class _FiltersCardState extends State<_FiltersCard> {
  String _selectedStatus = 'Healthy';
  final List<String> _statuses = ['Healthy', 'Low', 'Critical'];
  String _selectedCategory = 'All Categories';
  final List<String> _categories = ['All Categories', 'Electronics', 'Office Gear', 'Peripherals'];
  RangeValues _currentRangeValues = const RangeValues(0, 50000);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [BoxShadow(color: AppColors.textMuted.withOpacity(0.1), blurRadius: 20, offset: const Offset(0, 10))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Filters', style: AppTextStyles.heading3),
              Text('Clear all', style: AppTextStyles.bodyMedium.copyWith(fontWeight: FontWeight.w600, color: AppColors.primary)),
            ],
          ),
          const SizedBox(height: 24),
          Text('STOCK STATUS', style: AppTextStyles.label),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: _statuses.map((status) {
              final isActive = _selectedStatus == status;
              return GestureDetector(
                onTap: () => setState(() => _selectedStatus = status),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                  decoration: BoxDecoration(
                    color: isActive ? AppColors.infoLight : const Color(0xFFF1F5F9),
                    border: Border.all(color: isActive ? AppColors.primary : Colors.transparent, width: 1.5),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    status,
                    style: AppTextStyles.bodyMedium.copyWith(
                      fontWeight: isActive ? FontWeight.w600 : FontWeight.w500,
                      color: isActive ? AppColors.primary : AppColors.textSecondary,
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }
}

class _EmptyStateSection extends StatelessWidget {
  const _EmptyStateSection();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(32),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [BoxShadow(color: AppColors.textMuted.withOpacity(0.1), blurRadius: 20, offset: const Offset(0, 10))],
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(24),
            decoration: const BoxDecoration(
              color: AppColors.infoLight,
              shape: BoxShape.circle,
              boxShadow: [BoxShadow(color: Color(0xFFDBEAFE), blurRadius: 20, spreadRadius: 10)],
            ),
            child: const Icon(Icons.manage_search_rounded, size: 64, color: AppColors.primary),
          ),
          const SizedBox(height: 32),
          Text('No matches found', style: AppTextStyles.heading2),
          const SizedBox(height: 12),
          Text(
            "We couldn't find any inventory items matching your current filters.",
            textAlign: TextAlign.center,
            style: AppTextStyles.subtitle,
          ),
        ],
      ),
    );
  }
}

class _SmartTipsSection extends StatelessWidget {
  const _SmartTipsSection();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _SmartTipCard(
          accentColor: AppColors.primary,
          icon: Icons.lightbulb_outline_rounded,
          iconColor: AppColors.primary,
          iconBgColor: AppColors.infoLight,
          title: 'PRO TIP',
          description: 'Use exact SKUs for faster results in large warehouses.',
        ),
      ],
    );
  }
}

class _SmartTipCard extends StatelessWidget {
  final Color accentColor;
  final IconData icon;
  final Color iconColor;
  final Color iconBgColor;
  final String title;
  final String description;

  const _SmartTipCard({
    required this.accentColor,
    required this.icon,
    required this.iconColor,
    required this.iconBgColor,
    required this.title,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [BoxShadow(color: AppColors.textMuted.withOpacity(0.1), blurRadius: 20, offset: const Offset(0, 8))],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: Container(
          decoration: BoxDecoration(border: Border(left: BorderSide(color: accentColor, width: 4))),
          padding: const EdgeInsets.all(20),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(color: iconBgColor, borderRadius: BorderRadius.circular(12)),
                child: Icon(icon, color: iconColor, size: 24),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: AppTextStyles.label.copyWith(color: accentColor)),
                    const SizedBox(height: 6),
                    Text(description, style: AppTextStyles.bodyMedium),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
