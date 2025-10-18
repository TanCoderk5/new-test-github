import 'package:flutter/material.dart';
import '../services/prefs_service.dart';

class CounterPage extends StatefulWidget {
  @override
  _CounterPageState createState() => _CounterPageState();
}

class _CounterPageState extends State<CounterPage> {
  int _count = 0;

  @override
  void initState() {
    super.initState();
    _count = PrefsService.getCounter();
  }

  void _increment() {
    setState(() => _count++);
    PrefsService.setCounter(_count);
  }
  void _decrement() {
    setState(() => _count = (_count > 0 ? _count - 1 : 0));
    PrefsService.setCounter(_count);
  }
  void _reset() {
    setState(() => _count = 0);
    PrefsService.setCounter(_count);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Counter (shared_prefs)')),
      body: Center(
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          Text('Count', style: TextStyle(fontSize: 20)),
          SizedBox(height: 8),
          Text('$_count', style: TextStyle(fontSize: 48, fontWeight: FontWeight.bold)),
          SizedBox(height: 16),
          Row(mainAxisSize: MainAxisSize.min, children: [
            ElevatedButton(onPressed: _decrement, child: Icon(Icons.remove)),
            SizedBox(width: 12),
            ElevatedButton(onPressed: _increment, child: Icon(Icons.add)),
            SizedBox(width: 12),
            OutlinedButton(onPressed: _reset, child: Text('Reset')),
          ])
        ]),
      ),
    );
  }
}
