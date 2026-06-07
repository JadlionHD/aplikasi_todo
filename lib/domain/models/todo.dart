/// Domain Model - Clean business entity
class Todo {
  final int? id;
  final String title;
  final String? description;
  final bool isCompleted;
  final String category;
  final int priority;
  final DateTime createdAt;
  final DateTime? completedAt;

  const Todo({
    this.id,
    required this.title,
    this.description,
    this.isCompleted = false,
    required this.category,
    this.priority = 2,
    required this.createdAt,
    this.completedAt,
  });

  Todo copyWith({
    int? id,
    String? title,
    String? description,
    bool? isCompleted,
    String? category,
    int? priority,
    DateTime? createdAt,
    DateTime? completedAt,
  }) {
    return Todo(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      isCompleted: isCompleted ?? this.isCompleted,
      category: category ?? this.category,
      priority: priority ?? this.priority,
      createdAt: createdAt ?? this.createdAt,
      completedAt: completedAt ?? this.completedAt,
    );
  }
}
