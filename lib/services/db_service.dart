import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/todo.dart';

class DBService {
  static Database? _db;
  static Future<Database> getDb() async {
    if (_db != null) return _db!;
    final path = join(await getDatabasesPath(), 'todos.db');
    _db = await openDatabase(path, version: 1, onCreate: (db, v) async {
      await db.execute('CREATE TABLE todos(id INTEGER PRIMARY KEY AUTOINCREMENT, title TEXT, done INTEGER)');
    });
    return _db!;
  }

  static Future<List<Todo>> getTodos() async {
    final db = await getDb();
    final rows = await db.query('todos', orderBy: 'id DESC');
    return rows.map((r) => Todo.fromMap(r)).toList();
  }

  static Future<int> insertTodo(Todo t) async {
    final db = await getDb();
    return db.insert('todos', t.toMap());
  }

  static Future<int> updateTodo(Todo t) async {
    final db = await getDb();
    return db.update('todos', t.toMap(), where: 'id = ?', whereArgs: [t.id]);
  }

  static Future<int> deleteTodo(int id) async {
    final db = await getDb();
    return db.delete('todos', where: 'id = ?', whereArgs: [id]);
  }
}
