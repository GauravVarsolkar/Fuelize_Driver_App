// lib/i18n/t_msg.dart
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';

import 'package:atd/main.dart' show navigatorKey; // <- use your existing global
import 'package:provider/provider.dart';
import 'language_memory.dart';
import 'language_provider.dart';
import 'remote_translation_service.dart';

/// Common translated message utilities.
class TMsg {
  TMsg._();

  /// Resolve current language:
  /// 1) Try provider via navigatorKey.currentContext
  /// 2) Fallback to LanguageMemory.current
  static String _currentLang() {
    try {
      final ctx = navigatorKey.currentContext;
      if (ctx != null) {
        // `read` is from provider package; no rebuild here.
        final lp = ctx.read<LanguageProvider>();
        if (lp.current.isNotEmpty) return lp.current;
      }
    } catch (_) {}
    return LanguageMemory.current;
  }

  /// Translate plain text (no context required).
  static Future<String> _translate(String en) async {
    final lang = _currentLang();
    final safe = en.trim();
    if (safe.isEmpty || lang == 'en') return en;
    try {
      return await RemoteTranslator.instance.translateOne(safe, lang, source: 'en');
    } catch (_) {
      return en; // safe fallback
    }
  }

  /// Translate + show a toast.  (Same signature as before.)
  static Future<void> toast(
      String en, {
        Toast? length,
        ToastGravity? gravity,
        Color? backgroundColor,
        Color? textColor,
        double? fontSize,
      }) async {
    final msg = await _translate(en);
    Fluttertoast.showToast(
      msg: msg,
      toastLength: length ?? Toast.LENGTH_LONG,
      gravity: gravity ?? ToastGravity.CENTER,
      timeInSecForIosWeb: 1,
      backgroundColor: backgroundColor ?? Colors.yellow,
      textColor: textColor ?? Colors.black,
      fontSize: fontSize ?? 16.0,
    );
  }

  /// Translate + show a snackbar (reads latest language via navigatorKey).
  static Future<void> snack(
      BuildContext context,
      String en, {
        Duration? duration,
      }) async {
    final msg = await _translate(en);
    if (!context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(msg), duration: duration ?? const Duration(seconds: 3)),
    );
  }

  /// Translate + show a simple OK dialog (reads latest language via navigatorKey).
  static Future<void> alert(
      BuildContext context, {
        required String titleEn,
        required String messageEn,
        String okEn = 'OK',
      }) async {
    final title = await _translate(titleEn);
    final body  = await _translate(messageEn);
    final ok    = await _translate(okEn);

    if (!context.mounted) return;
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(title),
        content: Text(body),
        actions: [
          TextButton(onPressed: () => Navigator.of(context).pop(), child: Text(ok)),
        ],
      ),
    );
  }

  /// Translate any API payload/shape into a localized string (kept for compatibility).
  static Future<String> apiMessage(dynamic data) async {
    // If you already have Tr.serverMessage, you can call it here.
    // Left as-is to avoid changing your logic elsewhere.
    final raw = data?.toString() ?? 'Server error';
    return _translate(raw);
  }

  /// Translate plain text and return it (kept for compatibility).
  static Future<String> text(String en) => _translate(en);
}
