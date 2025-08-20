import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pdfstand/core/storage/storage_manager.dart';

/// Created by Balaji Malathi on 8/8/2025 at 16:59.
final appThemeProvider = StateNotifierProvider<AppThemeModeNotifier, ThemeMode>(
  (ref) {
    return AppThemeModeNotifier();
  },
);

class AppThemeModeNotifier extends StateNotifier<ThemeMode> {
  ThemeMode currentTheme = ThemeMode.light;

  AppThemeModeNotifier() : super(ThemeMode.light) {
    getCurrentTheme();
  }

  void toggleTheme() {
    state = state == ThemeMode.dark ? ThemeMode.light : ThemeMode.dark;
    StorageManager.instance.set("APP_THEME_STORAGE_KEY", state.name);
  }

  Future<void> getCurrentTheme() async {
    final theme = await StorageManager.instance.get<String>("APP_THEME_STORAGE_KEY") ?? '';

    var brightness = SchedulerBinding.instance.platformDispatcher.platformBrightness;
    bool isDarkMode = brightness == Brightness.dark;

    final value = ThemeMode.values.byName(
      theme.isEmpty
          ? isDarkMode
                ? 'dark'
                : 'light'
          : theme,
    );
    state = value;
  }
}
