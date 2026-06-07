import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/todo_model.dart';
import 'storage_service.dart';

class DatabaseService implements StorageService {
  static final DatabaseService instance = DatabaseService._init();
  static Database? _database;

  DatabaseService._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('todos.db');
    return _database!;
  }

  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);

    return await openDatabase(
      path,
      version: 1,
      onCreate: _createDB,
    );
  }

  Future<void> _createDB(Database db, int version) async {
    await db.execute('''
      CREATE TABLE todos (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        title TEXT NOT NULL,
        description TEXT,
        is_completed INTEGER DEFAULT 0,
        category TEXT NOT NULL,
        priority INTEGER DEFAULT 2,
        created_at TEXT NOT NULL,
        completed_at TEXT
      )
    ''');
  }

  @override
  Future<int> createTodo(Todo todo) async {
    final db = await database;
    return await db.insert('todos', todo.toMap());
  }

  @override
  Future<List<Todo>> getAllTodos() async {
    final db = await database;
    final result = await db.query(
      'todos',
      orderBy: 'created_at DESC',
    );
    return result.map((map) => Todo.fromMap(map)).toList();
  }

  @override
  Future<Todo?> getTodoById(int id) async {
    final db = await database;
    final result = await db.query(
      'todos',
      where: 'id = ?',
      whereArgs: [id],
    );
    if (result.isNotEmpty) {
      return Todo.fromMap(result.first);
    }
    return null;
  }

  @override
  Future<List<Todo>> getTodosByCategory(String category) async {
    final db = await database;
    final result = await db.query(
      'todos',
      where: 'category = ?',
      whereArgs: [category],
      orderBy: 'created_at DESC',
    );
    return result.map((map) => Todo.fromMap(map)).toList();
  }

  @override
  Future<List<Todo>> getActiveTodos() async {
    final db = await database;
    final result = await db.query(
      'todos',
      where: 'is_completed = ?',
      whereArgs: [0],
      orderBy: 'priority DESC, created_at DESC',
    );
    return result.map((map) => Todo.fromMap(map)).toList();
  }

  @override
  Future<List<Todo>> getCompletedTodos() async {
    final db = await database;
    final result = await db.query(
      'todos',
      where: 'is_completed = ?',
      whereArgs: [1],
      orderBy: 'completed_at DESC',
    );
    return result.map((map) => Todo.fromMap(map)).toList();
  }

  @override
  Future<int> updateTodo(Todo todo) async {
    final db = await database;
    return await db.update(
      'todos',
      todo.toMap(),
      where: 'id = ?',
      whereArgs: [todo.id],
    );
  }

  @override
  Future<int> deleteTodo(int id) async {
    final db = await database;
    return await db.delete(
      'todos',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  @override
  Future<int> deleteAllTodos() async {
    final db = await database;
    return await db.delete('todos');
  }

  @override
  Future<List<Todo>> searchTodos(String query) async {
    final db = await database;
    final result = await db.query(
      'todos',
      where: 'title LIKE ? OR description LIKE ?',
      whereArgs: ['%$query%', '%$query%'],
      orderBy: 'created_at DESC',
    );
    return result.map((map) => Todo.fromMap(map)).toList();
  }

  @override
  Future<void> close() async {
    final db = await database;
    await db.close();
  }
}
