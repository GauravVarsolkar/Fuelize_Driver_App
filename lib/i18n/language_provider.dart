import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LanguageProvider extends ChangeNotifier {
  static const _prefKey = 'app_language_code';

  LanguageProvider({String initialLang = 'en'}) : _current = initialLang {
    _loadSaved();
  }

  String _current;
  String get current => _current;

  Future<void> setLanguage(String code) async {
    if (code == _current) return;
    _current = code;
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_prefKey, code);
    } catch (_) { /* ignore on hot-restart */ }
    notifyListeners();
  }

  Future<void> _loadSaved() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final saved = prefs.getString(_prefKey);
      if (saved != null && saved != _current) {
        _current = saved;
        notifyListeners();
      }
    } catch (_) {
      // If SharedPreferences channel isn't ready (hot restart), stay on default.
    }
  }
}
