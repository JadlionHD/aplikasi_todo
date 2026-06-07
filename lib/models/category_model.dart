import 'package:fluent_ui/fluent_ui.dart';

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

class AppCategories {
  static const List<Category> all = [
    Category(
      name: 'Personal',
      icon: FluentIcons.contact,
      color: Color(0xFF8E44AD),
    ),
    Category(
      name: 'Kerja',
      icon: FluentIcons.suitcase,
      color: Color(0xFF0078D4),
    ),
    Category(
      name: 'Belanja',
      icon: FluentIcons.shopping_cart,
      color: Color(0xFF16A085),
    ),
    Category(
      name: 'Kesehatan',
      icon: FluentIcons.health,
      color: Color(0xFFE81123),
    ),
    Category(
      name: 'Lainnya',
      icon: FluentIcons.more,
      color: Color(0xFF7F8C8D),
    ),
  ];

  static Category? getByName(String name) {
    try {
      return all.firstWhere((cat) => cat.name == name);
    } catch (e) {
      return null;
    }
  }

  static List<String> get names => all.map((cat) => cat.name).toList();
}
