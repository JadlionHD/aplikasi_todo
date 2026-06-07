import '../../domain/models/todo.dart';

/// API/Database Model - Handles serialization/deserialization
class TodoApiModel {
  final int? id;
  final String title;
  final String? description;
  final int isCompleted;
  final String category;
  final int priority;
  final String createdAt;
  final String? completedAt;

  const TodoApiModel({
    this.id,
    required this.title,
    this.description,
    required this.isCompleted,
    required this.category,
    required this.priority,
    required this.createdAt,
    this.completedAt,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'is_completed': isCompleted,
      'category': category,
      'priority': priority,
      'created_at': createdAt,
      'completed_at': completedAt,
    };
  }

  factory TodoApiModel.fromMap(Map<String, dynamic> map) {
    return TodoApiModel(
      id: map['id'] as int?,
      title: map['title'] as String,
      description: map['description'] as String?,
      isCompleted: map['is_completed'] as int,
      category: map['category'] as String,
      priority: map['priority'] as int,
      createdAt: map['created_at'] as String,
      completedAt: map['completed_at'] as String?,
    );
  }

  /// Convert from Domain Model to API Model
  factory TodoApiModel.fromDomain(Todo todo) {
    return TodoApiModel(
      id: todo.id,
      title: todo.title,
      description: todo.description,
      isCompleted: todo.isCompleted ? 1 : 0,
      category: todo.category,
      priority: todo.priority,
      createdAt: todo.createdAt.toIso8601String(),
      completedAt: todo.completedAt?.toIso8601String(),
    );
  }

  /// Convert from API Model to Domain Model
  Todo toDomain() {
    return Todo(
      id: id,
      title: title,
      description: description,
      isCompleted: isCompleted == 1,
      category: category,
      priority: priority,
      createdAt: DateTime.parse(createdAt),
      completedAt: completedAt != null ? DateTime.parse(completedAt!) : null,
    );
  }
}
