import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/todo_provider.dart';


class TodoPage extends StatefulWidget {
  const TodoPage({Key? key}) : super(key: key); // ✅ thêm key

  @override
  TodoPageState createState() => TodoPageState(); // ✅ bỏ gạch dưới để hợp quy chuẩn
}

class TodoPageState extends State<TodoPage> {
  final _ctrl = TextEditingController();

  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      if (!mounted) return; // ✅ tránh lỗi context async
      context.read<TodoProvider>().load();
    });
  }

  @override
  Widget build(BuildContext context) {
    final prov = context.watch<TodoProvider>();
    return Scaffold(
      appBar: AppBar(title: const Text('Todo (SQLite)')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _ctrl,
                    decoration: const InputDecoration(hintText: 'New todo'),
                  ),
                ),
                const SizedBox(width: 8),
                ElevatedButton(
                  onPressed: () {
                    prov.add(_ctrl.text);
                    _ctrl.clear();
                  },
                  child: const Text('Add'),
                )
              ],
            ),
          ),
          if (prov.loading) const LinearProgressIndicator(),
          Expanded(
            child: prov.todos.isEmpty
                ? const Center(child: Text('No todos'))
                : ListView.builder(
                    itemCount: prov.todos.length,
                    itemBuilder: (_, i) {
                      final t = prov.todos[i];
                      return ListTile(
                        leading: Checkbox(
                          value: t.done == 1,
                          onChanged: (_) => prov.toggle(t),
                        ),
                        title: Text(
                          t.title,
                          style: TextStyle(
                            decoration: t.done == 1
                                ? TextDecoration.lineThrough
                                : null,
                          ),
                        ),
                        trailing: IconButton(
                          icon: const Icon(Icons.delete),
                          onPressed: () => prov.remove(t.id!),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
