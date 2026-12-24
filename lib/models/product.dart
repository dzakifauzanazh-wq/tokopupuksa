import 'package:material_ui/material_ui.dart';

class Product {
  const Product({
    required this.id,
    required this.name,
    required this.category,
    required this.price,
    required this.unit,
    required this.stock,
    required this.description,
    required this.accent,
    required this.icon,
  });

  final String id;
  final String name;
  final String category;
  final int price;
  final String unit;
  final int stock;
  final String description;
  final Color accent;
  final IconData icon;
}
