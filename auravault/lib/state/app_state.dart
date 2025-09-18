import 'package:flutter/material.dart';

class AppState extends ChangeNotifier {
  ThemeMode _themeMode = ThemeMode.light;
  bool _outageMode = true;
  int _points = 0;
  int _level = 1;
  int _streakDays = 0;
  final Set<String> _achievements = <String>{};

  ThemeMode get themeMode => _themeMode;
  bool get outageMode => _outageMode;
  int get points => _points;
  int get level => _level;
  int get streakDays => _streakDays;
  Set<String> get achievements => _achievements;
  double get progressToNextLevel {
    final int needed = _pointsNeededForLevel(_level + 1);
    final int have = _points - _pointsNeededForLevel(_level);
    final int span = needed - _pointsNeededForLevel(_level);
    if (span <= 0) return 1.0;
    return (have / span).clamp(0.0, 1.0);
  }

  void toggleTheme() {
    _themeMode = _themeMode == ThemeMode.light ? ThemeMode.dark : ThemeMode.light;
    notifyListeners();
  }

  void setThemeMode(ThemeMode mode) {
    _themeMode = mode;
    notifyListeners();
  }

  void toggleOutageMode() {
    _outageMode = !_outageMode;
    notifyListeners();
  }

  void awardPoints(int amount, {String? reason, String? achievement}) {
    if (amount > 0) {
      _points += amount;
      _recalculateLevel();
    }
    if (achievement != null && achievement.isNotEmpty) {
      _achievements.add(achievement);
    }
    notifyListeners();
  }

  void incrementStreak() {
    _streakDays += 1;
    awardPoints(5, reason: 'Daily streak');
  }

  void completeStory() {
    awardPoints(25, reason: 'Story completed', achievement: 'Story Pro');
  }

  void _recalculateLevel() {
    while (_points >= _pointsNeededForLevel(_level + 1)) {
      _level += 1;
    }
  }

  int _pointsNeededForLevel(int targetLevel) {
    // Simple quadratic curve for progression.
    return (targetLevel - 1) * (targetLevel - 1) * 50;
  }
}

class AppStateProvider extends InheritedNotifier<AppState> {
  final AppState appState;

  const AppStateProvider({super.key, required this.appState, required super.child})
      : super(notifier: appState);

  static AppState of(BuildContext context) {
    final provider = context.dependOnInheritedWidgetOfExactType<AppStateProvider>();
    assert(provider != null, 'No AppStateProvider found in context');
    return provider!.appState;
  }
}


