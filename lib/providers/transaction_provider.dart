import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../models/transaction.dart';

/// Transaction Provider for state management
/// 
/// Manages all transaction CRUD operations, filtering, and statistics calculation
/// Uses Hive for local persistence and notifies listeners on data changes
class TransactionProvider extends ChangeNotifier {
  late Box<Transaction> _transactionBox;
  late Box<String> _backupBox;
  String _currentFilter = 'All';
  DateTime? _selectedDate;
  List<Transaction> _transactions = [];

  // Getters
  List<Transaction> get transactions => _transactions;
  String get currentFilter => _currentFilter;
  DateTime? get selectedDate => _selectedDate;
  
  /// Check if there are any persistent backups available
  bool get canRestore => _backupBox.isNotEmpty;

  /// Get list of all persistent backups (most recent first)
  List<Map<String, dynamic>> get backups {
    final list = _backupBox.keys.map((key) {
      final data = jsonDecode(_backupBox.get(key)!);
      return {
        'id': key,
        'timestamp': DateTime.parse(data['timestamp']),
        'count': (data['items'] as List).length,
      };
    }).toList();
    list.sort((a, b) => (b['timestamp'] as DateTime).compareTo(a['timestamp'] as DateTime));
    return list;
  }

  /// Initialize Hive box and load transactions
  Future<void> initializeHive() async {
    _transactionBox = await Hive.openBox<Transaction>('transactions');
    _backupBox = await Hive.openBox<String>('backups_v2');
    await loadTransactions();
  }

  /// Load all transactions from Hive
  Future<void> loadTransactions() async {
    _transactions = _transactionBox.values.toList();
    _applyFilter();
    notifyListeners();
  }

  /// Add a new transaction
  Future<void> addTransaction(Transaction transaction) async {
    await _transactionBox.put(transaction.id, transaction);
    await loadTransactions();
  }

  /// Delete a transaction by ID
  Future<void> deleteTransaction(String id) async {
    final item = _transactionBox.get(id);
    if (item != null) {
      await _saveToPersistentBackup([item]);
      await _transactionBox.delete(id);
      await loadTransactions();
    }
  }

  /// Update an existing transaction
  Future<void> updateTransaction(Transaction transaction) async {
    await _transactionBox.put(transaction.id, transaction);
    await loadTransactions();
  }

  Future<void> clearAllTransactions() async {
    final allItems = _transactionBox.values.toList();
    if (allItems.isEmpty) return;

    await _saveToPersistentBackup(allItems);
    await _transactionBox.clear();
    await loadTransactions();
  }

  Future<void> clearTodayTransactions() async {
    final today = DateTime.now();
    final itemsToDelete = _transactionBox.values
        .where((t) =>
            t.date.year == today.year &&
            t.date.month == today.month &&
            t.date.day == today.day)
        .toList();

    if (itemsToDelete.isEmpty) return;

    await _saveToPersistentBackup(itemsToDelete);
    
    for (var item in itemsToDelete) {
      await _transactionBox.delete(item.id);
    }
    await loadTransactions();
  }

  /// Save a set of transactions to the persistent backup box
  Future<void> _saveToPersistentBackup(List<Transaction> items) async {
    final backupData = {
      'timestamp': DateTime.now().toIso8601String(),
      'items': items.map((t) => t.toJson()).toList(),
    };
    
    final key = DateTime.now().millisecondsSinceEpoch.toString();
    await _backupBox.put(key, jsonEncode(backupData));
    notifyListeners();
  }

  /// Restore the last cleared transactions (Undo functionality)
  Future<void> restoreLastTransactions() async {
    if (_backupBox.isEmpty) return;
    
    final sortedBackups = backups;
    if (sortedBackups.isEmpty) return;
    
    await restoreFromBackup(sortedBackups.first['id']);
  }

  /// Restore a specific historical backup by its ID
  Future<void> restoreFromBackup(String backupId) async {
    final rawData = _backupBox.get(backupId);
    if (rawData == null) return;

    final data = jsonDecode(rawData);
    final List items = data['items'];

    for (var item in items) {
      final transaction = Transaction.fromJson(item);
      await _transactionBox.put(transaction.id, transaction);
    }

    // Optionally remove backup after restore, or keep it?
    // For "Recycle Bin" behavior, we might want to remove it.
    await _backupBox.delete(backupId);
    
    await loadTransactions();
  }

  /// Delete a specific backup permanently
  Future<void> deleteBackup(String backupId) async {
    await _backupBox.delete(backupId);
    notifyListeners();
  }

  /// Delete all backups permanently
  Future<void> clearAllBackups() async {
    await _backupBox.clear();
    notifyListeners();
  }

  /// Export current database to JSON string for portability
  String exportToJson() {
    final allItems = _transactionBox.values.toList();
    return jsonEncode(allItems.map((t) => t.toJson()).toList());
  }

  /// Import database from JSON string
  Future<void> importFromJson(String jsonString) async {
    try {
      final List data = jsonDecode(jsonString);
      for (var item in data) {
        final transaction = Transaction.fromJson(item);
        await _transactionBox.put(transaction.id, transaction);
      }
      await loadTransactions();
    } catch (e) {
      debugPrint('Error importing JSON: $e');
      rethrow;
    }
  }

