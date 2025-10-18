import 'package:flutter/material.dart';
import '../services/prefs_service.dart';

class AuthPage extends StatefulWidget {
  const AuthPage({super.key}); // ✅ fix use_key_in_widget_constructors

  @override
  State<AuthPage> createState() => _AuthPageState();
}

class _AuthPageState extends State<AuthPage> {
  final _formKey = GlobalKey<FormState>();
  final _userCtrl = TextEditingController();
  final _passCtrl = TextEditingController();
  bool _logged = false;

  @override
  void initState() {
    super.initState();
    _logged = PrefsService.isLoggedIn();
  }

  void _login() async {
    if (!_formKey.currentState!.validate()) return;

    await PrefsService.setLoggedIn(true);
    await PrefsService.setUsername(_userCtrl.text.trim());

    if (!mounted) return; // ✅ bảo vệ context
    setState(() => _logged = true);

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Đăng nhập thành công')),
    );
  }

  void _logout() async {
    await PrefsService.setLoggedIn(false);

    if (!mounted) return; // ✅ bảo vệ context
    setState(() => _logged = false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Auth (fake)')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: _logged
            ? Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Bạn đã đăng nhập là: ${PrefsService.getUsername() ?? '-'}',
                    style: const TextStyle(fontSize: 18),
                  ),
                  const SizedBox(height: 20),
                  ElevatedButton(onPressed: _logout, child: const Text('Đăng xuất')),
                ],
              )
            : Form(
                key: _formKey,
                child: Column(
                  children: [
                    TextFormField(
                      controller: _userCtrl,
                      decoration: const InputDecoration(labelText: 'Username'),
                      validator: (v) => (v == null || v.trim().length < 3) ? 'Nhập ít nhất 3 ký tự' : null,
                    ),
                    const SizedBox(height: 12),
                    TextFormField(
                      controller: _passCtrl,
                      decoration: const InputDecoration(labelText: 'Password'),
                      obscureText: true,
                      validator: (v) => (v == null || v.length < 6) ? 'Password ít nhất 6 ký tự' : null,
                    ),
                    const SizedBox(height: 16),
                    ElevatedButton(onPressed: _login, child: const Text('Đăng nhập')),
                  ],
                ),
              ),
      ),
    );
  }
}
