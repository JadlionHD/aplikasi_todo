// ignore_for_file: avoid_web_libraries_in_flutter, deprecated_member_use
import 'dart:convert';
import 'dart:html' as html;
import 'package:flutter/foundation.dart';
import '../models/todo_model.dart';
import 'storage_service.dart';

/// Web implementation using localStorage
class WebStorageService implements StorageService {
  static final WebStorageService instance = WebStorageService._init();
  static const String _storageKey = 'todos_data';
  static int _nextId = 1;

  WebStorageService._init() {
    _loadNextId();
  }

  void _loadNextId() {
    final todos = _getTodosFromStorage();
    if (todos.isNotEmpty) {
      _nextId = todos.map((t) => t.id ?? 0).reduce((a, b) => a > b ? a : b) + 1;
    }
  }

  List<Todo> _getTodosFromStorage() {
    try {
      final storage = html.window.localStorage;
      final data = storage[_storageKey];
      if (data == null || data.isEmpty) {
        return [];
      }
      final List<dynamic> jsonList = json.decode(data);
      return jsonList.map((json) => Todo.fromMap(json)).toList();
    } catch (e) {
      debugPrint('Error loading todos from localStorage: $e');
      return [];
    }
  }

  Future<void> _saveTodosToStorage(List<Todo> todos) async {
    try {
      final storage = html.window.localStorage;
      final jsonList = todos.map((todo) => todo.toMap()).toList();
      storage[_storageKey] = json.encode(jsonList);
    } catch (e) {
      debugPrint('Error saving todos to localStorage: $e');
    }
  }

  @override
  Future<int> createTodo(Todo todo) async {
    final todos = _getTodosFromStorage();
    final id = _nextId++;
    final newTodo = todo.copyWith(id: id);
    todos.add(newTodo);
    await _saveTodosToStorage(todos);
    return id;
  }

  @override
  Future<List<Todo>> getAllTodos() async {
    final todos = _getTodosFromStorage();
    todos.sort((a, b) => b.createdAt.compareTo(a.createdAt));
    return todos;
  }

  @override
  Future<Todo?> getTodoById(int id) async {
    final todos = _getTodosFromStorage();
    try {
      return todos.firstWhere((todo) => todo.id == id);
    } catch (e) {
      return null;
    }
  }

  @override
  Future<List<Todo>> getTodosByCategory(String category) async {
    final todos = _getTodosFromStorage();
    return todos.where((todo) => todo.category == category).toList()
      ..sort((a, b) => b.createdAt.compareTo(a.createdAt));
  }

  @override
  Future<List<Todo>> getActiveTodos() async {
    final todos = _getTodosFromStorage();
    return todos.where((todo) => !todo.isCompleted).toList()
      ..sort((a, b) {
        final priorityCompare = b.priority.compareTo(a.priority);
        if (priorityCompare != 0) return priorityCompare;
        return b.createdAt.compareTo(a.createdAt);
      });
  }

  @override
  Future<List<Todo>> getCompletedTodos() async {
    final todos = _getTodosFromStorage();
    return todos.where((todo) => todo.isCompleted).toList()
      ..sort((a, b) => (b.completedAt ?? b.createdAt).compareTo(a.completedAt ?? a.createdAt));
  }

  @override
  Future<int> updateTodo(Todo todo) async {
    final todos = _getTodosFromStorage();
    final index = todos.indexWhere((t) => t.id == todo.id);
    if (index != -1) {
      todos[index] = todo;
      await _saveTodosToStorage(todos);
      return 1;
    }
    return 0;
  }

  @override
  Future<int> deleteTodo(int id) async {
    final todos = _getTodosFromStorage();
    final initialLength = todos.length;
    todos.removeWhere((todo) => todo.id == id);
    await _saveTodosToStorage(todos);
    return initialLength - todos.length;
  }

  @override
  Future<int> deleteAllTodos() async {
    final todos = _getTodosFromStorage();
    final count = todos.length;
    await _saveTodosToStorage([]);
    return count;
  }

  @override
  Future<List<Todo>> searchTodos(String query) async {
    final todos = _getTodosFromStorage();
    final lowerQuery = query.toLowerCase();
    return todos.where((todo) {
      return todo.title.toLowerCase().contains(lowerQuery) ||
          (todo.description?.toLowerCase().contains(lowerQuery) ?? false);
    }).toList()
      ..sort((a, b) => b.createdAt.compareTo(a.createdAt));
  }

  @override
  Future<void> close() async {
    // No need to close localStorage
  }
}
