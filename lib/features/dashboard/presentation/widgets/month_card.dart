import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:milk_tracker_pro/core/themes/app_theme.dart';
import 'package:milk_tracker_pro/features/milk_tracker/data/models/month_model.dart';

class MonthCard extends StatelessWidget {
  final MonthModel month;
  final VoidCallback onTap;
  
  const MonthCard({
    super.key,
    required this.month,
    required this.onTap,
  });
  
  @override
  Widget build(BuildContext context) {
    final theme = AppTheme.of(context);
    final isCurrentMonth = DateTime.now().month == month.month &&
        DateTime.now().year == month.year;
    
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(
          color: isCurrentMonth 
              ? theme.primaryColor 
              : theme.outlineColor.withOpacity(0.2),
          width: isCurrentMonth ? 2 : 1,
        ),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    month.shortMonthName,
                    style: theme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  if (isCurrentMonth)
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
                        'Current',
                        style: theme.bodySmall?.copyWith(
                          color: theme.primaryColor,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 12),
              Text(
                '${month.totalLitres.toStringAsFixed(1)} L',
                style: theme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  Icon(
                    Icons.payments_rounded,
                    size: 16,
                    color: month.totalAmount != null 
                        ? theme.primaryColor 
                        : theme.hintColor,
                  ),
                  const SizedBox(width: 4),
                  Expanded(
                    child: Text(
                      month.totalAmount != null
                          ? '₹${month.totalAmount!.toStringAsFixed(0)}'
                          : 'Pending',
                      style: theme.bodySmall?.copyWith(
                        color: month.totalAmount != null 
                            ? theme.primaryColor 
                            : theme.hintColor,
                        fontWeight: month.totalAmount != null 
                            ? FontWeight.bold 
                            : FontWeight.normal,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
              const Spacer(),
              LinearProgressIndicator(
                value: (month.totalLitres / 100).clamp(0.0, 1.0),
                backgroundColor: theme.backgroundColor,
                color: month.isCalculated 
                    ? theme.primaryColor 
                    : Colors.orange,
              ),
            ],
          ),
        ),
      ),
    );
  }
}