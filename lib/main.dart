import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:firebase_core/firebase_core.dart';
import 'routes.dart';

// Import các Providers & Services
import 'providers/cart_provider.dart';
import 'providers/todo_provider.dart';
import 'services/prefs_service.dart';
import 'services/auth_service.dart'; // Import AuthService thực tế

import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await PrefsService.init(); // SharedPreferences
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(const MyApp());
}

// === Provider Theme ===
class ThemeProvider extends ChangeNotifier {
  bool _isDark = PrefsService.getBool('isDark') ?? false;
  bool get isDark => _isDark;

  ThemeMode get themeMode => _isDark ? ThemeMode.dark : ThemeMode.light;

  void toggleTheme() {
    _isDark = !_isDark;
    PrefsService.setBool('isDark', _isDark);
    notifyListeners();
  }
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => CartProvider()),
        ChangeNotifierProvider(create: (_) => TodoProvider()),
        ChangeNotifierProvider(create: (_) => ThemeProvider()),
        
        // ✅ AuthService Provider - Đăng nhập
        Provider<AuthService>(create: (_) => AuthService()),
      ],
      child: Consumer<ThemeProvider>(
        builder: (context, themeProv, _) {
          return MaterialApp(
            debugShowCheckedModeBanner: false,
            title: 'HELLO FLUTTER FROM MAC QUOC TAN HIHI',
            theme: ThemeData(
              colorSchemeSeed: Colors.blue,
              brightness: Brightness.light,
              useMaterial3: true,
            ),
            darkTheme: ThemeData(
              colorSchemeSeed: Colors.deepPurple,
              brightness: Brightness.dark,
              useMaterial3: true,
            ),
            themeMode: themeProv.themeMode,

            initialRoute: AppRoutes.home,
            routes: AppRoutes.define(),
          );
        },
      ),
    );
  }
}