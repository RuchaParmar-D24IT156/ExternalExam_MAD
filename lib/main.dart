import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'core/theme/app_theme.dart';
import 'services/database_service.dart';
import 'services/connectivity_service.dart';
import 'services/sync_service.dart';
import 'repositories/inventory_repository.dart';

import 'providers/navigation_provider.dart';
import 'providers/product_provider.dart';
import 'providers/dashboard_provider.dart';
import 'providers/logs_provider.dart';

import 'screens/main_wrapper.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize Services
  final dbService = DatabaseService();
  await dbService.init();

  final connectivityService = ConnectivityService();
  final syncService = SyncService(connectivityService);

  // Initialize Repository
  final inventoryRepository = InventoryRepository(dbService, syncService);

  runApp(InventoryProApp(repository: inventoryRepository));
}

class InventoryProApp extends StatelessWidget {
  final InventoryRepository repository;

  const InventoryProApp({super.key, required this.repository});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => NavigationProvider()),
        ChangeNotifierProvider(create: (_) => ProductProvider(repository)),
        ChangeNotifierProvider(create: (_) => DashboardProvider(repository)),
        ChangeNotifierProvider(create: (_) => LogsProvider(repository)),
      ],
      child: MaterialApp(
        title: 'InventoryPro',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.lightTheme,
        home: const MainWrapper(),
      ),
    );
  }
}
