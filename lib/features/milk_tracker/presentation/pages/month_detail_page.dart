import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:milk_tracker_pro/core/themes/app_theme.dart';
import 'package:milk_tracker_pro/features/auth/presentation/providers/auth_provider.dart';
import 'package:milk_tracker_pro/features/milk_tracker/presentation/widgets/daily_entry_card.dart';
import 'package:milk_tracker_pro/features/milk_tracker/presentation/widgets/month_calculation_dialog.dart';

class MonthDetailPage extends ConsumerStatefulWidget {
  final String monthId;
  
  const MonthDetailPage({
    super.key,
    required this.monthId,
  });
  
  @override
  ConsumerState<MonthDetailPage> createState() => _MonthDetailPageState();
}

class _MonthDetailPageState extends ConsumerState<MonthDetailPage> {
  late DateTime _currentDate;
  final Map<String, TextEditingController> _morningControllers = {};
  final Map<String, TextEditingController> _eveningControllers = {};
  
  @override
  void initState() {
    super.initState();
    final parts = widget.monthId.split('-');
    if (parts.length == 2) {
      _currentDate = DateTime(int.parse(parts[0]), int.parse(parts[1]));
    } else {
      _currentDate = DateTime.now();
    }
    _initializeControllers();
  }
  
  void _initializeControllers() {
    final daysInMonth = DateTime(
      _currentDate.year,
      _currentDate.month + 1,
      0,
    ).day;
    
    for (int day = 1; day <= daysInMonth; day++) {
      final date = DateTime(_currentDate.year, _currentDate.month, day);
      final dateKey = DateFormat('yyyy-MM-dd').format(date);
      
      _morningControllers[dateKey] = TextEditingController();
      _eveningControllers[dateKey] = TextEditingController();
    }
  }
  
  @override
  void dispose() {
    for (final controller in _morningControllers.values) {
      controller.dispose();
    }
    for (final controller in _eveningControllers.values) {
      controller.dispose();
    }
    super.dispose();
  }
  
  void _showCalculationDialog() {
    showDialog(
      context: context,
      builder: (context) => MonthCalculationDialog(
        monthId: widget.monthId,
        totalLitres: 0.0, // Get from state
      ),
    );
  }
  
  void _saveAllEntries() {
    // TODO: Save all entries to Firestore
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text('All entries saved successfully'),
        backgroundColor: Colors.green,
      ),
    );
  }
  
  List<DateTime> _getMonthDays() {
    final daysInMonth = DateTime(
      _currentDate.year,
      _currentDate.month + 1,
      0,
    ).day;
    
    return List.generate(daysInMonth, (index) {
      return DateTime(_currentDate.year, _currentDate.month, index + 1);
    });
  }
  
  @override
  Widget build(BuildContext context) {
    final theme = AppTheme.of(context);
    final monthDays = _getMonthDays();
    
    return Scaffold(
      appBar: AppBar(
        title: Text(
          DateFormat('MMMM yyyy').format(_currentDate),
          style: theme.headlineSmall?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          IconButton(
            onPressed: _showCalculationDialog,
            icon: const Icon(Icons.calculate_rounded),
            tooltip: 'Calculate Bill',
          ),
          IconButton(
            onPressed: _saveAllEntries,
            icon: const Icon(Icons.save_rounded),
            tooltip: 'Save All',
          ),
        ],
      ),
      body: Column(
        children: [
          // Month Summary Card
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: theme.surfaceColor,
              border: Border(
                bottom: BorderSide(color: theme.outlineColor.withOpacity(0.2)),
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildSummaryItem(
                  theme,
                  'Total Days',
                  monthDays.length.toString(),
                  Icons.calendar_today_rounded,
                ),
                _buildSummaryItem(
                  theme,
                  'Total Litres',
                  '0.00 L', // Get from state
                  Icons.local_drink_rounded,
                ),
                _buildSummaryItem(
                  theme,
                  'Bill Amount',
                  '₹0.00', // Get from state
                  Icons.payments_rounded,
                  isHighlighted: true,
                ),
              ],
            ),
          ),
          
          // Daily Entries List
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: monthDays.length,
              itemBuilder: (context, index) {
                final date = monthDays[index];
                final dateKey = DateFormat('yyyy-MM-dd').format(date);
                final dayName = DateFormat('EEEE').format(date);
                
                return DailyEntryCard(
                  date: date,
                  dayName: dayName,
                  morningController: _morningControllers[dateKey]!,
                  eveningController: _eveningControllers[dateKey]!,
                  onChanged: (morning, evening) {
                    // TODO: Update daily total
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
  
  Widget _buildSummaryItem(
    AppThemeData theme,
    String label,
    String value,
    IconData icon, {
    bool isHighlighted = false,
  }) {
    return Column(
      children: [
        Icon(
          icon,
          color: isHighlighted ? theme.primaryColor : theme.hintColor,
          size: 20,
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: theme.bodySmall?.copyWith(
            color: theme.hintColor,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          value,
          style: (isHighlighted ? theme.titleMedium : theme.bodyLarge)
              ?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }
}