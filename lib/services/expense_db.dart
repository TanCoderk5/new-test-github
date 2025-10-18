import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';
import '../models/expense.dart';

class ExpenseDB {
  static Database? _db;

  static Future<Database> get database async {
    if (_db != null) return _db!;
    _db = await initDB();
    return _db!;
  }

  static Future<Database> initDB() async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, 'expense.db');

    return await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) {
        return db.execute('''
          CREATE TABLE expenses(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            title TEXT,
            amount REAL,
            category TEXT,
            date TEXT
          )
        ''');
      },
    );
  }

  /// Thêm khoản chi
  static Future<int> insertExpense(Expense e) async {
    final db = await database;
    return await db.insert(
      'expenses',
      e.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  /// Lấy tất cả khoản chi, sắp xếp theo date DESC
  static Future<List<Expense>> getAllExpenses() async {
    final db = await database;
    final List<Map<String, dynamic>> maps =
        await db.query('expenses', orderBy: 'date DESC');
    return List.generate(maps.length, (i) => Expense.fromMap(maps[i]));
  }

  /// Cập nhật khoản chi
  static Future<int> updateExpense(Expense e) async {
    final db = await database;
    return await db.update(
      'expenses',
      e.toMap(),
      where: 'id = ?',
      whereArgs: [e.id],
    );
  }

  /// Xóa khoản chi theo id
  static Future<int> deleteExpense(int id) async {
    final db = await database;
    return await db.delete('expenses', where: 'id = ?', whereArgs: [id]);
  }

  /// Tổng chi tiêu theo tháng (yyyy-MM)
  static Future<double> getTotalByMonth(String month) async {
    final db = await database;
    final result = await db.rawQuery(
      'SELECT SUM(amount) as total FROM expenses WHERE date LIKE ?',
      ['$month%'],
    );
    return result.first['total'] == null ? 0.0 : result.first['total'] as double;
  }

  /// Tổng chi tiêu theo ngày (yyyy-MM-dd)
  static Future<double> getTotalByDay(String day) async {
    final db = await database;
    final result = await db.rawQuery(
      'SELECT SUM(amount) as total FROM expenses WHERE date = ?',
      [day],
    );
    return result.first['total'] == null ? 0.0 : result.first['total'] as double;
  }
}
