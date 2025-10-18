import 'package:flutter/material.dart';

// ✅ Import tất cả các trang có trong app
import 'pages/home_page.dart';
import 'pages/counter_page.dart';
import 'pages/todo_page.dart';
import 'pages/api_list_page.dart';
import 'pages/auth_page.dart';
import 'pages/cart_page.dart';
import 'pages/expense_page.dart';
import 'pages/photo_gallery_page.dart'; // 📸 Import trang Gallery & Camera

// 🚀 Import trang Ghi chú Đám mây
import 'screens/notes_root_screen.dart'; 

// ⚠️ Đã đổi tên lớp từ 'Routes' thành 'AppRoutes'
class AppRoutes {
  // 🔗 Khai báo các route name (Đã sửa 'api' thành 'apiList' cho rõ ràng)
  static const String home = '/';
  static const String counter = '/counter';
  static const String todo = '/todo';
  static const String apiList = '/apiList'; 
  static const String auth = '/auth';
  static const String cart = '/cart';
  static const String expense = '/expense';
  static const String photoGallery = '/photoGallery'; // 📸 Route mới
  static const String notes = '/notes'; // 🚀 Route mới cho Ghi chú Đám mây

  // 🗺️ Đã đổi tên hàm từ 'getRoutes' thành 'define' và loại bỏ const khỏi các widget
  static Map<String, WidgetBuilder> define() {
    return {
      home: (_) => HomePage(), // Đã xóa 'const' để tránh lỗi
      counter: (_) => CounterPage(), // Đã xóa 'const'
      todo: (_) => TodoPage(), // Đã xóa 'const'
      apiList: (_) => ApiListPage(), // Đã xóa 'const'
      auth: (_) => AuthPage(), // Đã xóa 'const'
      cart: (_) => CartPage(), // Đã xóa 'const'
      expense: (_) => ExpensePage(), // Đã xóa 'const'
      photoGallery: (_) => PhotoGalleryPage(), // Đã xóa 'const'
      notes: (_) => NoteAppRootScreen(), // 🚀 Map route mới đến màn hình Ghi chú
    };
  }
}
