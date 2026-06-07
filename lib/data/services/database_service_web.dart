// ignore_for_file: avoid_web_libraries_in_flutter, deprecated_member_use
import 'dart:convert';
import 'dart:html' as html;
import 'package:flutter/foundation.dart';
import '../models/todo_api_model.dart';
import 'database_service.dart';

/// Web implementation using localStorage
class DatabaseServiceImpl implements DatabaseService {
  static final DatabaseServiceImpl _instance = DatabaseServiceImpl._init();
  static const String _storageKey = 'todos_data';
  static int _nextId = 1;

  DatabaseServiceImpl._init() {
    _loadNextId();
  }

  void _loadNextId() {
    final todos = _getTodosFromStorage();
    if (todos.isNotEmpty) {
      _nextId = todos.map((t) => t.id ?? 0).reduce((a, b) => a > b ? a : b) + 1;
    }
  }

  List<TodoApiModel> _getTodosFromStorage() {
    try {
      final storage = html.window.localStorage;
      final data = storage[_storageKey];
      if (data == null || data.isEmpty) {
        return [];
      }
      final List<dynamic> jsonList = json.decode(data);
      return jsonList.map((json) => TodoApiModel.fromMap(json)).toList();
    } catch (e) {
      debugPrint('Error loading todos from localStorage: $e');
      return [];
    }
  }

  Future<void> _saveTodosToStorage(List<TodoApiModel> todos) async {
    try {
      final storage = html.window.localStorage;
      final jsonList = todos.map((todo) => todo.toMap()).toList();
      storage[_storageKey] = json.encode(jsonList);
    } catch (e) {
      debugPrint('Error saving todos to localStorage: $e');
    }
  }

  @override
  Future<int> create(TodoApiModel todo) async {
    final todos = _getTodosFromStorage();
    final id = _nextId++;
    final newTodo = TodoApiModel(
      id: id,
      title: todo.title,
      description: todo.description,
      isCompleted: todo.isCompleted,
      category: todo.category,
      priority: todo.priority,
      createdAt: todo.createdAt,
      completedAt: todo.completedAt,
    );
    todos.add(newTodo);
    await _saveTodosToStorage(todos);
    return id;
  }

  @override
  Future<List<TodoApiModel>> getAll() async {
    final todos = _getTodosFromStorage();
    todos.sort((a, b) => b.createdAt.compareTo(a.createdAt));
    return todos;
  }

  @override
  Future<TodoApiModel?> getById(int id) async {
    final todos = _getTodosFromStorage();
    try {
      return todos.firstWhere((todo) => todo.id == id);
    } catch (e) {
      return null;
    }
  }

  @override
  Future<List<TodoApiModel>> getByCategory(String category) async {
    final todos = _getTodosFromStorage();
    return todos.where((todo) => todo.category == category).toList()
      ..sort((a, b) => b.createdAt.compareTo(a.createdAt));
  }

  @override
  Future<List<TodoApiModel>> getActive() async {
    final todos = _getTodosFromStorage();
    return todos.where((todo) => todo.isCompleted == 0).toList()
      ..sort((a, b) {
        final priorityCompare = b.priority.compareTo(a.priority);
        if (priorityCompare != 0) return priorityCompare;
        return b.createdAt.compareTo(a.createdAt);
      });
  }

  @override
  Future<List<TodoApiModel>> getCompleted() async {
    final todos = _getTodosFromStorage();
    return todos.where((todo) => todo.isCompleted == 1).toList()
      ..sort((a, b) => (b.completedAt ?? b.createdAt).compareTo(a.completedAt ?? a.createdAt));
  }

  @override
  Future<int> update(TodoApiModel todo) async {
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
  Future<int> delete(int id) async {
    final todos = _getTodosFromStorage();
    final initialLength = todos.length;
    todos.removeWhere((todo) => todo.id == id);
    await _saveTodosToStorage(todos);
    return initialLength - todos.length;
  }

  @override
  Future<int> deleteAll() async {
    final todos = _getTodosFromStorage();
    final count = todos.length;
    await _saveTodosToStorage([]);
    return count;
  }

  @override
  Future<List<TodoApiModel>> search(String query) async {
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

DatabaseService getDatabaseService() => DatabaseServiceImpl._instance;
