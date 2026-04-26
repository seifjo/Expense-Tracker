import 'package:hive/hive.dart';

part 'transaction.g.dart';

/// Transaction model representing an income or expense entry
/// 
/// This model uses Hive for local persistence with TypeAdapter
/// All fields are stored locally and can be retrieved after app restart
@HiveType(typeId: 0)
class Transaction {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String title;

  @HiveField(2)
  final double amount;

  @HiveField(3)
  final String category;

  @HiveField(4)
  final DateTime date;

  @HiveField(5)
  final bool isIncome;

  Transaction({
    required this.id,
    required this.title,
    required this.amount,
    required this.category,
    required this.date,
    required this.isIncome,
  });

  /// Copy transaction with updated fields
  Transaction copyWith({
    String? id,
    String? title,
    double? amount,
    String? category,
    DateTime? date,
    bool? isIncome,
  }) {
    return Transaction(
      id: id ?? this.id,
      title: title ?? this.title,
      amount: amount ?? this.amount,
      category: category ?? this.category,
      date: date ?? this.date,
      isIncome: isIncome ?? this.isIncome,
    );
  }

  /// Format amount with currency symbol
  String get formattedAmount {
    return '\$${amount.toStringAsFixed(2)}';
  }

  /// Check if transaction is from today
  bool get isToday {
    final now = DateTime.now();
    return date.year == now.year &&
        date.month == now.month &&
        date.day == now.day;
  }

  /// Check if transaction is from this month
  bool get isThisMonth {
    final now = DateTime.now();
    return date.year == now.year && date.month == now.month;
  }

  /// Check if transaction is from this year
  bool get isThisYear {
    final now = DateTime.now();
    return date.year == now.year;
  }

  @override
  String toString() {
    return 'Transaction(id: $id, title: $title, amount: $amount, category: $category, date: $date, isIncome: $isIncome)';
  }

  /// Convert to JSON map
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'amount': amount,
      'category': category,
      'date': date.toIso8601String(),
      'isIncome': isIncome,
    };
  }

  /// Create from JSON map
  factory Transaction.fromJson(Map<String, dynamic> json) {
    return Transaction(
      id: json['id'],
      title: json['title'],
      amount: (json['amount'] as num).toDouble(),
      category: json['category'],
      date: DateTime.parse(json['date']),
      isIncome: json['isIncome'],
    );
  }
}

/// Available expense categories
/// Available transaction categories
class TransactionCategory {
  // Expense Categories
  static const String food = 'Food';
  static const transport = 'Transport';
  static const bills = 'Bills';
  static const entertainment = 'Entertainment';
  static const others = 'Others';

  // Income Categories
  static const String salary = 'Salary';
  static const String freelance = 'Freelance';
  static const String investment = 'Investment';
  static const String gift = 'Gift';
  static const String bonus = 'Bonus';

  static const String other = 'Other...';

  static List<String> get expenseCategories => [
        food,
        transport,
        bills,
        entertainment,
        others,
        other,
      ];

  static List<String> get incomeCategories => [
        salary,
        freelance,
        investment,
        gift,
        bonus,
        other,
      ];

  static List<String> get all => [
        food,
        transport,
        bills,
        entertainment,
        others,
        salary,
        freelance,
        investment,
        gift,
        bonus,
        other,
      ];
}
