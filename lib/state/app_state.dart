import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../utils/themes.dart';
import '../utils/fonts.dart';

class AppState extends ChangeNotifier {
  static const _kThemeIndex = 'theme_index';
  static const _kFontIndex = 'font_index';
  static const _kTargetUtcMs = 'target_utc_ms';

  final SharedPreferences _prefs;

  ThemePreset _preset = presets[2];
  FontPreset _font = fontPresets[0];
  DateTime _targetUtc = DateTime.utc(2026, 7, 5, 0, 0, 0);

  AppState(this._prefs) {
    _load();
  }

  void _load() {
    final themeIndex = _prefs.getInt(_kThemeIndex);
    if (themeIndex != null && themeIndex >= 0 && themeIndex < presets.length) {
      _preset = presets[themeIndex];
    }

    final fontIndex = _prefs.getInt(_kFontIndex);
    if (fontIndex != null && fontIndex >= 0 && fontIndex < fontPresets.length) {
      _font = fontPresets[fontIndex];
    }

    final ms = _prefs.getInt(_kTargetUtcMs);
    if (ms != null) {
      _targetUtc = DateTime.fromMillisecondsSinceEpoch(ms, isUtc: true);
    }
  }

  ThemePreset get preset => _preset;
  FontPreset get font => _font;
  DateTime get targetUtc => _targetUtc;

  void setPreset(ThemePreset preset) {
    _preset = preset;
    _prefs.setInt(_kThemeIndex, presets.indexOf(preset));
    notifyListeners();
  }

  void setFont(FontPreset font) {
    _font = font;
    _prefs.setInt(_kFontIndex, fontPresets.indexOf(font));
    notifyListeners();
  }

  void setTargetUtc(DateTime valueUtc) {
    _targetUtc = valueUtc.toUtc();
    _prefs.setInt(_kTargetUtcMs, _targetUtc.millisecondsSinceEpoch);
    notifyListeners();
  }

  ThemeData get theme {
    final base = ColorScheme.fromSeed(
      seedColor: _preset.seed,
      brightness: Brightness.dark,
    );
    final scheme = base.copyWith(primary: _preset.seed);

    return ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      fontFamily: _font.family,
    );
  }
}
