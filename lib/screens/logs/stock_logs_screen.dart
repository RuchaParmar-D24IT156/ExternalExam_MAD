import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/logs_provider.dart';
import '../../widgets/activity_card.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';

class StockLogsScreen extends StatelessWidget {
  const StockLogsScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Consumer<LogsProvider>(
          builder: (context, provider, child) {
            return Padding(
              padding: const EdgeInsets.only(left: 24, right: 24, top: 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildHeader(),
                  const SizedBox(height: 32),
                  Text('Stock Logs', style: AppTextStyles.heading1),
                  const SizedBox(height: 8),
                  Text('Real-time audit trail of all warehouse activities.', style: AppTextStyles.subtitle),
                  const SizedBox(height: 24),
                  Expanded(
                    child: provider.logs.isEmpty
                        ? const Center(child: Text('No logs available.'))
                        : ListView.builder(
                            padding: const EdgeInsets.only(bottom: 120),
                            itemCount: provider.logs.length,
                            itemBuilder: (context, index) {
                              return ActivityCard(log: provider.logs[index]);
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
}
