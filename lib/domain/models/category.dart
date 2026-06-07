import 'package:flutter/cupertino.dart';

/// Domain Model - Category entity
class Category {
  final String name;
  final IconData icon;
  final Color color;

  const Category({
    required this.name,
    required this.icon,
    required this.color,
  });
}

/// Category constants
class AppCategories {
  static final List<Category> all = [
    const Category(
      name: 'Pekerjaan',
      icon: CupertinoIcons.briefcase,
      color: Color(0xFF0078D4),
    ),
    const Category(
      name: 'Pribadi',
      icon: CupertinoIcons.person,
      color: Color(0xFF107C10),
    ),
    const Category(
      name: 'Belanja',
      icon: CupertinoIcons.cart,
      color: Color(0xFFFF8C00),
    ),
    const Category(
      name: 'Kesehatan',
      icon: CupertinoIcons.heart,
      color: Color(0xFFE81123),
    ),
    const Category(
      name: 'Belajar',
      icon: CupertinoIcons.book,
      color: Color(0xFF8E8CD8),
    ),
  ];

  static Category? getByName(String name) {
    try {
      return all.firstWhere((cat) => cat.name == name);
    } catch (_) {
      return null;
    }
  }
}
