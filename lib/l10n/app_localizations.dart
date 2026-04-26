import 'package:flutter/material.dart';

class AppLocalizations {
  final Locale locale;
  AppLocalizations(this.locale);

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const _localizedValues = {
    'en': {
      'app_title': 'Expense Tracker',
      'income': 'Income',
      'expenses': 'Expenses',
      'balance': 'Balance',
      'transactions': 'Transactions',
      'history': 'History',
      'statistics': 'Statistics',
      'home': 'Home',
      'add_transaction': 'Add Transaction',
      'edit_transaction': 'Edit Transaction',
      'save': 'Save Transaction',
      'update': 'Update Transaction',
      'title': 'Title',
      'amount': 'Amount',
      'category': 'Category',
      'date': 'Date',
      'expense': 'Expense',
      'clear_all': 'Clear All',
      'clear_today': 'Clear Today',
      'restore': 'Restore Last Clear',
      'search_hint': 'Search transactions...',
      'no_transactions': 'No transactions yet',
      'no_results': 'No transactions found',
      'undo': 'UNDO',
      'confirm_delete': 'Are you sure?',
      'cancel': 'Cancel',
      'delete': 'Delete',
      'custom_category': 'Custom Category Name',
      'enter_custom_category': 'Enter category name',
      'other': 'Other...',
      'enter_transaction_title': 'Enter transaction title',
      'please_enter_title': 'Please enter a title',
      'enter_amount': 'Enter amount',
      'please_enter_amount': 'Please enter an amount',
      'please_enter_valid_amount': 'Please enter a valid amount',
      'please_enter_custom_category': 'Please enter category name',
      'added': 'added',
      'updated': 'updated',
      'transactions_cleared': 'Transactions cleared',
      'add_first_hint': 'Tap the + button to add your first transaction',
      'expenses_by_category': 'Expenses by Category',
      'last_7_days_spending': 'Last 7 Days Spending',
      'no_expense_data': 'No expense data available',
      'all': 'All',
      'today': 'Today',
      'month': 'Month',
      'year': 'Year',
      'calendar': 'Calendar',
      'selected_date': 'Selected Date',
      // Expense Categories
      'cat_food': 'Food',
      'cat_transport': 'Transport',
      'cat_bills': 'Bills',
      'cat_entertainment': 'Entertainment',
      'cat_others': 'Others',
      // Income Categories
      'cat_salary': 'Salary',
      'cat_freelance': 'Freelance',
      'cat_investment': 'Investment',
      'cat_gift': 'Gift',
      'cat_bonus': 'Bonus',
      // Advanced Backup
      'recycle_bin': 'Recycle Bin',
      'backups': 'Backups',
      'restore_all': 'Restore All',
      'no_backups': 'No backups available',
      'export_data': 'Export Data (JSON)',
      'import_data': 'Import Data (JSON)',
      'backup_date': 'Backup Date',
      'items_count': 'Items',
      'data_exported': 'Data copied to clipboard',
      'invalid_json': 'Invalid JSON format',
      'data_imported': 'Data imported successfully',
      'delete_all_backups': 'Delete All Backups',
      'confirm_delete_all_backups': 'Are you sure you want to permanently delete all backups?',
      'daily_budget': 'Daily Spending Budget',
      'seven_day_overview': 'Last 7 Days Overview',
      'per_day': 'per day until month end',
      'theme': 'Theme',
      'light': 'Light',
      'dark': 'Dark',
      'system': 'System',
    },
    'ar': {
      'app_title': 'تتبع المصاريف',
      'income': 'الدخل',
      'expenses': 'المصاريف',
      'balance': 'الرصيد',
      'transactions': 'المعاملات',
      'history': 'السجل',
      'statistics': 'الإحصائيات',
      'home': 'الرئيسية',
      'add_transaction': 'إضافة معاملة',
      'edit_transaction': 'تعديل معاملة',
      'save': 'حفظ المعاملة',
      'update': 'تحديث المعاملة',
      'title': 'العنوان',
      'amount': 'المبلغ',
      'category': 'الفئة',
      'date': 'التاريخ',
      'expense': 'مصروف',
      'clear_all': 'مسح الكل',
      'clear_today': 'مسح اليوم',
      'restore': 'استعادة المسح الأخير',
      'search_hint': 'البحث في المعاملات...',
      'no_transactions': 'لا توجد معاملات بعد',
      'no_results': 'لم يتم العثور على معاملات',
      'undo': 'تراجع',
      'confirm_delete': 'هل أنت متأكد؟',
      'cancel': 'إلغاء',
      'delete': 'حذف',
      'custom_category': 'اسم فئة مخصص',
      'enter_custom_category': 'أدخل اسم الفئة',
      'other': 'أخرى...',
      'enter_transaction_title': 'أدخل عنوان المعاملة',
      'please_enter_title': 'يرجى إدخال عنوان',
      'enter_amount': 'أدخل المبلغ',
      'please_enter_amount': 'يرجى إدخال مبلغ',
      'please_enter_valid_amount': 'يرجى إدخال مبلغ صالح',
      'please_enter_custom_category': 'يرجى إدخال اسم الفئة',
      'added': 'تمت الإضافة',
      'updated': 'تم التحديث',
      'transactions_cleared': 'تم مسح المعاملات',
      'add_first_hint': 'اضغط على زر + لإضافة أول معاملة لك',
      'expenses_by_category': 'المصاريف حسب الفئة',
      'last_7_days_spending': 'الإنفاق في آخر 7 أيام',
      'no_expense_data': 'لا توجد بيانات مصاريف متاحة',
      'all': 'الكل',
      'today': 'اليوم',
      'month': 'الشهر',
      'year': 'السنة',
      'calendar': 'التقويم',
      'selected_date': 'التاريخ المحدد',
      // Expense Categories
      'cat_food': 'طعام',
      'cat_transport': 'نقل',
      'cat_bills': 'فواتير',
      'cat_entertainment': 'ترفيه',
      'cat_others': 'أخرى',
      // Income Categories
      'cat_salary': 'راتب',
      'cat_freelance': 'عمل حر',
      'cat_investment': 'استثمار',
      'cat_gift': 'هدية',
      'cat_bonus': 'مكافأة',
      // Advanced Backup
      'recycle_bin': 'سلة المهملات',
      'backups': 'النسخ الاحتياطية',
      'restore_all': 'استعادة الكل',
      'no_backups': 'لا يوجد نسخ احتياطية متاحة',
      'export_data': 'تصدير البيانات (JSON)',
      'import_data': 'استيراد البيانات (JSON)',
      'backup_date': 'تاريخ النسخة الاحتياطية',
      'items_count': 'عناصر',
      'data_exported': 'تم نسخ البيانات إلى الحافظة',
      'invalid_json': 'تنسيق JSON غير صالح',
      'data_imported': 'تم استيراد البيانات بنجاح',
      'delete_all_backups': 'حذف جميع النسخ',
      'confirm_delete_all_backups': 'هل أنت متأكد أنك تريد حذف جميع النسخ الاحتياطية نهائياً؟',
      'daily_budget': 'ميزانية الإنفاق اليومي',
      'seven_day_overview': 'نظرة عامة على آخر 7 أيام',
      'per_day': 'يومياً حتى نهاية الشهر',
      'theme': 'المظهر',
      'light': 'فاتح',
      'dark': 'داكن',
      'system': 'تلقائي',
    },
  };

