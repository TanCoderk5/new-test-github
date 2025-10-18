import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../routes.dart';
import '../main.dart'; // Import main.dart để truy cập ThemeProvider

class HomePage extends StatefulWidget {
  const HomePage({super.key}); // Thêm key
  
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {

  // Danh sách các item
  final List<Map<String, String>> items = [
    {'title': '🧮 Counter', 'route': AppRoutes.counter}, // Đã sửa Routes -> AppRoutes
    {'title': '📝 Todo (SQLite)', 'route': AppRoutes.todo},
    {'title': '🌐 API List', 'route': AppRoutes.apiList}, // Đã sửa Routes.api thành AppRoutes.apiList
    {'title': '🔑 Auth', 'route': AppRoutes.auth},
    {'title': '🛒 Cart', 'route': AppRoutes.cart},
    {'title': '💰 Quản lý chi tiêu (SQLite)', 'route': AppRoutes.expense},
    // ✅ CHỨC NĂNG CAMERA MỚI ĐƯỢC THÊM VÀO
    {'title': '📸 Gallery & Camera', 'route': AppRoutes.photoGallery}, 
    // 🚀 CHỨC NĂNG GHI CHÚ FIREBASE ĐƯỢC THÊM VÀO
    {'title': '☁️ Ghi chú Đám mây (Firebase)', 'route': AppRoutes.notes},
  ];

  @override
  Widget build(BuildContext context) {
    // ⚠️ SỬ DỤNG PROVIDER ĐỂ LẤY VÀ THAY ĐỔI THEME
    final themeProvider = Provider.of<ThemeProvider>(context);
    final isDarkMode = themeProvider.isDark;
    
    // Màu sắc động dựa trên chế độ sáng/tối
    final bgColor = Theme.of(context).colorScheme.background; // Dùng màu nền theme
    final textColor = isDarkMode ? Colors.white : Colors.black;
    final cardColor = isDarkMode ? Colors.blueGrey[800] : Colors.white;
    final dividerColor = isDarkMode ? Colors.grey[700] : Colors.grey[300];
    final iconColor = isDarkMode ? Colors.white70 : Colors.grey[700];

    return Scaffold(
      backgroundColor: bgColor,
      appBar: AppBar(
        title: const Text('📱 Hello Flutter by Mạc Quốc Tân 😎'),
        backgroundColor: Theme.of(context).colorScheme.primary, // Đặt lại màu AppBar dựa trên Theme
        foregroundColor: Theme.of(context).colorScheme.onPrimary, // Đặt màu icon/text trên AppBar
        actions: [
          IconButton(
            icon: Icon(
              isDarkMode ? Icons.dark_mode : Icons.light_mode,
              color: Theme.of(context).colorScheme.onPrimary, // Dùng màu ngược của primary
            ),
            tooltip: 'Đổi chế độ màu',
            onPressed: () {
              // GỌI PROVIDER ĐỂ ĐỔI MÀU (thay thế setState cục bộ)
              themeProvider.toggleTheme();
            },
          ),
        ],
      ),
      body: AnimatedContainer(
        duration: const Duration(milliseconds: 400),
        padding: const EdgeInsets.all(12),
        color: bgColor,
        child: ListView.separated(
          itemCount: items.length,
          separatorBuilder: (_, __) => Divider(
            color: dividerColor,
          ),
          itemBuilder: (_, i) {
            final item = items[i];
            
            // Highlight chức năng mới
            final isNewFeature = item['route'] == AppRoutes.photoGallery || item['route'] == AppRoutes.notes;
            final specialCardColor = isNewFeature
                ? (isDarkMode ? Colors.indigo[800] : Colors.lightBlue[100]) // Màu đặc biệt mới
                : cardColor;
            final specialTextColor = isNewFeature
                ? (isDarkMode ? Colors.cyanAccent : Colors.indigo) // Màu chữ đặc biệt mới
                : textColor;

            return Card(
              color: specialCardColor,
              elevation: 4,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
                side: isNewFeature
                    ? BorderSide(
                        color: isDarkMode ? Colors.cyanAccent : Colors.indigo,
                        width: 2)
                    : BorderSide.none,
              ),
              child: ListTile(
                contentPadding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                title: Text(
                  item['title']!,
                  style: TextStyle(
                    color: specialTextColor,
                    fontWeight: FontWeight.w700,
                    fontSize: 18,
                  ),
                ),
                trailing: Icon(
                  Icons.arrow_forward_ios,
                  color: isNewFeature ? specialTextColor : iconColor,
                ),
                onTap: () => Navigator.pushNamed(context, item['route']!),
              ),
            );
          },
        ),
      ),
      // FloatingActionButton cũng dùng Provider
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: Theme.of(context).colorScheme.secondary,
        icon: Icon(Icons.color_lens, color: Theme.of(context).colorScheme.onSecondary),
        label: Text('Đổi màu nền', style: TextStyle(color: Theme.of(context).colorScheme.onSecondary)),
        onPressed: () {
          themeProvider.toggleTheme(); // GỌI PROVIDER ĐỂ ĐỔI MÀU
        },
      ),
    );
  }
}
