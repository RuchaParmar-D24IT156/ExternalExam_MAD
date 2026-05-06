import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/product_provider.dart';
import '../../providers/logs_provider.dart';
import '../../models/product_model.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../widgets/custom_button.dart';

class StockUpdateScreen extends StatefulWidget {
  const StockUpdateScreen({Key? key}) : super(key: key);

  @override
  State<StockUpdateScreen> createState() => _StockUpdateScreenState();
}

class _StockUpdateScreenState extends State<StockUpdateScreen> {
  bool isStockIn = true;
  int quantityToUpdate = 0;
  ProductModel? selectedProduct;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.only(left: 24, right: 24, top: 24, bottom: 120),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHeader(),
              const SizedBox(height: 32),
              Text('Stock Update', style: AppTextStyles.heading1),
              const SizedBox(height: 8),
              Text('Modify inventory levels with precision. Select the transaction type and adjust quantities.', style: AppTextStyles.subtitle),
              const SizedBox(height: 32),
              _buildTransactionTypeSelection(),
              const SizedBox(height: 32),
              _buildProductSelector(),
              if (selectedProduct != null) ...[
                const SizedBox(height: 24),
                _buildQuantityCard(),
                const SizedBox(height: 32),
                CustomButton(
                  label: 'CONFIRM UPDATE',
                  icon: Icons.check_circle_outline_rounded,
                  onPressed: _confirmUpdate,
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  void _confirmUpdate() {
    if (selectedProduct == null || quantityToUpdate == 0) return;
    
    final newQty = isStockIn ? selectedProduct!.quantity + quantityToUpdate : selectedProduct!.quantity - quantityToUpdate;
    if (newQty < 0) return; // Basic validation

    selectedProduct!.quantity = newQty;
    
    context.read<ProductProvider>().updateProduct(selectedProduct!);
    context.read<LogsProvider>().recordLog(
      type: isStockIn ? 'STOCK IN' : 'STOCK OUT',
      description: 'Updated ${selectedProduct!.name}',
      quantityChange: isStockIn ? quantityToUpdate : -quantityToUpdate,
      user: 'Alex Admin',
    );
    
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Stock updated successfully.')),
    );
    
    setState(() {
      quantityToUpdate = 0;
      selectedProduct = null;
    });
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

  Widget _buildTransactionTypeSelection() {
    return Row(
      children: [
        Expanded(
          child: GestureDetector(
            onTap: () => setState(() { isStockIn = true; quantityToUpdate = 0; }),
            child: Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: isStockIn ? AppColors.infoLight : Colors.white,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: isStockIn ? AppColors.primary : AppColors.divider, width: 2),
              ),
              child: Column(
                children: [
                  const Icon(Icons.arrow_downward_rounded, color: AppColors.primary, size: 32),
                  const SizedBox(height: 12),
                  Text('Stock In', style: AppTextStyles.bodyLarge.copyWith(fontWeight: FontWeight.w600)),
                ],
              ),
            ),
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: GestureDetector(
            onTap: () => setState(() { isStockIn = false; quantityToUpdate = 0; }),
            child: Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: !isStockIn ? AppColors.errorLight : Colors.white,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: !isStockIn ? AppColors.error : AppColors.divider, width: 2),
              ),
              child: Column(
                children: [
                  const Icon(Icons.arrow_upward_rounded, color: AppColors.error, size: 32),
                  const SizedBox(height: 12),
                  Text('Stock Out', style: AppTextStyles.bodyLarge.copyWith(fontWeight: FontWeight.w600)),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildProductSelector() {
    return Consumer<ProductProvider>(
      builder: (context, provider, child) {
        return Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
          decoration: BoxDecoration(
            color: Colors.white,
            border: Border.all(color: AppColors.border),
            borderRadius: BorderRadius.circular(16),
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<ProductModel>(
              value: selectedProduct,
              hint: const Text('Select Product'),
              isExpanded: true,
              items: provider.products.map((p) {
                return DropdownMenuItem(
                  value: p,
                  child: Text('${p.name} (${p.quantity} in stock)'),
                );
              }).toList(),
              onChanged: (val) => setState(() => selectedProduct = val),
            ),
          ),
        );
      },
    );
  }

  Widget _buildQuantityCard() {
    final projected = isStockIn 
        ? selectedProduct!.quantity + quantityToUpdate 
        : selectedProduct!.quantity - quantityToUpdate;
        
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [BoxShadow(color: AppColors.textMuted.withOpacity(0.1), blurRadius: 10, offset: const Offset(0, 4))],
      ),
      child: Column(
        children: [
          Text('ADJUST QUANTITY', style: AppTextStyles.label),
          const SizedBox(height: 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              IconButton(
                onPressed: () {
                  if (quantityToUpdate > 0) setState(() => quantityToUpdate--);
                },
                icon: const Icon(Icons.remove_circle_outline, size: 48, color: AppColors.textMuted),
              ),
              const SizedBox(width: 24),
              Flexible(
                child: FittedBox(
                  child: Text('$quantityToUpdate', style: AppTextStyles.heading1.copyWith(fontSize: 48)),
                ),
              ),
              const SizedBox(width: 24),
              IconButton(
                onPressed: () {
                  if (!isStockIn && quantityToUpdate >= selectedProduct!.quantity) return;
                  setState(() => quantityToUpdate++);
                },
                icon: const Icon(Icons.add_circle_outline, size: 48, color: AppColors.primary),
              ),
            ],
          ),
          const SizedBox(height: 24),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColors.primaryLight.withOpacity(0.1),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('New Forecast', style: AppTextStyles.bodyMedium),
                Flexible(
                  child: FittedBox(
                    child: Text('$projected', style: AppTextStyles.heading2.copyWith(color: AppColors.primary)),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
