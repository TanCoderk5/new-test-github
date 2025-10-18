import 'package:flutter/material.dart';
import '../models/note_model.dart';

import 'package:provider/provider.dart';
import 'package:cloud_firestore/cloud_firestore.dart'; // ✅ Import cần thiết cho Timestamp

import '../services/firestore_service.dart';

class NoteEditorScreen extends StatefulWidget {
  final Note? note; // Null nếu là tạo mới

  const NoteEditorScreen({super.key, this.note});

  @override
  State<NoteEditorScreen> createState() => _NoteEditorScreenState();
}

class _NoteEditorScreenState extends State<NoteEditorScreen> {
  final _titleController = TextEditingController();
  final _contentController = TextEditingController();
  
  // Kiểm tra xem đây có phải là ghi chú mới không
  bool get isNewNote => widget.note == null;

  @override
  void initState() {
    super.initState();
    if (!isNewNote) {
      _titleController.text = widget.note!.title;
      _contentController.text = widget.note!.content;
    }
  }

  @override
  void dispose() {
    _titleController.dispose();
    _contentController.dispose();
    super.dispose();
  }

  Future<void> _saveNote() async {
    // Lấy FirestoreService (không cần listen)
    final firestoreService = Provider.of<FirestoreService>(context, listen: false);
    
    final newTitle = _titleController.text.trim();
    final newContent = _contentController.text.trim();

    if (newTitle.isEmpty && newContent.isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Không thể lưu ghi chú rỗng.')),
      );
      return;
    }

    if (isNewNote) {
      // ✅ TẠO MỚI: Thêm trường createdAt là Timestamp.now()
      final newNote = Note(
        id: null, // Để null để Firestore tự tạo ID
        title: newTitle,
        content: newContent,
        createdAt: Timestamp.now(), // Thêm thời gian tạo
      );
      await firestoreService.addNote(newNote);
    } else {
      // ✅ CẬP NHẬT: Giữ nguyên createdAt cũ
      final updatedNote = Note(
        id: widget.note!.id,
        title: newTitle,
        content: newContent,
        createdAt: widget.note!.createdAt,
      );
      await firestoreService.updateNote(updatedNote);
    }
    
    // Đóng màn hình sau khi lưu thành công
    if (mounted) {
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(isNewNote ? 'Tạo Ghi Chú Mới' : 'Chỉnh Sửa Ghi Chú'),
        actions: [
          IconButton(
            icon: const Icon(Icons.save),
            tooltip: 'Lưu ghi chú',
            onPressed: _saveNote,
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: _titleController,
              decoration: const InputDecoration(
                labelText: 'Tiêu đề',
                border: InputBorder.none,
                hintText: 'Nhập tiêu đề ghi chú',
              ),
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
              maxLines: 1,
            ),
            const Divider(),
            Expanded(
              child: TextField(
                controller: _contentController,
                decoration: const InputDecoration(
                  labelText: 'Nội dung',
                  border: InputBorder.none,
                  hintText: 'Nhập nội dung chi tiết',
                ),
                maxLines: null, // Cho phép nhiều dòng
                expands: true, // Chiếm hết không gian còn lại
                keyboardType: TextInputType.multiline,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
