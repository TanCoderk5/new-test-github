import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:provider/provider.dart';

import '../services/firestore_service.dart';
import 'note_login_screen.dart';
import 'notes_list_screen.dart';

/// Màn hình root kiểm tra trạng thái đăng nhập
class NoteAppRootScreen extends StatelessWidget {
  const NoteAppRootScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<User?>(
      stream: FirebaseAuth.instance.authStateChanges(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        if (snapshot.hasData && snapshot.data != null) {
          // Người dùng đã đăng nhập
          final userId = snapshot.data!.uid;

          // Cung cấp FirestoreService cho toàn bộ subtree
          return Provider<FirestoreService>(
            create: (_) => FirestoreService(uid: userId),
            child: const NotesListScreen(),
          );
        } else {
          // Người dùng chưa đăng nhập
          return const NoteLoginScreen();
        }
      },
    );
  }
}
