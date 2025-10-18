import 'package:flutter/foundation.dart';
import '../models/todo.dart';
import '../services/db_service.dart';

class TodoProvider extends ChangeNotifier {
  List<Todo> todos = [];
  bool loading = false;

  Future<void> load() async {
    loading = true;
    notifyListeners();

    try {
      todos = await DBService.getTodos();
    } catch (e, st) {
      if (kDebugMode) print('❌ Load todos error: $e\n$st');
    } finally {
      loading = false;
      notifyListeners();
    }
  }

  Future<void> add(String title) async {
    if (title.trim().isEmpty) return;

    try {
      await DBService.insertTodo(Todo(title: title));
      await load();
    } catch (e) {
      if (kDebugMode) print('❌ Add todo error: $e');
    }
  }

  Future<void> toggle(Todo t) async {
    try {
      final updated = Todo(
        id: t.id,
        title: t.title,
        done: t.done == 1 ? 0 : 1,
      );
      await DBService.updateTodo(updated);
      await load();
    } catch (e) {
      if (kDebugMode) print('❌ Toggle todo error: $e');
    }
  }

  Future<void> remove(int id) async {
    try {
      await DBService.deleteTodo(id);
      await load();
    } catch (e) {
      if (kDebugMode) print('❌ Remove todo error: $e');
    }
  }
}
