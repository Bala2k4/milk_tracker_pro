import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:milk_tracker_pro/core/constants/app_constants.dart';
import 'package:milk_tracker_pro/core/routers/app_router.dart';
import 'package:milk_tracker_pro/core/themes/app_theme.dart';
import 'package:milk_tracker_pro/features/auth/presentation/providers/auth_provider.dart';
import 'package:milk_tracker_pro/features/dashboard/presentation/providers/dashboard_provider.dart';
import 'package:milk_tracker_pro/features/dashboard/presentation/widgets/month_card.dart';
import 'package:milk_tracker_pro/features/dashboard/presentation/widgets/pending_warning.dart';
import 'package:milk_tracker_pro/features/milk_tracker/presentation/providers/milk_tracker_provider.dart';

class DashboardPage extends ConsumerStatefulWidget {
  const DashboardPage({super.key});
  
  @override
  ConsumerState<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends ConsumerState<DashboardPage> {
  DateTime _currentMonth = DateTime.now();
  
  @override
  void initState() {
    super.initState();
    _loadCurrentMonth();
  }
  
  void _loadCurrentMonth() {
    final userId = ref.read(authProvider).user?.id;
    if (userId != null) {
      ref.read(dashboardProvider.notifier).loadMonths(userId);
      ref.read(milkTrackerProvider.notifier).loadMonth(
        userId,
        DateFormat('yyyy-MM').format(_currentMonth),
      );
    }
  }
  
  void _previousMonth() {
    setState(() {
      _currentMonth = DateTime(_currentMonth.year, _currentMonth.month - 1);
    });
    _loadMonth();
  }
  
  void _nextMonth() {
    setState(() {
      _currentMonth = DateTime(_currentMonth.year, _currentMonth.month + 1);
    });
    _loadMonth();
  }
  
  void _loadMonth() {
    final userId = ref.read(authProvider).user?.id;
    if (userId != null) {
      ref.read(milkTrackerProvider.notifier).loadMonth(
        userId,
        DateFormat('yyyy-MM').format(_currentMonth),
      );
    }
  }
  
  void _navigateToMonthDetail(String monthId) {
    Navigator.pushNamed(
      context,
      AppRouter.monthDetail,
      arguments: monthId,
    );
  }
  
  void _openCalculator() {
    Navigator.pushNamed(context, AppRouter.calculator);
  }
  
  void _signOut() async {
    await ref.read(authProvider.notifier).signOut();
    Navigator.pushReplacementNamed(context, AppRouter.login);
  }
  
  @override
  Widget build(BuildContext context) {
    final theme = AppTheme.of(context);
    final dashboardState = ref.watch(dashboardProvider);
    final milkTrackerState = ref.watch(milkTrackerProvider);
    final authState = ref.watch(authProvider);
    
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Dashboard',
          style: theme.headlineSmall?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          IconButton(
            onPressed: _openCalculator,
            icon: const Icon(Icons.calculate_rounded),
            tooltip: 'Mini Calculator',
          ),
          IconButton(
            onPressed: _signOut,
            icon: const Icon(Icons.logout_rounded),
            tooltip: 'Sign Out',
          ),
        ],
      ),
      body: Column(
        children: [
          // Pending Warning
          if (dashboardState.pendingMonthsCount >= 3)
            PendingWarning(
              count: dashboardState.pendingMonthsCount,
            ),
          
          // Current Month Navigation
          _buildMonthNavigation(theme),
          
          Expanded(
            child: RefreshIndicator(
              onRefresh: () async {
                final userId = authState.user?.id;
                if (userId != null) {
                  await ref.read(dashboardProvider.notifier).loadMonths(userId);
                }
              },
              child: CustomScrollView(
                slivers: [
                  // Current Month Summary
                  SliverToBoxAdapter(
                    child: _buildCurrentMonthSummary(theme, milkTrackerState),
                  ),
                  
                  // Months List
                  _buildMonthsList(theme, dashboardState),
                ],
              ),
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          if (milkTrackerState.month != null) {
            _navigateToMonthDetail(milkTrackerState.month!.id);
          }
        },
        icon: const Icon(Icons.edit_calendar_rounded),
        label: const Text('Edit Month'),
      ),
    );
  }
  
