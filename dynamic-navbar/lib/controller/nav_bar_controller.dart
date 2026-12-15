import 'package:dynamic_pages/model/nav_bar_model.dart';
import 'package:flutter/material.dart';

class NavBarController extends ChangeNotifier {
  int _index = 0;
  int get index => _index;

  final List<NavBarModel> navItems = const [
    NavBarModel(
      label: "Home",
      icon: Icons.home_outlined,
      selectedIcon: Icons.home_rounded,
    ),
    NavBarModel(
      label: "Explore",
      icon: Icons.explore_outlined,
      selectedIcon: Icons.explore_rounded,
    ),
    NavBarModel(
      label: "Settings",
      icon: Icons.settings_outlined,
      selectedIcon: Icons.settings_rounded,
    ),
  ];

  void select(int value) {
    if (value == _index) return;
    _index = value;
    notifyListeners();
  }
}
