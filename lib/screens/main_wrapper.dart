import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/navigation_provider.dart';
import '../../widgets/custom_bottom_nav.dart';
import 'dashboard/dashboard_screen.dart';
import 'stock/product_management_screen.dart';
import 'stock_update/stock_update_screen.dart';
import 'logs/stock_logs_screen.dart';
import 'filter/search_filter_screen.dart';

class MainWrapper extends StatelessWidget {
  const MainWrapper({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Consumer<NavigationProvider>(
      builder: (context, navProvider, child) {
        return Container(
          color: Colors.black87, // Dark background for web empty space
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 480),
              child: Scaffold(
                body: IndexedStack(
                  index: navProvider.currentIndex,
                  children: const [
              DashboardScreen(),
              ProductManagementScreen(),
              StockUpdateScreen(),
              StockLogsScreen(),
              SearchFilterScreen(),
            ],
          ),
          extendBody: true, // Let body extend behind bottom nav
                bottomNavigationBar: CustomBottomNav(
                  currentIndex: navProvider.currentIndex,
                  onTap: (index) {
                    navProvider.setIndex(index);
                  },
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
