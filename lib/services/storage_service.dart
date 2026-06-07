import 'package:flutter/foundation.dart' show kIsWeb;
import '../models/todo_model.dart';
import 'database_service.dart';
import 'web_storage_service.dart';

/// Abstract interface for storage operations
abstract class StorageService {
  Future<int> createTodo(Todo todo);
  Future<List<Todo>> getAllTodos();
  Future<Todo?> getTodoById(int id);
  Future<List<Todo>> getTodosByCategory(String category);
  Future<List<Todo>> getActiveTodos();
  Future<List<Todo>> getCompletedTodos();
  Future<int> updateTodo(Todo todo);
  Future<int> deleteTodo(int id);
  Future<int> deleteAllTodos();
  Future<List<Todo>> searchTodos(String query);
  Future<void> close();

  /// Factory constructor to return appropriate storage implementation
  factory StorageService.getInstance() {
    if (kIsWeb) {
      return WebStorageService.instance;
    } else {
      return DatabaseService.instance;
    }
  }
}
