class Todo {
  final int? id;
  final String title;
  final int done; // 0/1

  Todo({this.id, required this.title, this.done = 0});

  Map<String, dynamic> toMap() {
    return {'id': id, 'title': title, 'done': done};
  }

  factory Todo.fromMap(Map<String, dynamic> m) {
    return Todo(id: m['id'], title: m['title'], done: m['done']);
  }
}
