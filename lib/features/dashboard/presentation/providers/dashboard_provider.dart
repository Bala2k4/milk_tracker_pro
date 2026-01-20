import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:milk_tracker_pro/features/milk_tracker/data/models/month_model.dart';

final dashboardProvider = StateNotifierProvider<DashboardNotifier, DashboardState>((ref) {
  return DashboardNotifier();
});

class DashboardState {
  final List<MonthModel> months;
  final int pendingMonthsCount;
  final bool isLoading;
  final String? errorMessage;
  
  const DashboardState({
    this.months = const [],
    this.pendingMonthsCount = 0,
    this.isLoading = false,
    this.errorMessage,
  });
  
  DashboardState copyWith({
    List<MonthModel>? months,
    int? pendingMonthsCount,
    bool? isLoading,
    String? errorMessage,
  }) {
    return DashboardState(
      months: months ?? this.months,
      pendingMonthsCount: pendingMonthsCount ?? this.pendingMonthsCount,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }
}

class DashboardNotifier extends StateNotifier<DashboardState> {
  DashboardNotifier() : super(const DashboardState());
  
  Future<void> loadMonths(String userId) async {
    state = state.copyWith(isLoading: true, errorMessage: null);
    
    try {
      // TODO: Load months from repository
      await Future.delayed(const Duration(milliseconds: 500));
      
      final pendingCount = _calculatePendingMonths([]); // Pass actual months when implemented
      
      state = state.copyWith(
        months: [],
        pendingMonthsCount: pendingCount,
        isLoading: false,
      );
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        errorMessage: 'Failed to load months: ${e.toString()}',
      );
    }
  }
  
  int _calculatePendingMonths(List<MonthModel> months) {
    int consecutivePending = 0;
    int maxConsecutive = 0;
    
    for (final month in months) {
      if (!month.isCalculated) {
        consecutivePending++;
        if (consecutivePending > maxConsecutive) {
          maxConsecutive = consecutivePending;
        }
      } else {
        consecutivePending = 0;
      }
    }
    
    return maxConsecutive;
  }
}