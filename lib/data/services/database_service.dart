import '../models/todo_api_model.dart';
import 'database_service_stub.dart'
    if (dart.library.io) 'database_service_mobile.dart'
    if (dart.library.html) 'database_service_web.dart';

/// Service - Handles raw database operations
/// Returns API models, not domain models
/// Platform-agnostic interface
abstract class DatabaseService {
  Future<int> create(TodoApiModel todo);
  Future<List<TodoApiModel>> getAll();
  Future<TodoApiModel?> getById(int id);
  Future<List<TodoApiModel>> getByCategory(String category);
  Future<List<TodoApiModel>> getActive();
  Future<List<TodoApiModel>> getCompleted();
  Future<int> update(TodoApiModel todo);
  Future<int> delete(int id);
  Future<int> deleteAll();
  Future<List<TodoApiModel>> search(String query);
  Future<void> close();

  /// Factory to get platform-specific implementation
  static DatabaseService get instance => getDatabaseService();
}
