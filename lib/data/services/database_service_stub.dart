import '../models/todo_api_model.dart';
import 'database_service.dart';

/// Stub implementation - should never be called
class DatabaseServiceImpl implements DatabaseService {
  @override
  Future<int> create(TodoApiModel todo) {
    throw UnimplementedError();
  }

  @override
  Future<List<TodoApiModel>> getAll() {
    throw UnimplementedError();
  }

  @override
  Future<TodoApiModel?> getById(int id) {
    throw UnimplementedError();
  }

  @override
  Future<List<TodoApiModel>> getByCategory(String category) {
    throw UnimplementedError();
  }

  @override
  Future<List<TodoApiModel>> getActive() {
    throw UnimplementedError();
  }

  @override
  Future<List<TodoApiModel>> getCompleted() {
    throw UnimplementedError();
  }

  @override
  Future<int> update(TodoApiModel todo) {
    throw UnimplementedError();
  }

  @override
  Future<int> delete(int id) {
    throw UnimplementedError();
  }

  @override
  Future<int> deleteAll() {
    throw UnimplementedError();
  }

  @override
  Future<List<TodoApiModel>> search(String query) {
    throw UnimplementedError();
  }

  @override
  Future<void> close() {
    throw UnimplementedError();
  }
}

DatabaseService getDatabaseService() => DatabaseServiceImpl();
