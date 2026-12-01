import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ThemeCubit extends Cubit<ThemeMode> {
  final SharedPreferences prefs;
  static const String _themeKey = 'app_theme_mode';

  // نبدأ بالوضع الافتراضي للموبايل
  ThemeCubit(this.prefs) : super(ThemeMode.system) {
    _loadSavedTheme();
  }

  // 1. قراءة الثيم المحفوظ عند فتح التطبيق
  void _loadSavedTheme() {
    final savedTheme = prefs.getString(_themeKey);
    if (savedTheme == 'light') {
      emit(ThemeMode.light);
    } else if (savedTheme == 'dark') {
      emit(ThemeMode.dark);
    } else {
      emit(ThemeMode.system);
    }
  }

  // 2. تغيير الثيم وحفظه في ذاكرة الهاتف (Local Storage)
  Future<void> changeTheme(ThemeMode mode) async {
    emit(mode);
    if (mode == ThemeMode.light) {
      await prefs.setString(_themeKey, 'light');
    } else if (mode == ThemeMode.dark) {
      await prefs.setString(_themeKey, 'dark');
    } else {
      await prefs.setString(_themeKey, 'system');
    }
  }
}
