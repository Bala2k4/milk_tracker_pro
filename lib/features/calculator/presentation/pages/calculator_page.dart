import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:milk_tracker_pro/core/themes/app_theme.dart';

class CalculatorPage extends ConsumerStatefulWidget {
  const CalculatorPage({super.key});
  
  @override
  ConsumerState<CalculatorPage> createState() => _CalculatorPageState();
}

class _CalculatorPageState extends ConsumerState<CalculatorPage> {
  final TextEditingController _litresController = TextEditingController();
  final TextEditingController _rateController = TextEditingController();
  double _totalAmount = 0.0;
  
  @override
  void initState() {
    super.initState();
    _litresController.addListener(_calculateTotal);
    _rateController.addListener(_calculateTotal);
  }
  
  @override
  void dispose() {
    _litresController.dispose();
    _rateController.dispose();
    super.dispose();
  }
  
  void _calculateTotal() {
    final litres = double.tryParse(_litresController.text) ?? 0.0;
    final rate = double.tryParse(_rateController.text) ?? 0.0;
    
    setState(() {
      _totalAmount = litres * rate;
    });
  }
  
  void _clearAll() {
    _litresController.clear();
    _rateController.clear();
    setState(() {
      _totalAmount = 0.0;
    });
  }
  
  @override
  Widget build(BuildContext context) {
    final theme = AppTheme.of(context);
    
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mini Calculator'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Header
            Column(
              children: [
                Icon(
                  Icons.calculate_rounded,
                  size: 64,
                  color: theme.primaryColor,
                ),
                const SizedBox(height: 16),
                Text(
                  'Quick Milk Calculator',
                  style: theme.headlineMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Calculate milk costs instantly',
                  style: theme.bodyMedium?.copyWith(
                    color: theme.hintColor,
                  ),
                ),
              ],
            ),
            
            const SizedBox(height: 40),
            
            // Litres Input
            _buildInputCard(
              theme,
              'Milk Quantity',
              'Enter litres',
              _litresController,
              Icons.local_drink_rounded,
              'L',
            ),
            
            const SizedBox(height: 24),
            
            // Rate Input
            _buildInputCard(
              theme,
              'Rate per Litre',
              'Enter rate',
              _rateController,
              Icons.currency_rupee_rounded,
              '₹/L',
            ),
            
            const SizedBox(height: 32),
            
            // Total Amount Display
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: theme.primaryColor.withOpacity(0.1),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: theme.primaryColor.withOpacity(0.2),
                ),
              ),
              child: Column(
                children: [
                  Text(
                    'Total Amount',
                    style: theme.bodyLarge?.copyWith(
                      color: theme.hintColor,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '₹${_totalAmount.toStringAsFixed(2)}',
                    style: theme.headlineLarge?.copyWith(
                      color: theme.primaryColor,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'For ${_litresController.text.isNotEmpty ? _litresController.text : "0.0"} litres '
                    '@ ₹${_rateController.text.isNotEmpty ? _rateController.text : "0.0"}/L',
                    style: theme.bodySmall?.copyWith(
                      color: theme.hintColor,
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
                    onPressed: _clearAll,
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      side: BorderSide(color: theme.outlineColor),
                    ),
                    child: const Text('Clear All'),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                    ),
                    child: const Text('Done'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
  
  Widget _buildInputCard(
    AppThemeData theme,
    String title,
    String hint,
    TextEditingController controller,
    IconData icon,
    String suffix,
  ) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, size: 20, color: theme.hintColor),
                const SizedBox(width: 8),
                Text(
                  title,
                  style: theme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            TextField(
              controller: controller,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                hintText: hint,
                suffixText: suffix,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}