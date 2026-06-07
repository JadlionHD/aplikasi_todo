import '../../domain/models/todo.dart';
import '../services/database_service.dart';
import '../models/todo_api_model.dart';

/// Repository - Single source of truth for Todo data
/// Transforms API models to Domain models
class TodoRepository {
  final DatabaseService _databaseService;

  TodoRepository({DatabaseService? databaseService})
      : _databaseService = databaseService ?? DatabaseService.instance;

  Future<int> createTodo(Todo todo) async {
    final apiModel = TodoApiModel.fromDomain(todo);
    return await _databaseService.create(apiModel);
  }

  Future<List<Todo>> getAllTodos() async {
    final apiModels = await _databaseService.getAll();
    return apiModels.map((model) => model.toDomain()).toList();
  }

  Future<Todo?> getTodoById(int id) async {
    final apiModel = await _databaseService.getById(id);
    return apiModel?.toDomain();
  }

  Future<List<Todo>> getTodosByCategory(String category) async {
    final apiModels = await _databaseService.getByCategory(category);
    return apiModels.map((model) => model.toDomain()).toList();
  }

  Future<List<Todo>> getActiveTodos() async {
    final apiModels = await _databaseService.getActive();
    return apiModels.map((model) => model.toDomain()).toList();
  }

  Future<List<Todo>> getCompletedTodos() async {
    final apiModels = await _databaseService.getCompleted();
    return apiModels.map((model) => model.toDomain()).toList();
  }

  Future<void> updateTodo(Todo todo) async {
    final apiModel = TodoApiModel.fromDomain(todo);
    await _databaseService.update(apiModel);
  }

  Future<void> deleteTodo(int id) async {
    await _databaseService.delete(id);
  }

  Future<void> deleteAllTodos() async {
    await _databaseService.deleteAll();
  }

  Future<List<Todo>> searchTodos(String query) async {
    final apiModels = await _databaseService.search(query);
    return apiModels.map((model) => model.toDomain()).toList();
  }
}
