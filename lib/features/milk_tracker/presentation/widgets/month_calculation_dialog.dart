import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:milk_tracker_pro/core/themes/app_theme.dart';
import 'package:milk_tracker_pro/features/auth/presentation/providers/auth_provider.dart';

class MonthCalculationDialog extends ConsumerStatefulWidget {
  final String monthId;
  final double totalLitres;
  
  const MonthCalculationDialog({
    super.key,
    required this.monthId,
    required this.totalLitres,
  });
  
  @override
  ConsumerState<MonthCalculationDialog> createState() => _MonthCalculationDialogState();
}

class _MonthCalculationDialogState extends ConsumerState<MonthCalculationDialog> {
  final TextEditingController _rateController = TextEditingController();
  double _totalAmount = 0.0;
  
  @override
  void initState() {
    super.initState();
    _rateController.addListener(_calculateTotal);
  }
  
  @override
  void dispose() {
    _rateController.dispose();
    super.dispose();
  }
  
  void _calculateTotal() {
    final rate = double.tryParse(_rateController.text) ?? 0.0;
    setState(() {
      _totalAmount = widget.totalLitres * rate;
    });
  }
  
  Future<void> _saveCalculation() async {
    final rate = double.tryParse(_rateController.text);
    if (rate == null || rate <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please enter a valid rate'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }
    
    final userId = ref.read(authProvider).user?.id;
    if (userId == null) return;
    
    try {
      // TODO: Save calculation to Firestore
      Navigator.pop(context);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Calculation saved successfully'),
          backgroundColor: Colors.green,
        ),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Failed to save: ${e.toString()}'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }
  
  @override
  Widget build(BuildContext context) {
    final theme = AppTheme.of(context);
    
    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Header
            Row(
              children: [
                Icon(
                  Icons.calculate_rounded,
                  size: 32,
                  color: theme.primaryColor,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    'Calculate Monthly Bill',
                    style: theme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
            
            const SizedBox(height: 24),
            
            // Total Litres Display
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: theme.primaryColor.withOpacity(0.05),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                children: [
                  Text(
                    'Total Milk Consumption',
                    style: theme.bodyMedium?.copyWith(
                      color: theme.hintColor,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '${widget.totalLitres.toStringAsFixed(2)} Litres',
                    style: theme.headlineMedium?.copyWith(
                      color: theme.primaryColor,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
            
            const SizedBox(height: 24),
            
            // Rate Input
            Text(
              'Rate per Litre (₹)',
              style: theme.bodyMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: _rateController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                hintText: 'Enter rate per litre',
                prefixText: '₹ ',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
              ),
            ),
            
            const SizedBox(height: 24),
            
            // Total Amount Preview
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.green.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: Colors.green.withOpacity(0.2),
                ),
              ),
              child: Column(
                children: [
                  Text(
                    'Total Bill Amount',
                    style: theme.bodyMedium?.copyWith(
                      color: Colors.green.shade700,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '₹${_totalAmount.toStringAsFixed(2)}',
                    style: theme.headlineMedium?.copyWith(
                      color: Colors.green.shade800,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '${widget.totalLitres.toStringAsFixed(2)} L × '
                    '₹${_rateController.text.isNotEmpty ? _rateController.text : "0.0"}/L',
                    style: theme.bodySmall?.copyWith(
                      color: Colors.green.shade600,
                    ),
                  ),
                ],
              ),
            ),
            
            const SizedBox(height: 32),
            
            // Action Buttons
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => Navigator.pop(context),
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                    ),
                    child: const Text('Cancel'),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: ElevatedButton(
                    onPressed: _saveCalculation,
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                    ),
                    child: const Text('Save Calculation'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}