  String translate(String key) {
    return _localizedValues[locale.languageCode]?[key] ?? key;
  }

  // Helper methods
  String transactionSavedMessage(String type, String action) {
    if (locale.languageCode == 'ar') {
      return '$action $type بنجاح';
    }
    return '$type $action successfully';
  }

  String getCategoryName(String category) {
    switch (category) {
      // Expense
      case 'Food':
        return translate('cat_food');
      case 'Transport':
        return translate('cat_transport');
      case 'Bills':
        return translate('cat_bills');
      case 'Entertainment':
        return translate('cat_entertainment');
      case 'Others':
        return translate('cat_others');
      
      // Income
      case 'Salary':
        return translate('cat_salary');
      case 'Freelance':
        return translate('cat_freelance');
      case 'Investment':
        return translate('cat_investment');
      case 'Gift':
        return translate('cat_gift');
      case 'Bonus':
        return translate('cat_bonus');
      
      case 'Other...':
        return translate('other');
      default:
        return category; // For custom categories
    }
  }

  // Helper getters
  String get appTitle => translate('app_title');
  String get income => translate('income');
  String get expenses => translate('expenses');
  String get balance => translate('balance');
  String get transactions => translate('transactions');
  String get history => translate('history');
  String get statistics => translate('statistics');
  String get home => translate('home');
  String get addTransaction => translate('add_transaction');
  String get editTransaction => translate('edit_transaction');
  String get save => translate('save');
  String get update => translate('update');
  String get titleHint => translate('title');
  String get amountHint => translate('amount');
  String get categoryHint => translate('category');
  String get dateHint => translate('date');
  String get expense => translate('expense');
  String get clearAll => translate('clear_all');
  String get clearToday => translate('clear_today');
  String get restore => translate('restore');
  String get searchHint => translate('search_hint');
  String get noTransactions => translate('no_transactions');
  String get noResults => translate('no_results');
  String get undo => translate('undo');
  String get confirmDelete => translate('confirm_delete');
  String get cancel => translate('cancel');
  String get delete => translate('delete');
  String get customCategory => translate('custom_category');
  String get enterCustomCategory => translate('enter_custom_category');
  String get other => translate('other');
  String get enterTransactionTitle => translate('enter_transaction_title');
  String get pleaseEnterTitle => translate('please_enter_title');
  String get enterAmount => translate('enter_amount');
  String get pleaseEnterAmount => translate('please_enter_amount');
  String get pleaseEnterValidAmount => translate('please_enter_valid_amount');
  String get pleaseEnterCustomCategory => translate('please_enter_custom_category');
  String get added => translate('added');
  String get updated => translate('updated');
  String get transactionsCleared => translate('transactions_cleared');
  String get addFirstHint => translate('add_first_hint');
  String get expensesByCategory => translate('expenses_by_category');
  String get last7DaysSpending => translate('last_7_days_spending');
  String get noExpenseData => translate('no_expense_data');
  String get all => translate('all');
  String get today => translate('today');
  String get month => translate('month');
  String get year => translate('year');
  String get calendar => translate('calendar');
  String get selectedDateLabel => translate('selected_date');
  
  String get recycleBin => translate('recycle_bin');
  String get backupDate => translate('backup_date');
  String get itemsCount => translate('items_count');
  String get restoreAll => translate('restore_all');
  String get noBackups => translate('no_backups');
  String get exportData => translate('export_data');
  String get importData => translate('import_data');
  String get dataExported => translate('data_exported');
  String get invalidJson => translate('invalid_json');
  String get dataImported => translate('data_imported');
  String get deleteAllBackups => translate('delete_all_backups');
  String get confirmDeleteAllBackups => translate('confirm_delete_all_backups');
  String get dailyBudget => translate('daily_budget');
  String get sevenDayOverview => translate('seven_day_overview');
  String get perDay => translate('per_day');
  String get theme => translate('theme');
  String get light => translate('light');
  String get dark => translate('dark');
  String get system => translate('system');
}

class AppLocalizationsDelegate extends LocalizationsDelegate<AppLocalizations> {
  const AppLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) => ['en', 'ar'].contains(locale.languageCode);

  @override
  Future<AppLocalizations> load(Locale locale) async {
    return AppLocalizations(locale);
  }

  @override
  bool shouldReload(AppLocalizationsDelegate old) => false;
}
