import 'package:cloud_firestore/cloud_firestore.dart';

class FirestoreService {
  final String uid;
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  FirestoreService({required this.uid});

  /// Thêm ghi chú mới
  Future<void> addNote(dynamic note) async {
    try {
      // Nếu note là object Note
      if (note is Map) {
        await _db
            .collection('users')
            .doc(uid)
            .collection('notes')
            .add({
              'title': note['title'],
              'content': note['content'],
              'createdAt': note['createdAt'] ?? FieldValue.serverTimestamp(),
              'updatedAt': FieldValue.serverTimestamp(),
            });
      } else {
        // Giả định note có các property title, content, createdAt
        await _db
            .collection('users')
            .doc(uid)
            .collection('notes')
            .add({
              'title': note.title,
              'content': note.content,
              'createdAt': note.createdAt ?? FieldValue.serverTimestamp(),
              'updatedAt': FieldValue.serverTimestamp(),
            });
      }
    } catch (e) {
      print('Error adding note: $e');
    }
  }

  /// Lấy danh sách ghi chú (real-time)
  Stream<List<DocumentSnapshot>> getNotes() {
    return _db
        .collection('users')
        .doc(uid)
        .collection('notes')
        .orderBy('updatedAt', descending: true)
        .snapshots()
        .map((snapshot) => snapshot.docs);
  }

  /// Cập nhật ghi chú
  Future<void> updateNote(dynamic note) async {
    try {
      final noteId = note.id;
      if (noteId == null) {
        print('Error: Note ID cannot be null for update');
        return;
      }
      
      await _db
          .collection('users')
          .doc(uid)
          .collection('notes')
          .doc(noteId)
          .update({
            'title': note.title,
            'content': note.content,
            'updatedAt': FieldValue.serverTimestamp(),
          });
    } catch (e) {
      print('Error updating note: $e');
    }
  }

  /// Xóa ghi chú
  Future<void> deleteNote(String noteId) async {
    try {
      await _db
          .collection('users')
          .doc(uid)
          .collection('notes')
          .doc(noteId)
          .delete();
    } catch (e) {
      print('Error deleting note: $e');
    }
  }
}