import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LocaleCubit extends Cubit<Locale> {
  final SharedPreferences prefs;
  static const String _langKey = 'app_language';

  LocaleCubit(this.prefs) : super(const Locale('ar')) {
    _loadSavedLocale();
  }

  void _loadSavedLocale() {
    final savedLang = prefs.getString(_langKey);
    if (savedLang != null) {
      emit(Locale(savedLang));
    }
  }

  Future<void> toggleLanguage() async {
    final newLang = state.languageCode == 'ar' ? 'en' : 'ar';
    emit(Locale(newLang));
    await prefs.setString(_langKey, newLang);
  }
}
