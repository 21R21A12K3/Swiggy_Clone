import 'package:flutter/material.dart';

class CategoryItem {
  final IconData icon;
  final String name;
  final Color color; // optional for icon background

  CategoryItem({
    required this.icon,
    required this.name,
    this.color = Colors.orange,
  });
}
