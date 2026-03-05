import 'package:flutter/foundation.dart';

class AppState extends ChangeNotifier {
  bool _hasCompletedOnboarding = false;
  int _currentOnboardingPage = 0;
  UserProfile _userProfile = UserProfile();
  HealthData _healthData = HealthData();

  bool get hasCompletedOnboarding => _hasCompletedOnboarding;
  int get currentOnboardingPage => _currentOnboardingPage;
  UserProfile get userProfile => _userProfile;
  HealthData get healthData => _healthData;

  void completeOnboarding() {
    _hasCompletedOnboarding = true;
    notifyListeners();
  }

  void setOnboardingPage(int page) {
    _currentOnboardingPage = page;
    notifyListeners();
  }

  void updateUserProfile(UserProfile profile) {
    _userProfile = profile;
    notifyListeners();
  }

  void updateHealthData(HealthData data) {
    _healthData = data;
    notifyListeners();
  }
}

class UserProfile {
  int age;
  double weight;
  double height;
  String gender;
  double targetWeight;
  String activityLevel;

  UserProfile({
    this.age = 0,
    this.weight = 0,
    this.height = 0,
    this.gender = '',
    this.targetWeight = 0,
    this.activityLevel = 'moderate',
  });
}

class HealthData {
  double dailyCalories;
  double targetCalories;
  double sleepHours;
  double waterIntake;
  int steps;
  double weight;
  List<ChartData> weightHistory;
  List<ChartData> calorieHistory;
  List<ChartData> sleepHistory;

  HealthData({
    this.dailyCalories = 0,
    this.targetCalories = 2100,
    this.sleepHours = 0,
    this.waterIntake = 0,
    this.steps = 0,
    this.weight = 0,
    this.weightHistory = const [],
    this.calorieHistory = const [],
    this.sleepHistory = const [],
  });
}

class ChartData {
  final DateTime date;
  final double value;

  ChartData(this.date, this.value);
}
