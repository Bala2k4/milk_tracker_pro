import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:milk_tracker_pro/features/milk_tracker/data/models/month_model.dart';

final milkTrackerProvider = StateNotifierProvider<MilkTrackerNotifier, MilkTrackerState>((ref) {
  throw UnimplementedError('MilkTrackerNotifier should be overridden');
});

class MilkTrackerState {
  final MonthModel? month;
  final bool isLoading;
  final String? errorMessage;
  
  const MilkTrackerState({
    this.month,
    this.isLoading = false,
    this.errorMessage,
  });
  
  MilkTrackerState copyWith({
    MonthModel? month,
    bool? isLoading,
    String? errorMessage,
  }) {
    return MilkTrackerState(
      month: month ?? this.month,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }
}

class MilkTrackerNotifier extends StateNotifier<MilkTrackerState> {
  MilkTrackerNotifier() : super(const MilkTrackerState());
  
  Future<void> loadMonth(String userId, String monthId) async {
    state = state.copyWith(isLoading: true, errorMessage: null);
    
    try {
      // TODO: Use repository to load month
      state = state.copyWith(isLoading: false);
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        errorMessage: 'Failed to load month: ${e.toString()}',
      );
    }
  }
}