class AppConstants {
  static const String appName = 'Milk Tracker Pro';
  static const String appVersion = '1.0.0';
  
  // Firestore Collections
  static const String usersCollection = 'users';
  static const String monthsCollection = 'months';
  static const String dailyEntriesCollection = 'dailyEntries';
  
  // Storage Keys
  static const String currentUserIdKey = 'current_user_id';
  static const String pendingMonthsKey = 'pending_months_warning';
  
  // Validation
  static const double minMilkAmount = 0.0;
  static const double maxMilkAmount = 100.0;
  static const double minRateAmount = 0.0;
  static const double maxRateAmount = 1000.0;
}