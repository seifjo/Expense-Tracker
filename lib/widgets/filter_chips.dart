import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../l10n/app_localizations.dart';

/// Filter Chips Widget
/// 
/// Allows users to filter transactions by time period
/// Options: All, Today, This Month, This Year
class FilterChips extends StatelessWidget {
  final String selectedFilter;
  final DateTime? selectedDate;
  final Function(String) onFilterChanged;
  final Function() onDateSelected;

  const FilterChips({
    super.key,
    required this.selectedFilter,
    this.selectedDate,
    required this.onFilterChanged,
    required this.onDateSelected,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final filters = [
      {'key': 'All', 'label': l10n.all},
      {'key': 'Today', 'label': l10n.today},
      {'key': 'Month', 'label': l10n.month},
      {'key': 'Year', 'label': l10n.year},
      {
        'key': 'Date',
        'label': (selectedFilter == 'Date' && selectedDate != null)
            ? DateFormat('MMM dd').format(selectedDate!)
            : l10n.calendar
      },
    ];
    
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        children: filters.map((filter) {
          final isSelected = selectedFilter == filter['key'];
          return Padding(
            padding: const EdgeInsets.only(right: 8),
            child: FilterChip(
              label: Text(filter['label']!),
              selected: isSelected,
              onSelected: (_) {
                if (filter['key'] == 'Date') {
                  onDateSelected();
                } else {
                  onFilterChanged(filter['key']!);
                }
              },
              backgroundColor: Colors.grey.shade100,
              selectedColor: Theme.of(context).colorScheme.primaryContainer,
              checkmarkColor: Theme.of(context).colorScheme.primary,
              labelStyle: TextStyle(
                color: isSelected
                    ? Theme.of(context).colorScheme.primary
                    : Colors.grey.shade700,
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
              ),
              elevation: isSelected ? 2 : 0,
              pressElevation: 4,
            ),
          );
        }).toList(),
      ),
    );
  }
}