  Widget _buildMonthNavigation(AppThemeData theme) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: theme.primaryColor.withOpacity(0.1),
        border: Border(
          bottom: BorderSide(color: theme.outlineColor.withOpacity(0.2)),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          IconButton(
            onPressed: _previousMonth,
            icon: const Icon(Icons.chevron_left_rounded),
            style: IconButton.styleFrom(
              backgroundColor: theme.surfaceColor,
            ),
          ),
          Column(
            children: [
              Text(
                DateFormat('MMMM yyyy').format(_currentMonth),
                style: theme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                'Current Month',
                style: theme.bodySmall?.copyWith(
                  color: theme.hintColor,
                ),
              ),
            ],
          ),
          IconButton(
            onPressed: _nextMonth,
            icon: const Icon(Icons.chevron_right_rounded),
            style: IconButton.styleFrom(
              backgroundColor: theme.surfaceColor,
            ),
          ),
        ],
      ),
    );
  }
  
  Widget _buildCurrentMonthSummary(
    AppThemeData theme,
    MilkTrackerState milkTrackerState,
  ) {
    if (milkTrackerState.isLoading) {
      return const Padding(
        padding: EdgeInsets.all(32.0),
        child: Center(child: CircularProgressIndicator()),
      );
    }
    
    final month = milkTrackerState.month;
    
    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: theme.surfaceColor,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            'Monthly Summary',
            style: theme.titleLarge?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _buildSummaryItem(
                theme,
                'Total Litres',
                '${month?.totalLitres.toStringAsFixed(2) ?? '0.00'}',
                Icons.local_drink_rounded,
              ),
              _buildSummaryItem(
                theme,
                'Per Litre',
                month?.perLitreAmount != null
                    ? '₹${month!.perLitreAmount!.toStringAsFixed(2)}'
                    : 'Not Set',
                Icons.currency_rupee_rounded,
              ),
            ],
          ),
          const SizedBox(height: 12),
          _buildSummaryItem(
            theme,
            'Total Amount',
            month?.totalAmount != null
                ? '₹${month!.totalAmount!.toStringAsFixed(2)}'
                : 'Pending',
            Icons.payments_rounded,
            isHighlighted: true,
          ),
          const SizedBox(height: 12),
          LinearProgressIndicator(
            value: month?.totalLitres != null 
                ? (month!.totalLitres / 100).clamp(0.0, 1.0)
                : 0.0,
            backgroundColor: theme.backgroundColor,
            color: theme.primaryColor,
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
        Text(
          value,
          style: (isHighlighted ? theme.headlineSmall : theme.titleMedium)
              ?.copyWith(
            fontWeight: FontWeight.bold,
            color: isHighlighted ? theme.primaryColor : null,
          ),
        ),
      ],
    );
  }
  
  Widget _buildMonthsList(
    AppThemeData theme,
    DashboardState dashboardState,
  ) {
    if (dashboardState.isLoading) {
      return const SliverFillRemaining(
        child: Center(child: CircularProgressIndicator()),
      );
    }
    
    if (dashboardState.months.isEmpty) {
      return SliverFillRemaining(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.history_edu_rounded,
              size: 64,
              color: theme.hintColor,
            ),
            const SizedBox(height: 16),
            Text(
              'No months tracked yet',
              style: theme.titleMedium,
            ),
            const SizedBox(height: 8),
            Text(
              'Start tracking your milk consumption',
              style: theme.bodyMedium?.copyWith(
                color: theme.hintColor,
              ),
            ),
          ],
        ),
      );
    }
    
    return SliverPadding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      sliver: SliverGrid(
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          childAspectRatio: 1.2,
        ),
        delegate: SliverChildBuilderDelegate(
          (context, index) {
            final month = dashboardState.months[index];
            return MonthCard(
              month: month,
              onTap: () => _navigateToMonthDetail(month.id),
            );
          },
          childCount: dashboardState.months.length,
        ),
      ),
    );
  }
}