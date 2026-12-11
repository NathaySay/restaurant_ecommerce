import 'package:material_ui/material_ui.dart';

class CategoryModel {
  final String id;
  final String name;
  final String iconName;

  const CategoryModel({
    required this.id,
    required this.name,
    required this.iconName,
  });
}

class MenuCategory {
  const MenuCategory({
    required this.id,
    required this.label,
    required this.icon,
  });

  final String id;
  final String label;
  final IconData icon;
}
