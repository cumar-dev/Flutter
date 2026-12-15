import 'package:dynamic_pages/controller/nav_bar_controller.dart';
import 'package:dynamic_pages/controller/theme_controller.dart';
import 'package:dynamic_pages/core/app_theme.dart';
import 'package:dynamic_pages/view/main_shel.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Load the saved theme first so there is no light/dark flash on startup.
  final themeController = ThemeController();
  await themeController.load();

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => NavBarController()),
        ChangeNotifierProvider.value(value: themeController),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final themeMode = context.watch<ThemeController>().mode;

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Dynamic Pages',
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: themeMode,
      home: const Main_shell(),
    );
  }
}
