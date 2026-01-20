import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:milk_tracker_pro/core/themes/app_theme.dart';

class DailyEntryCard extends StatefulWidget {
  final DateTime date;
  final String dayName;
  final TextEditingController morningController;
  final TextEditingController eveningController;
  final Function(double, double) onChanged;
  
  const DailyEntryCard({
    super.key,
    required this.date,
    required this.dayName,
    required this.morningController,
    required this.eveningController,
    required this.onChanged,
  });
  
  @override
  State<DailyEntryCard> createState() => _DailyEntryCardState();
}

class _DailyEntryCardState extends State<DailyEntryCard> {
  double _morningValue = 0.0;
  double _eveningValue = 0.0;
  double _dailyTotal = 0.0;
  
  @override
  void initState() {
    super.initState();
    widget.morningController.addListener(_updateValues);
    widget.eveningController.addListener(_updateValues);
  }
  
  @override
  void dispose() {
    widget.morningController.removeListener(_updateValues);
    widget.eveningController.removeListener(_updateValues);
    super.dispose();
  }
  
  void _updateValues() {
    setState(() {
      _morningValue = double.tryParse(widget.morningController.text) ?? 0.0;
      _eveningValue = double.tryParse(widget.eveningController.text) ?? 0.0;
      _dailyTotal = _morningValue + _eveningValue;
    });
    widget.onChanged(_morningValue, _eveningValue);
  }
  
  @override
  Widget build(BuildContext context) {
    final theme = AppTheme.of(context);
    final isToday = DateTime.now().day == widget.date.day &&
        DateTime.now().month == widget.date.month &&
        DateTime.now().year == widget.date.year;
    
    return Card(
      elevation: 1,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(
          color: isToday 
              ? theme.primaryColor.withOpacity(0.5) 
              : theme.outlineColor.withOpacity(0.1),
          width: isToday ? 2 : 1,
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${widget.date.day}',
                      style: theme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      widget.dayName,
                      style: theme.bodySmall?.copyWith(
                        color: theme.hintColor,
                      ),
                    ),
                  ],
                ),
                if (isToday)
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 2,
                    ),
                    decoration: BoxDecoration(
                      color: theme.primaryColor.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      'Today',
                      style: theme.bodySmall?.copyWith(
                        color: theme.primaryColor,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
              ],
            ),
            
            const SizedBox(height: 16),
            
            // Input Fields
            Row(
              children: [
                Expanded(
                  child: _buildInputField(
                    'Morning',
                    widget.morningController,
                    Icons.wb_twilight_rounded,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _buildInputField(
                    'Evening',
                    widget.eveningController,
                    Icons.nights_stay_rounded,
                  ),
                ),
              ],
            ),
            
            const SizedBox(height: 12),
            
            // Daily Total
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: BoxDecoration(
                color: theme.primaryColor.withOpacity(0.05),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(
                  color: theme.primaryColor.withOpacity(0.1),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Daily Total',
                    style: theme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    '${_dailyTotal.toStringAsFixed(2)} L',
                    style: theme.titleMedium?.copyWith(
                      color: theme.primaryColor,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
  
  Widget _buildInputField(
    String label,
    TextEditingController controller,
    IconData icon,
  ) {
    final theme = AppTheme.of(context);
    
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(icon, size: 16, color: theme.hintColor),
            const SizedBox(width: 4),
            Text(
              label,
              style: theme.bodySmall?.copyWith(
                color: theme.hintColor,
              ),
            ),
          ],
        ),
        const SizedBox(height: 4),
        TextField(
          controller: controller,
          keyboardType: TextInputType.number,
          decoration: InputDecoration(
            hintText: '0.0',
            suffixText: 'L',
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
            ),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 12,
              vertical: 10,
            ),
          ),
        ),
      ],
    );
  }
}