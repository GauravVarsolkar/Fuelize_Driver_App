import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Minimal language store with persistence and notifications.
/// - Default: 'en'
/// - Supported: 'en', 'fr'
class LanguageMemory extends ChangeNotifier {
  LanguageMemory._();
  static final LanguageMemory instance = LanguageMemory._();

  static const _prefsKey = 'app_lang';

  /// Keep a static field to remain compatible with places that read
  /// LanguageMemory.current directly (e.g. repository translation).
  static String current = 'en';

  /// Call this once before runApp (see main.dart snippet below).
  Future<void> init() async {
    final prefs = await SharedPreferences.getInstance();
    final saved = prefs.getString(_prefsKey);
    if (saved == 'fr' || saved == 'en') {
     current = saved!;
    } else {
      current = 'en';
    }
    // No notify here; this is bootstrap.
  }

  /// Update language and persist.
  Future<void> set(String code) async {
    final normalized = (code == 'fr') ? 'fr' : 'en';
    if (normalized == current) return;
    current = normalized;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_prefsKey, current);
    notifyListeners();
  }

  /// Helper flags if you prefer.
  bool get isFrench => current == 'fr';
  bool get isEnglish => current == 'en';
}

