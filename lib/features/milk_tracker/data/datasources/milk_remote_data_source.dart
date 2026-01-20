import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:milk_tracker_pro/core/constants/app_constants.dart';
import 'package:milk_tracker_pro/features/milk_tracker/data/models/daily_entry_model.dart';
import 'package:milk_tracker_pro/features/milk_tracker/data/models/month_model.dart';

abstract class MilkRemoteDataSource {
  Future<MonthModel?> getMonth(String userId, String monthId);
  Future<List<MonthModel>> getUserMonths(String userId);
  Future<void> saveMonth(MonthModel month);
  Future<void> updateDailyEntry(
    String userId,
    String monthId,
    DailyEntryModel entry,
  );
  Future<void> updateMonthCalculation(
    String userId,
    String monthId,
    double perLitreAmount,
  );
}

class MilkRemoteDataSourceImpl implements MilkRemoteDataSource {
  final FirebaseFirestore _firestore;
  
  MilkRemoteDataSourceImpl({required FirebaseFirestore firestore})
      : _firestore = firestore;
  
  @override
  Future<MonthModel?> getMonth(String userId, String monthId) async {
    try {
      final doc = await _firestore
          .collection(AppConstants.usersCollection)
          .doc(userId)
          .collection(AppConstants.monthsCollection)
          .doc(monthId)
          .get();
      
      if (doc.exists) {
        return MonthModel.fromFirestore(doc);
      }
      return null;
    } catch (e) {
      throw Exception('Failed to get month: ${e.toString()}');
    }
  }
  
  @override
  Future<List<MonthModel>> getUserMonths(String userId) async {
    try {
      final querySnapshot = await _firestore
          .collection(AppConstants.usersCollection)
          .doc(userId)
          .collection(AppConstants.monthsCollection)
          .orderBy('year', descending: true)
          .orderBy('month', descending: true)
          .get();
      
      return querySnapshot.docs
          .map((doc) => MonthModel.fromFirestore(doc))
          .toList();
    } catch (e) {
      throw Exception('Failed to get user months: ${e.toString()}');
    }
  }
  
  @override
  Future<void> saveMonth(MonthModel month) async {
    try {
      await _firestore
          .collection(AppConstants.usersCollection)
          .doc(month.userId)
          .collection(AppConstants.monthsCollection)
          .doc(month.id)
          .set(month.toFirestore());
    } catch (e) {
      throw Exception('Failed to save month: ${e.toString()}');
    }
  }
  
  @override
  Future<void> updateDailyEntry(
    String userId,
    String monthId,
    DailyEntryModel entry,
  ) async {
    try {
      final monthRef = _firestore
          .collection(AppConstants.usersCollection)
          .doc(userId)
          .collection(AppConstants.monthsCollection)
          .doc(monthId);
      
      final monthDoc = await monthRef.get();
      if (!monthDoc.exists) return;
      
      final month = MonthModel.fromFirestore(monthDoc);
      final updatedEntries = List<DailyEntryModel>.from(month.dailyEntries);
      
      final index = updatedEntries.indexWhere((e) => e.date == entry.date);
      if (index >= 0) {
        updatedEntries[index] = entry;
      } else {
        updatedEntries.add(entry);
      }
      
      // Recalculate total litres
      final totalLitres = updatedEntries
          .fold(0.0, (sum, entry) => sum + entry.totalLitres);
      
      // Update total amount if per litre amount exists
      double? totalAmount;
      if (month.perLitreAmount != null) {
        totalAmount = totalLitres * month.perLitreAmount!;
      }
      
      final updatedMonth = month.copyWith(
        dailyEntries: updatedEntries,
        totalLitres: totalLitres,
        totalAmount: totalAmount,
        updatedAt: DateTime.now(),
      );
      
      await monthRef.update(updatedMonth.toFirestore());
    } catch (e) {
      throw Exception('Failed to update daily entry: ${e.toString()}');
    }
  }
  
  @override
  Future<void> updateMonthCalculation(
    String userId,
    String monthId,
    double perLitreAmount,
  ) async {
    try {
      final monthRef = _firestore
          .collection(AppConstants.usersCollection)
          .doc(userId)
          .collection(AppConstants.monthsCollection)
          .doc(monthId);
      
      final monthDoc = await monthRef.get();
      if (!monthDoc.exists) return;
      
      final month = MonthModel.fromFirestore(monthDoc);
      final totalAmount = month.totalLitres * perLitreAmount;
      
      final updatedMonth = month.copyWith(
        perLitreAmount: perLitreAmount,
        totalAmount: totalAmount,
        isCalculated: true,
        updatedAt: DateTime.now(),
      );
      
      await monthRef.update(updatedMonth.toFirestore());
    } catch (e) {
      throw Exception('Failed to update calculation: ${e.toString()}');
    }
  }
}