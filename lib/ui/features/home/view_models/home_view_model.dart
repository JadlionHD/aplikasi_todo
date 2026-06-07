import 'package:flutter/foundation.dart';
import '../../../../domain/models/todo.dart';
import '../../../../data/repositories/todo_repository.dart';

/// ViewModel - Manages UI state and handles user interactions
/// Extends ChangeNotifier for reactive UI updates
class HomeViewModel extends ChangeNotifier {
  final TodoRepository _todoRepository;

  HomeViewModel({required this._todoRepository}) {
    loadTodos();
  }

  List<Todo> _todos = [];
  List<Todo> _filteredTodos = [];
  String _currentFilter = 'Semua';
  String _selectedCategory = 'Semua';
  String _searchQuery = '';
  bool _isLoading = false;

  // Immutable state getters
  List<Todo> get todos => List.unmodifiable(_filteredTodos);
  String get currentFilter => _currentFilter;
  String get selectedCategory => _selectedCategory;
  bool get isLoading => _isLoading;

  int get totalTodos => _todos.length;
  int get activeTodos => _todos.where((todo) => !todo.isCompleted).length;
  int get completedTodos => _todos.where((todo) => todo.isCompleted).length;

  Future<void> loadTodos() async {
    _isLoading = true;
    notifyListeners();

    try {
      _todos = await _todoRepository.getAllTodos();
      _applyFilters();
    } catch (e) {
      debugPrint('Error loading todos: $e');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> addTodo(Todo todo) async {
    try {
      final id = await _todoRepository.createTodo(todo);
      final newTodo = todo.copyWith(id: id);
      _todos.insert(0, newTodo);
      _applyFilters();
      notifyListeners();
    } catch (e) {
      debugPrint('Error adding todo: $e');
      rethrow;
    }
  }

  Future<void> updateTodo(Todo todo) async {
    try {
      await _todoRepository.updateTodo(todo);
      final index = _todos.indexWhere((t) => t.id == todo.id);
      if (index != -1) {
        _todos[index] = todo;
        _applyFilters();
        notifyListeners();
      }
    } catch (e) {
      debugPrint('Error updating todo: $e');
      rethrow;
    }
  }

  Future<void> deleteTodo(int id) async {
    try {
      await _todoRepository.deleteTodo(id);
      _todos.removeWhere((todo) => todo.id == id);
      _applyFilters();
      notifyListeners();
    } catch (e) {
      debugPrint('Error deleting todo: $e');
      rethrow;
    }
  }

  Future<void> toggleComplete(Todo todo) async {
    final updatedTodo = todo.copyWith(
      isCompleted: !todo.isCompleted,
      completedAt: !todo.isCompleted ? DateTime.now() : null,
    );
    await updateTodo(updatedTodo);
  }

  void setFilter(String filter) {
    _currentFilter = filter;
    _applyFilters();
    notifyListeners();
  }

  void setCategory(String category) {
    _selectedCategory = category;
    _applyFilters();
    notifyListeners();
  }

  void searchTodos(String query) {
    _searchQuery = query.toLowerCase();
    _applyFilters();
    notifyListeners();
  }

  void _applyFilters() {
    List<Todo> filtered = List.from(_todos);

    // Apply category filter
    if (_selectedCategory != 'Semua') {
      filtered = filtered.where((todo) => todo.category == _selectedCategory).toList();
    }

    // Apply status filter
    switch (_currentFilter) {
      case 'Aktif':
        filtered = filtered.where((todo) => !todo.isCompleted).toList();
        break;
      case 'Selesai':
        filtered = filtered.where((todo) => todo.isCompleted).toList();
        break;
      default:
        break;
    }

    // Apply search filter
    if (_searchQuery.isNotEmpty) {
      filtered = filtered.where((todo) {
        final titleMatch = todo.title.toLowerCase().contains(_searchQuery);
        final descMatch = todo.description?.toLowerCase().contains(_searchQuery) ?? false;
        return titleMatch || descMatch;
      }).toList();
    }

    // Sort by priority (high to low) and then by date
    filtered.sort((a, b) {
      if (a.isCompleted != b.isCompleted) {
        return a.isCompleted ? 1 : -1;
      }
      if (a.priority != b.priority) {
        return b.priority.compareTo(a.priority);
      }
      return b.createdAt.compareTo(a.createdAt);
    });

    _filteredTodos = filtered;
  }

  Future<void> deleteAllCompleted() async {
    try {
      final completedIds = _todos.where((todo) => todo.isCompleted).map((todo) => todo.id ?? 0).where((id) => id != 0).toList();
      for (final id in completedIds) {
        await _todoRepository.deleteTodo(id);
      }
      _todos.removeWhere((todo) => todo.isCompleted);
      _applyFilters();
      notifyListeners();
    } catch (e) {
      debugPrint('Error deleting completed todos: $e');
      rethrow;
    }
  }
}
