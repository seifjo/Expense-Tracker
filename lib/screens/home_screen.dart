import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/transaction_provider.dart';
import '../l10n/app_localizations.dart';
import '../main.dart'; // For LocaleProvider
import '../widgets/summary_card.dart';
import '../widgets/filter_chips.dart';
import '../widgets/transaction_card.dart';
import 'add_transaction_screen.dart';
import 'history_screen.dart';
import 'statistics_screen.dart';
import 'backup_restore_screen.dart';

/// Home Screen - Main screen of the app
///
/// Displays:
/// - Summary cards (Income, Expenses, Balance)
/// - Filter chips for time period filtering
/// - List of transactions
/// - Floating action button to add new transactions
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final settingsProvider =
        Provider.of<SettingsProvider>(context, listen: false);

    return Scaffold(
      appBar: AppBar(
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset(
              'assets/images/logo.png',
              height: 32,
              errorBuilder: (context, error, stackTrace) =>
                  const Icon(Icons.account_balance_wallet, size: 28),
            ),
            const SizedBox(width: 10),
            Text(
              l10n.appTitle,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ],
        ),
        actions: [
          PopupMenuButton<String>(
            onSelected: (value) async {
              final provider =
                  Provider.of<TransactionProvider>(context, listen: false);
              if (value == 'clear_all') {
                final confirm = await _showConfirmDialog(
                  context,
                  l10n.clearAll,
                  l10n.confirmDelete,
                );
                if (confirm == true) {
                  await provider.clearAllTransactions();
                  if (mounted) _showUndoSnackbar(context, provider);
                }
              } else if (value == 'clear_today') {
                final confirm = await _showConfirmDialog(
                  context,
                  l10n.clearToday,
                  l10n.confirmDelete,
                );
                if (confirm == true) {
                  await provider.clearTodayTransactions();
                  if (mounted) _showUndoSnackbar(context, provider);
                }
              } else if (value == 'restore') {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) => const BackupRestoreScreen()),
                );
              } else if (value == 'toggle_lang') {
                final newLocale = settingsProvider.locale.languageCode == 'en'
                    ? const Locale('ar')
                    : const Locale('en');
                settingsProvider.setLocale(newLocale);
              } else if (value == 'theme_light') {
                settingsProvider.setThemeMode(ThemeMode.light);
              } else if (value == 'theme_dark') {
                settingsProvider.setThemeMode(ThemeMode.dark);
              } else if (value == 'theme_system') {
                settingsProvider.setThemeMode(ThemeMode.system);
              }
            },
            itemBuilder: (context) {
              return [
                PopupMenuItem(
                  value: 'clear_today',
                  child: Row(
                    children: [
                      const Icon(Icons.today, size: 20),
                      const SizedBox(width: 8),
                      Text(l10n.clearToday),
                    ],
                  ),
                ),
                PopupMenuItem(
                  value: 'clear_all',
                  child: Row(
                    children: [
                      const Icon(Icons.delete_sweep,
                          size: 20, color: Colors.red),
                      const SizedBox(width: 8),
                      Text(l10n.clearAll,
                          style: const TextStyle(color: Colors.red)),
                    ],
                  ),
                ),
                PopupMenuItem(
                  value: 'restore',
                  child: Row(
                    children: [
                      const Icon(Icons.delete_outline, size: 20),
                      const SizedBox(width: 8),
                      Text(l10n.recycleBin),
                    ],
                  ),
                ),
                PopupMenuItem(
                  value: 'toggle_lang',
                  child: Row(
                    children: [
                      const Icon(Icons.language, size: 20),
                      const SizedBox(width: 8),
                      Text(settingsProvider.locale.languageCode == 'en'
                          ? 'العربية'
                          : 'English'),
                    ],
                  ),
                ),
                const PopupMenuDivider(),
                CheckedPopupMenuItem(
                  value: 'theme_light',
                  checked: settingsProvider.themeMode == ThemeMode.light,
                  child: Row(
                    children: [
                      const Icon(Icons.light_mode, size: 20),
                      const SizedBox(width: 8),
                      Text(l10n.light),
                    ],
                  ),
                ),
                CheckedPopupMenuItem(
                  value: 'theme_dark',
                  checked: settingsProvider.themeMode == ThemeMode.dark,
                  child: Row(
                    children: [
                      const Icon(Icons.dark_mode, size: 20),
                      const SizedBox(width: 8),
                      Text(l10n.dark),
                    ],
                  ),
                ),
                CheckedPopupMenuItem(
                  value: 'theme_system',
                  checked: settingsProvider.themeMode == ThemeMode.system,
                  child: Row(
                    children: [
                      const Icon(Icons.settings_brightness, size: 20),
                      const SizedBox(width: 8),
                      Text(l10n.system),
                    ],
                  ),
                ),
              ];
            },
          ),
        ],
        elevation: 0,
        centerTitle: true,
      ),
      body: _buildBody(),
      floatingActionButton: _currentIndex != 2 // Hide FAB on Statistics tab
          ? FloatingActionButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) => const AddTransactionScreen()),
                );
              },
              child: const Icon(Icons.add),
            )
          : null,
      bottomNavigationBar: NavigationBar(
        selectedIndex: _currentIndex,
        onDestinationSelected: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        destinations: [
          NavigationDestination(
            icon: const Icon(Icons.home_outlined),
            selectedIcon: const Icon(Icons.home),
            label: l10n.home,
          ),
          NavigationDestination(
            icon: const Icon(Icons.history_outlined),
            selectedIcon: const Icon(Icons.history),
            label: l10n.history,
          ),
          NavigationDestination(
            icon: const Icon(Icons.pie_chart_outline),
            selectedIcon: const Icon(Icons.pie_chart),
            label: l10n.statistics,
          ),
        ],
      ),
    );
  }

  Widget _buildBody() {
    switch (_currentIndex) {
      case 0:
        return _buildTransactionsView();
      case 1:
        return const HistoryScreen();
      case 2:
        return const StatisticsScreen() as Widget;
      default:
        return _buildTransactionsView();
    }
  }

  Future<bool?> _showConfirmDialog(
      BuildContext context, String title, String content) {
    return showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(title),
        content: Text(content),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(AppLocalizations.of(context)!.cancel),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text(AppLocalizations.of(context)!.delete,
                style: const TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  void _showUndoSnackbar(BuildContext context, TransactionProvider provider) {
    final l10n = AppLocalizations.of(context)!;
    ScaffoldMessenger.of(context).clearSnackBars();
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Text(l10n.translate('transactions_cleared')),
      action: SnackBarAction(
        label: l10n.undo,
        onPressed: () => provider.restoreTransactions(),
      ),
      duration: const Duration(seconds: 2),
    ));
  }

  Widget _buildTransactionsView() {
    return Consumer<TransactionProvider>(
      builder: (context, provider, child) {
        final l10n = AppLocalizations.of(context)!;
        return RefreshIndicator(
          onRefresh: () async {
            await provider.loadTransactions();
          },
          child: CustomScrollView(
            slivers: [
              // Summary Cards
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.all(8),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: SummaryCard(
                              title: l10n.income,
                              amount: provider.totalIncome,
                              icon: Icons.arrow_downward,
                              color: Colors.green.shade600,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: SummaryCard(
                              title: l10n.expenses,
                              amount: provider.totalExpenses,
                              icon: Icons.arrow_upward,
                              color: Colors.red.shade600,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      SummaryCard(
                        title: l10n.balance,
                        amount: provider.balance,
                        icon: Icons.account_balance_wallet,
                        color: Colors.blue.shade700,
                      ),
                    ],
                  ),
                ),
              ),
              // Filter Chips
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.all(8),
                  child: FilterChips(
                    selectedFilter: provider.currentFilter,
                    selectedDate: provider.selectedDate,
                    onFilterChanged: provider.setFilter,
                    onDateSelected: () async {
                      final pickedDate = await showDatePicker(
                        context: context,
                        initialDate: provider.selectedDate ?? DateTime.now(),
                        firstDate: DateTime(2000),
                        lastDate: DateTime(2100),
                        builder: (context, child) {
                          return Theme(
                            data: Theme.of(context).copyWith(
                              colorScheme: Theme.of(context)
                                  .colorScheme
                                  .copyWith(
                                    primary:
                                        Theme.of(context).colorScheme.primary,
                                  ),
                            ),
                            child: child!,
                          );
                        },
                      );
                      if (pickedDate != null) {
                        provider.setDateFilter(pickedDate);
                      }
                    },
                  ),
                ),
              ),
              // Transactions Header
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
                  child: Text(
                    l10n.transactions,
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                ),
              ),
              // Transaction List
              provider.transactions.isEmpty
                  ? SliverFillRemaining(
                      child: Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.inbox_outlined,
                              size: 80,
                              color: Colors.grey.shade400,
                            ),
                            const SizedBox(height: 16),
                            Text(
                              l10n.noTransactions,
                              style: TextStyle(
                                fontSize: 18,
                                color: Colors.grey.shade600,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              l10n.translate('add_first_hint'),
                              style: TextStyle(
                                fontSize: 14,
                                color: Colors.grey.shade500,
                              ),
                            ),
                          ],
                        ),
                      ),
                    )
                  : SliverList(
                      delegate: SliverChildBuilderDelegate(
                        (context, index) {
                          final transaction = provider.transactions[index];
                          return TransactionCard(
                            transaction: transaction,
                            onDelete: () {
                              provider.deleteTransaction(transaction.id);
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text('Transaction deleted'),
                                  duration: Duration(seconds: 2),
                                ),
                              );
                            },
                          );
                        },
                        childCount: provider.transactions.length,
                      ),
                    ),
            ],
          ),
        );
      },
    );
  }
}
