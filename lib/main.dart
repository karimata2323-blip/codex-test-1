import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'app.dart';
import 'data/repositories/tontine_repository.dart';
import 'features/dashboard/dashboard_controller.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final repository = TontineRepository();
  await repository.init();

  runApp(
    MultiProvider(
      providers: [
        Provider<TontineRepository>.value(value: repository),
        ChangeNotifierProvider(
          create: (_) => DashboardController(repository)..loadData(),
        ),
      ],
      child: const TontineApp(),
    ),
  );
}
