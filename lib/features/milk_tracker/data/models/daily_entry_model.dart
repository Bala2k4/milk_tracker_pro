import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:equatable/equatable.dart';

class DailyEntryModel extends Equatable {
  final String date; // Format: yyyy-MM-dd
  final double morningLitres;
  final double eveningLitres;
  final double totalLitres;
  
  const DailyEntryModel({
    required this.date,
    this.morningLitres = 0.0,
    this.eveningLitres = 0.0,
    this.totalLitres = 0.0,
  });
  
  factory DailyEntryModel.fromMap(Map<String, dynamic> map) {
    return DailyEntryModel(
      date: map['date'] ?? '',
      morningLitres: (map['morningLitres'] as num?)?.toDouble() ?? 0.0,
      eveningLitres: (map['eveningLitres'] as num?)?.toDouble() ?? 0.0,
      totalLitres: (map['totalLitres'] as num?)?.toDouble() ?? 0.0,
    );
  }
  
  Map<String, dynamic> toMap() {
    return {
      'date': date,
      'morningLitres': morningLitres,
      'eveningLitres': eveningLitres,
      'totalLitres': totalLitres,
      'updatedAt': Timestamp.now(),
    };
  }
  
  DailyEntryModel copyWith({
    String? date,
    double? morningLitres,
    double? eveningLitres,
    double? totalLitres,
  }) {
    return DailyEntryModel(
      date: date ?? this.date,
      morningLitres: morningLitres ?? this.morningLitres,
      eveningLitres: eveningLitres ?? this.eveningLitres,
      totalLitres: totalLitres ?? this.totalLitres,
    );
  }
  
  @override
  List<Object?> get props => [date, morningLitres, eveningLitres, totalLitres];
}