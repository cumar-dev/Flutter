import 'package:dynamic_pages/controller/nav_bar_controller.dart';
import 'package:dynamic_pages/controller/theme_controller.dart';
import 'package:dynamic_pages/view/explore.dart';
import 'package:dynamic_pages/view/home.dart';
import 'package:dynamic_pages/view/settings.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class Main_shell extends StatelessWidget {
  const Main_shell({super.key});

  @override
  Widget build(BuildContext context) {
    final navController = context.watch<NavBarController>();
    final themeController = context.watch<ThemeController>();
    final scheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: AnimatedSwitcher(
          duration: const Duration(milliseconds: 250),
          child: Text(
            navController.navItems[navController.index].label,
            key: ValueKey(navController.index),
          ),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 8),
            child: IconButton(
              tooltip: themeController.isDark
                  ? 'Switch to light mode'
                  : 'Switch to dark mode',
              style: IconButton.styleFrom(
                backgroundColor: scheme.surfaceContainerHigh,
              ),
              onPressed: () => context.read<ThemeController>().toggle(),
              icon: AnimatedSwitcher(
                duration: const Duration(milliseconds: 300),
                transitionBuilder: (child, animation) => RotationTransition(
                  turns: Tween<double>(begin: 0.75, end: 1).animate(animation),
                  child: FadeTransition(opacity: animation, child: child),
                ),
                child: Icon(
                  themeController.isDark
                      ? Icons.light_mode_rounded
                      : Icons.dark_mode_rounded,
                  key: ValueKey(themeController.isDark),
                ),
              ),
            ),
          ),
        ],
      ),
      body: IndexedStack(
        index: navController.index,
        children: const [
          Home(),
          Explore(),
          Settings(),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: navController.index,
        onDestinationSelected: context.read<NavBarController>().select,
        destinations: [
          for (final item in navController.navItems)
            NavigationDestination(
              icon: Icon(item.icon),
              selectedIcon: Icon(item.selectedIcon),
              label: item.label,
            ),
        ],
      ),
    );
  }
}
