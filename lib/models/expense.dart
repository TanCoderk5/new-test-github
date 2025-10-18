class Expense {
  final int? id;
  final String title;
  final double amount;
  final String category;
  final String date; // yyyy-MM-dd

  Expense({
    this.id,
    required this.title,
    required this.amount,
    required this.category,
    required this.date,
  });

  /// Chuyển object thành Map để lưu vào SQLite
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'amount': amount,
      'category': category,
      'date': date,
    };
  }

  /// Tạo object từ Map lấy từ SQLite
  factory Expense.fromMap(Map<String, dynamic> map) {
    return Expense(
      id: map['id'],
      title: map['title'],
      amount: map['amount'],
      category: map['category'],
      date: map['date'],
    );
  }

  /// Sao chép object và chỉnh sửa (giúp update dễ dàng)
  Expense copyWith({
    int? id,
    String? title,
    double? amount,
    String? category,
    String? date,
  }) {
    return Expense(
      id: id ?? this.id,
      title: title ?? this.title,
      amount: amount ?? this.amount,
      category: category ?? this.category,
      date: date ?? this.date,
    );
  }

  /// Format số tiền hiển thị với định dạng VND
  String formattedAmount() {
    return '${amount.toStringAsFixed(0)}đ';
  }
}
