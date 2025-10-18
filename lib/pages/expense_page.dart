import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/expense.dart';
import '../services/expense_db.dart';

class ExpensePage extends StatefulWidget {
  const ExpensePage({super.key});

  @override
  State<ExpensePage> createState() => _ExpensePageState();
}

class _ExpensePageState extends State<ExpensePage> {
  final _formKey = GlobalKey<FormState>();
  final _titleCtrl = TextEditingController();
  final _amountCtrl = TextEditingController();
  String _category = 'Ăn uống';
  List<Expense> _expenses = [];
  double _total = 0.0;
  String _statType = 'month'; // 'day' hoặc 'month'

  @override
  void initState() {
    super.initState();
    _loadExpenses();
  }

  Future<void> _loadExpenses() async {
    final data = await ExpenseDB.getAllExpenses();
    await _loadTotal();
    setState(() {
      _expenses = data;
    });
  }

  Future<void> _loadTotal() async {
    if (_statType == 'month') {
      final now = DateFormat('yyyy-MM').format(DateTime.now());
      _total = await ExpenseDB.getTotalByMonth(now);
    } else {
      final today = DateFormat('yyyy-MM-dd').format(DateTime.now());
      _total = await ExpenseDB.getTotalByDay(today);
    }
    setState(() {});
  }

  Future<void> _addExpense() async {
    if (_formKey.currentState!.validate()) {
      final expense = Expense(
        title: _titleCtrl.text,
        amount: double.parse(_amountCtrl.text),
        category: _category,
        date: DateFormat('yyyy-MM-dd').format(DateTime.now()),
      );
      await ExpenseDB.insertExpense(expense);
      _titleCtrl.clear();
      _amountCtrl.clear();
      await _loadExpenses();
    }
  }

  Future<void> _editExpense(Expense e) async {
    final _editTitleCtrl = TextEditingController(text: e.title);
    final _editAmountCtrl = TextEditingController(text: e.amount.toString());
    String _editCategory = e.category;

    await showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text('Chỉnh sửa khoản chi'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: _editTitleCtrl,
              decoration: InputDecoration(labelText: 'Tên khoản chi'),
            ),
            TextField(
              controller: _editAmountCtrl,
              decoration: InputDecoration(labelText: 'Số tiền'),
              keyboardType: TextInputType.number,
            ),
            DropdownButton<String>(
              value: _editCategory,
              items: ['Ăn uống', 'Mua sắm', 'Giải trí', 'Khác']
                  .map((c) => DropdownMenuItem(value: c, child: Text(c)))
                  .toList(),
              onChanged: (v) => setState(() => _editCategory = v!),
            ),
          ],
        ),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(context), child: Text('Hủy')),
          ElevatedButton(
            onPressed: () async {
              final updated = Expense(
                id: e.id,
                title: _editTitleCtrl.text,
                amount: double.parse(_editAmountCtrl.text),
                category: _editCategory,
                date: e.date,
              );
              await ExpenseDB.updateExpense(updated);
              await _loadExpenses();
              Navigator.pop(context);
            },
            child: Text('Lưu'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('🧮 Quản lý chi tiêu'),
        actions: [
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: Center(
              child: Text(
                'Tổng: ${_total.toStringAsFixed(0)}đ',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
          ),
          PopupMenuButton<String>(
            onSelected: (v) async {
              _statType = v;
              await _loadTotal();
            },
            itemBuilder: (_) => [
              PopupMenuItem(value: 'day', child: Text('Thống kê theo ngày')),
              PopupMenuItem(value: 'month', child: Text('Thống kê theo tháng')),
            ],
            icon: Icon(Icons.bar_chart),
          )
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: Form(
              key: _formKey,
              child: Column(
                children: [
                  TextFormField(
                    controller: _titleCtrl,
                    decoration: InputDecoration(labelText: 'Tên khoản chi'),
                    validator: (v) =>
                        v!.isEmpty ? 'Nhập tên khoản chi' : null,
                  ),
                  TextFormField(
                    controller: _amountCtrl,
                    decoration: InputDecoration(labelText: 'Số tiền'),
                    keyboardType: TextInputType.number,
                    validator: (v) => v!.isEmpty ? 'Nhập số tiền' : null,
                  ),
                  DropdownButtonFormField<String>(
                    value: _category,
                    items: ['Ăn uống', 'Mua sắm', 'Giải trí', 'Khác']
                        .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                        .toList(),
                    onChanged: (v) => setState(() => _category = v!),
                    decoration: InputDecoration(labelText: 'Loại chi tiêu'),
                  ),
                  SizedBox(height: 10),
                  ElevatedButton(
                    onPressed: _addExpense,
                    child: Text('Thêm chi tiêu'),
                  ),
                ],
              ),
            ),
          ),
          Divider(),
          Expanded(
            child: ListView.builder(
              itemCount: _expenses.length,
              itemBuilder: (_, i) {
                final e = _expenses[i];
                return ListTile(
                  title: Text(e.title),
                  subtitle: Text('${e.category} • ${e.date}'),
                  trailing: Text('-${e.amount.toStringAsFixed(0)}đ'),
                  onLongPress: () {
                    showModalBottomSheet(
                        context: context,
                        builder: (_) => Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                ListTile(
                                  leading: Icon(Icons.edit),
                                  title: Text('Chỉnh sửa'),
                                  onTap: () {
                                    Navigator.pop(context);
                                    _editExpense(e);
                                  },
                                ),
                                ListTile(
                                  leading: Icon(Icons.delete),
                                  title: Text('Xóa'),
                                  onTap: () async {
                                    Navigator.pop(context);
                                    await ExpenseDB.deleteExpense(e.id!);
                                    await _loadExpenses();
                                  },
                                ),
                              ],
                            ));
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
