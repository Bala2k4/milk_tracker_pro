import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:equatable/equatable.dart';
import 'package:intl/intl.dart';

class MonthModel extends Equatable {
  final String id; // Format: yyyy-MM
  final String userId;
  final int year;
  final int month;
  final double totalLitres;
  final double? perLitreAmount;
  final double? totalAmount;
  final bool isCalculated;
  final DateTime createdAt;
  final DateTime updatedAt;
  final List<DailyEntryModel> dailyEntries;
  
  const MonthModel({
    required this.id,
    required this.userId,
    required this.year,
    required this.month,
    this.totalLitres = 0.0,
    this.perLitreAmount,
    this.totalAmount,
    this.isCalculated = false,
    required this.createdAt,
    required this.updatedAt,
    this.dailyEntries = const [],
  });
  
  factory MonthModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    final entries = (data['dailyEntries'] as List<dynamic>? ?? [])
        .map((e) => DailyEntryModel.fromMap(e))
        .toList();
    
    return MonthModel(
      id: doc.id,
      userId: data['userId'] ?? '',
      year: data['year'] ?? DateTime.now().year,
      month: data['month'] ?? DateTime.now().month,
      totalLitres: (data['totalLitres'] as num?)?.toDouble() ?? 0.0,
      perLitreAmount: (data['perLitreAmount'] as num?)?.toDouble(),
      totalAmount: (data['totalAmount'] as num?)?.toDouble(),
      isCalculated: data['isCalculated'] ?? false,
      createdAt: (data['createdAt'] as Timestamp).toDate(),
      updatedAt: (data['updatedAt'] as Timestamp).toDate(),
      dailyEntries: entries,
    );
  }
  
  Map<String, dynamic> toFirestore() {
    return {
      'userId': userId,
      'year': year,
      'month': month,
      'totalLitres': totalLitres,
      'perLitreAmount': perLitreAmount,
      'totalAmount': totalAmount,
      'isCalculated': isCalculated,
      'createdAt': Timestamp.fromDate(createdAt),
      'updatedAt': Timestamp.now(),
      'dailyEntries': dailyEntries.map((e) => e.toMap()).toList(),
    };
  }
  
  String get monthName => DateFormat('MMMM yyyy').format(
    DateTime(year, month),
  );
  
  String get shortMonthName => DateFormat('MMM yyyy').format(
    DateTime(year, month),
  );
  
  int get daysInMonth => DateTime(year, month + 1, 0).day;
  
  MonthModel copyWith({
    String? id,
    String? userId,
    int? year,
    int? month,
    double? totalLitres,
    double? perLitreAmount,
    double? totalAmount,
    bool? isCalculated,
    DateTime? createdAt,
    DateTime? updatedAt,
    List<DailyEntryModel>? dailyEntries,
  }) {
    return MonthModel(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      year: year ?? this.year,
      month: month ?? this.month,
      totalLitres: totalLitres ?? this.totalLitres,
      perLitreAmount: perLitreAmount ?? this.perLitreAmount,
      totalAmount: totalAmount ?? this.totalAmount,
      isCalculated: isCalculated ?? this.isCalculated,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      dailyEntries: dailyEntries ?? this.dailyEntries,
    );
  }
  
  @override
  List<Object?> get props => [
    id,
    userId,
    year,
    month,
    totalLitres,
    perLitreAmount,
    totalAmount,
    isCalculated,
    createdAt,
    updatedAt,
    dailyEntries,
  ];
}