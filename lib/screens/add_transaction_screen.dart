import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import '../models/transaction.dart' as model;
import '../providers/transaction_provider.dart';
import '../l10n/app_localizations.dart';
import 'package:intl/intl.dart';

/// Add/Edit Transaction Screen
/// 
/// Form to add new or edit existing income or expense transactions
/// with validation and category selection
class AddTransactionScreen extends StatefulWidget {
  final model.Transaction? transaction;

  const AddTransactionScreen({super.key, this.transaction});

  @override
  State<AddTransactionScreen> createState() => _AddTransactionScreenState();
}

class _AddTransactionScreenState extends State<AddTransactionScreen> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _titleController;
  late TextEditingController _amountController;
  late TextEditingController _customCategoryController;
  
  String _selectedCategory = model.TransactionCategory.food;
  DateTime _selectedDate = DateTime.now();
  bool _isIncome = false;
  bool _isLoading = false;
  bool _isCustomCategory = false;

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController(text: widget.transaction?.title ?? '');
    _amountController = TextEditingController(text: widget.transaction?.amount.toString() ?? '');
    
    if (widget.transaction != null) {
      _selectedCategory = widget.transaction!.category;
      _selectedDate = widget.transaction!.date;
      _isIncome = widget.transaction!.isIncome;
      
      // Check if current category is one of the defaults
      if (!model.TransactionCategory.all.contains(_selectedCategory)) {
        _isCustomCategory = true;
        _customCategoryController = TextEditingController(text: _selectedCategory);
        _selectedCategory = model.TransactionCategory.other;
      } else {
        _customCategoryController = TextEditingController();
        
        // Safety check: ensure selected category matches transaction type
        final validCategories = _isIncome 
            ? model.TransactionCategory.incomeCategories 
            : model.TransactionCategory.expenseCategories;
            
        if (!validCategories.contains(_selectedCategory)) {
          // Reset to default if mismatched
          _selectedCategory = _isIncome 
              ? model.TransactionCategory.salary 
              : model.TransactionCategory.food;
        }
      }
    } else {
      _customCategoryController = TextEditingController();
    }
  }

  @override
  void dispose() {
    _titleController.dispose();
    _amountController.dispose();
    _customCategoryController.dispose();
    super.dispose();
  }

  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: Theme.of(context).colorScheme,
          ),
          child: child!,
        );
      },
    );
    if (picked != null && picked != _selectedDate) {
      setState(() {
        _selectedDate = picked;
      });
    }
  }

  Future<void> _saveTransaction() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    setState(() {
      _isLoading = true;
    });

    String finalCategory = _selectedCategory;
    if (_isCustomCategory) {
      finalCategory = _customCategoryController.text.trim();
    }

    String finalTitle = _titleController.text.trim();
    if (finalTitle.isEmpty) {
      // Use localized category name as title if empty
      finalTitle = AppLocalizations.of(context)!.getCategoryName(finalCategory);
    }

    final transaction = model.Transaction(
      id: widget.transaction?.id ?? DateTime.now().millisecondsSinceEpoch.toString(),
      title: finalTitle,
      amount: double.parse(_amountController.text.trim()),
      category: finalCategory,
      date: _selectedDate,
      isIncome: _isIncome,
    );

    final provider = Provider.of<TransactionProvider>(context, listen: false);
    
    if (widget.transaction != null) {
      await provider.updateTransaction(transaction);
    } else {
      await provider.addTransaction(transaction);
    }

    if (mounted) {
      Navigator.pop(context);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(AppLocalizations.of(context)!.transactionSavedMessage(
            _isIncome ? AppLocalizations.of(context)!.income : AppLocalizations.of(context)!.expense,
            widget.transaction != null ? AppLocalizations.of(context)!.updated : AppLocalizations.of(context)!.added,
          )),
          backgroundColor: Colors.green,
          duration: const Duration(seconds: 2),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.transaction != null ? l10n.editTransaction : l10n.addTransaction),
        elevation: 0,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Income/Expense Toggle
                Card(
                  elevation: 2,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Row(
                      children: [
                        Expanded(
                          child: _buildTypeButton(
                            l10n.expense,
                            Icons.arrow_upward,
                            Colors.red.shade600,
                            !_isIncome,
                            () => setState(() {
                              _isIncome = false;
                              // Reset category if not in expense list
                              if (!model.TransactionCategory.expenseCategories.contains(_selectedCategory)) {
                                _selectedCategory = model.TransactionCategory.food;
                                _isCustomCategory = false;
                              }
                            }),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: _buildTypeButton(
                            l10n.income,
                            Icons.arrow_downward,
                            Colors.green.shade600,
                            _isIncome,
                            () => setState(() {
                              _isIncome = true;
                              // Reset category if not in income list
                              if (!model.TransactionCategory.incomeCategories.contains(_selectedCategory)) {
                                _selectedCategory = model.TransactionCategory.salary;
                                _isCustomCategory = false;
                              }
                            }),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                
                // Title Field
                TextFormField(
                  controller: _titleController,
                  decoration: InputDecoration(
                    labelText: l10n.titleHint,
                    hintText: l10n.enterTransactionTitle,
                    prefixIcon: const Icon(Icons.title),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                
                // Amount Field
                TextFormField(
                  controller: _amountController,
                  decoration: InputDecoration(
                    labelText: l10n.amountHint,
                    hintText: l10n.enterAmount,
                    prefixIcon: const Icon(Icons.attach_money),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  keyboardType: const TextInputType.numberWithOptions(decimal: true),
                  inputFormatters: [
                    FilteringTextInputFormatter.allow(RegExp(r'^\d+\.?\d{0,2}')),
                  ],
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return l10n.pleaseEnterAmount;
                    }
                    final amount = double.tryParse(value.trim());
                    if (amount == null || amount <= 0) {
                      return l10n.pleaseEnterValidAmount;
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 16),
                
                // Category Dropdown
                DropdownButtonFormField<String>(
                  value: _selectedCategory,
                  decoration: InputDecoration(
                    labelText: l10n.categoryHint,
                    prefixIcon: const Icon(Icons.category),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  items: (_isIncome
                          ? model.TransactionCategory.incomeCategories
                          : model.TransactionCategory.expenseCategories)
                      .map((category) {
                    return DropdownMenuItem(
                      value: category,
                      child: Text(l10n.getCategoryName(category)),
                    );
                  }).toList(),
                  onChanged: (value) {
                    if (value != null) {
                      setState(() {
                        _selectedCategory = value;
                        _isCustomCategory = value == model.TransactionCategory.other;
                      });
                    }
                  },
                ),
                
                // Custom Category Field (Conditional)
                if (_isCustomCategory) ...[
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: _customCategoryController,
                    decoration: InputDecoration(
                      labelText: l10n.customCategory,
                      hintText: l10n.enterCustomCategory,
                      prefixIcon: const Icon(Icons.edit_note),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    validator: (value) {
                      if (_isCustomCategory && (value == null || value.trim().isEmpty)) {
                        return l10n.pleaseEnterCustomCategory;
                      }
                      return null;
                    },
                  ),
                ],
                const SizedBox(height: 16),
                
                // Date Picker
                InkWell(
                  onTap: () => _selectDate(context),
                  child: InputDecorator(
                    decoration: InputDecoration(
                      labelText: l10n.dateHint,
                      prefixIcon: const Icon(Icons.calendar_today),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: Text(
                      DateFormat('MMM dd, yyyy').format(_selectedDate),
                      style: const TextStyle(fontSize: 16),
                    ),
                  ),
                ),
                const SizedBox(height: 32),
                
                // Save Button
                ElevatedButton(
                  onPressed: _isLoading ? null : _saveTransaction,
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: _isLoading
                      ? const SizedBox(
                          height: 20,
                          width: 20,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : Text(
                          widget.transaction != null ? l10n.update : l10n.save,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTypeButton(
    String label,
    IconData icon,
    Color color,
    bool isSelected,
    VoidCallback onTap,
  ) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          color: isSelected ? color.withOpacity(0.1) : Colors.transparent,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: isSelected ? color : Colors.grey.shade300,
            width: 2,
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              color: isSelected ? color : Colors.grey.shade600,
            ),
            const SizedBox(width: 8),
            Text(
              label,
              style: TextStyle(
                color: isSelected ? color : Colors.grey.shade600,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                fontSize: 16,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
