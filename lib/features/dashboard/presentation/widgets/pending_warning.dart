import 'package:flutter/material.dart';
import 'package:milk_tracker_pro/core/themes/app_theme.dart';

class PendingWarning extends StatelessWidget {
  final int count;
  
  const PendingWarning({
    super.key,
    required this.count,
  });
  
  @override
  Widget build(BuildContext context) {
    final theme = AppTheme.of(context);
    
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.orange.withOpacity(0.1),
        border: Border(
          bottom: BorderSide(color: Colors.orange.withOpacity(0.3)),
        ),
      ),
      child: Row(
        children: [
          Icon(
            Icons.warning_amber_rounded,
            color: Colors.orange,
            size: 20,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Pending Calculations',
                  style: theme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: Colors.orange.shade800,
                  ),
                ),
                Text(
                  'You have pending milk bill calculations for $count ${count == 1 ? 'month' : 'months'}',
                  style: theme.bodySmall?.copyWith(
                    color: Colors.orange.shade700,
                  ),
                ),
              ],
            ),
          ),
          Icon(
            Icons.info_outline_rounded,
            color: Colors.orange,
            size: 20,
          ),
        ],
      ),
    );
  }
}