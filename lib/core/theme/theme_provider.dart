import 'package:flutter/material.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:riverpod_test/core/storage/shared_prefs_provider.dart';

part 'theme_provider.g.dart';

@riverpod
class AppThemeMode extends _$AppThemeMode {
  static const _themeKey = 'APP_THEME_MODE';

  @override
  ThemeMode build() {
    final prefs = ref.watch(sharePreferencesProvider);
    final savedTheme = prefs.getString(_themeKey);

    if (savedTheme == null) return ThemeMode.system;

    return ThemeMode.values.firstWhere(
      (e) => e.toString() == savedTheme,
      orElse: () => ThemeMode.system,
    );
  }

  Future<void> toggleTheme(ThemeMode mode) async {
    final prefs = ref.read(sharePreferencesProvider);
    await prefs.setString(_themeKey, mode.toString());
    state = mode;
  }
}