  /// Restore the last cleared transactions (legacy stub for UI compatibility)
  Future<void> restoreTransactions() => restoreLastTransactions();

  /// Set filter and apply it
  void setFilter(String filter) {
    _currentFilter = filter;
    _selectedDate = null; // Reset specific date when choosing general filters
    _applyFilter();
    notifyListeners();
  }

  /// Set a specific date filter (Calendar mode)
  void setDateFilter(DateTime date) {
    _currentFilter = 'Date';
    _selectedDate = date;
    _applyFilter();
    notifyListeners();
  }

  /// Apply current filter to transactions
  void _applyFilter() {
    List<Transaction> allTransactions = _transactionBox.values.toList();
    
    switch (_currentFilter) {
      case 'Today':
        _transactions = allTransactions.where((t) => t.isToday).toList();
        break;
      case 'Month':
        _transactions = allTransactions.where((t) => t.isThisMonth).toList();
        break;
      case 'Year':
        _transactions = allTransactions.where((t) => t.isThisYear).toList();
        break;
      case 'Date':
        if (_selectedDate != null) {
          _transactions = allTransactions.where((t) =>
            t.date.year == _selectedDate!.year &&
            t.date.month == _selectedDate!.month &&
            t.date.day == _selectedDate!.day
          ).toList();
        }
        break;
      default:
        _transactions = allTransactions;
    }
    
    // Sort by date (newest first)
    _transactions.sort((a, b) => b.date.compareTo(a.date));
  }

  /// Calculate total income
  double get totalIncome {
    return _transactions
        .where((t) => t.isIncome)
        .fold(0.0, (sum, t) => sum + t.amount);
  }

  /// Calculate total expenses
  double get totalExpenses {
    return _transactions
        .where((t) => !t.isIncome)
        .fold(0.0, (sum, t) => sum + t.amount);
  }

  /// Calculate balance (income - expenses)
  double get balance => totalIncome - totalExpenses;

  /// Get total income for last 7 days
  double get last7DaysTotalIncome {
    final now = DateTime.now();
    final sevenDaysAgo = DateTime(now.year, now.month, now.day - 7);
    return _transactionBox.values
        .where((t) => t.isIncome && t.date.isAfter(sevenDaysAgo))
        .fold(0.0, (sum, t) => sum + t.amount);
  }

  /// Get total expenses for last 7 days
  double get last7DaysTotalExpenses {
    final now = DateTime.now();
    final sevenDaysAgo = DateTime(now.year, now.month, now.day - 7);
    return _transactionBox.values
        .where((t) => !t.isIncome && t.date.isAfter(sevenDaysAgo))
        .fold(0.0, (sum, t) => sum + t.amount);
  }

  /// Get expenses grouped by category for last 7 days (Pie Chart)
  Map<String, double> get last7DaysExpensesByCategory {
    Map<String, double> categoryTotals = {};
    final now = DateTime.now();
    final sevenDaysAgo = DateTime(now.year, now.month, now.day - 7);
    
    for (var transaction in _transactionBox.values) {
      if (!transaction.isIncome && transaction.date.isAfter(sevenDaysAgo)) {
        categoryTotals[transaction.category] = 
            (categoryTotals[transaction.category] ?? 0) + transaction.amount;
      }
    }
    return categoryTotals;
  }

  /// Calculate daily spending budget until end of month
  double get dailyBudgetRemaining {
    final now = DateTime.now();
    final lastDayOfMonth = DateTime(now.year, now.month + 1, 0).day;
    final remainingDays = lastDayOfMonth - now.day + 1;
    
    final currentBalance = balance;
    if (currentBalance <= 0) return 0.0;
    
    return currentBalance / remainingDays;
  }

  /// Get expenses grouped by category for pie chart (Filtered by Home Selection)
  Map<String, double> get expensesByCategory {
    Map<String, double> categoryTotals = {};
    
    for (var transaction in _transactions) {
      if (!transaction.isIncome) {
        categoryTotals[transaction.category] = 
            (categoryTotals[transaction.category] ?? 0) + transaction.amount;
      }
    }
    
    return categoryTotals;
  }

  /// Get last 7 days spending for bar chart
  Map<DateTime, double> get last7DaysSpending {
    Map<DateTime, double> dailySpending = {};
    DateTime now = DateTime.now();
    
    // Initialize last 7 days with 0
    for (int i = 6; i >= 0; i--) {
      DateTime day = DateTime(now.year, now.month, now.day - i);
      dailySpending[day] = 0.0;
    }
    
    // Add actual spending
    for (var transaction in _transactionBox.values) {
      if (!transaction.isIncome) {
        DateTime transactionDate = DateTime(
          transaction.date.year,
          transaction.date.month,
          transaction.date.day,
        );
        
        if (dailySpending.containsKey(transactionDate)) {
          dailySpending[transactionDate] = 
              dailySpending[transactionDate]! + transaction.amount;
        }
      }
    }
    
    return dailySpending;
  }

}
