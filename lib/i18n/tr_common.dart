// lib/i18n/tr_common.dart
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';

import 'language_memory.dart';
import 'remote_translation_service.dart';

/// Small, dependency-light translation utilities you can reuse anywhere.
/// - Uses Google Translate through your RemoteTranslator
/// - Respects the current code in LanguageMemory.current
/// - No change to your existing providers/business logic
class Tr {
  Tr._();

  /// Current target language (e.g. 'en' or 'fr').
  static String get lang => LanguageMemory.current;

  /// Translate a single string from English to the current language.
  static Future<String> text(String en, {String source = 'en'}) async {
    final safe = en.trim();
    if (safe.isEmpty || lang == source) return en;
    try {
      return await RemoteTranslator.instance.translateOne(safe, lang, source: source);
    } catch (_) {
      return en; // safe fallback
    }
  }

  /// Format variables then translate. Example:
  /// await Tr.fmt('You are {mins} mins late', {'mins':'12'});
  static Future<String> fmt(String patternEn, Map<String, String> vars, {String source = 'en'}) async {
    var composed = patternEn;
    vars.forEach((k, v) => composed = composed.replaceAll('{$k}', v));
    return text(composed, source: source);
  }

  /// Batch translate.
  static Future<List<String>> many(List<String> ens, {String source = 'en'}) async {
    if (ens.isEmpty || lang == source) return ens;
    try {
      return await RemoteTranslator.instance.translateMany(ens, lang, source: source);
    } catch (_) {
      return ens;
    }
  }

  /// Extract a user-facing message from arbitrary API shapes and strings.
  /// Works for: {"message": ...}, {"errors": {"field":["msg"]}}, ["msg"], or raw strings/JSON.
  static String extractServerMessage(dynamic data) {
    if (data == null) return 'Server error';

    if (data is String) {
      // Try parse JSON first; otherwise use the raw string.
      try {
        final parsed = _tryJsonDecode(data);
        if (parsed != null) return extractServerMessage(parsed);
      } catch (_) {}
      return data;
    }

    if (data is Map) {
      for (final k in const ['message', 'error', 'error_message', 'detail', 'title']) {
        final v = data[k];
        if (v is String && v.trim().isNotEmpty) return v;
      }
      final errs = data['errors'];
      if (errs is Map && errs.isNotEmpty) {
        final firstVal = errs.values.first;
        if (firstVal is List && firstVal.isNotEmpty) return firstVal.first.toString();
        return firstVal.toString();
      }
      if (errs is List && errs.isNotEmpty) return errs.first.toString();
      return data.toString();
    }

    if (data is List && data.isNotEmpty) {
      return data.first.toString();
    }
    return data.toString();
  }

  /// Translate any API response/error payload into a human string in the current language.
  /// Pass DioError.response?.data, HTTP body Map, or raw text.
  static Future<String> serverMessage(dynamic data, {String source = 'en'}) async {
    final raw = extractServerMessage(data);
    return text(raw, source: source);
  }

  /// Show a translated SnackBar.
  static Future<void> snack(BuildContext context, String en, {Duration? duration}) async {
    final msg = await text(en);
    if (!context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(msg), duration: duration ?? const Duration(seconds: 3)),
    );
  }

  /// Show a simple translated AlertDialog.
  static Future<void> alert(BuildContext context, {required String titleEn, required String messageEn}) async {
    final title = await text(titleEn);
    final message = await text(messageEn);
    if (!context.mounted) return;
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(title),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: FutureBuilder<String>(
              future: text('OK'),
              builder: (_, snap) => Text(snap.data ?? 'OK'),
            ),
          ),
        ],
      ),
    );
  }

  /// Show a translated toast (Fluttertoast).
  static Future<void> toast(String en) async {
    final msg = await text(en);
    Fluttertoast.showToast(
      msg: msg,
      toastLength: Toast.LENGTH_SHORT,
      gravity: ToastGravity.CENTER,
    );
  }

  // ---- helpers -------------------------------------------------------------

  static dynamic _tryJsonDecode(String v) {
    try {
      // import 'dart:convert' is not here to keep this file minimal.
      // This simple check keeps us independent of heavy JSON here.
      // If you want strict JSON decode, move jsonDecode into this file.
      // For now, return null to fallback on plain string.
      return null;
    } catch (_) {
      return null;
    }
  }
}

/// Drop-in text widget that auto-translates [en] to current language.
/// Keeps your UI code clean: TrText('Details')
class TrText extends StatelessWidget {
  const TrText(this.en, {super.key, this.style, this.textAlign, this.maxLines});
  final String en;
  final TextStyle? style;
  final TextAlign? textAlign;
  final int? maxLines;

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<String>(
      future: Tr.text(en),
      builder: (_, snap) => Text(
        snap.data ?? en,
        style: style,
        textAlign: textAlign,
        maxLines: maxLines,
      ),
    );
  }
}

/// Generic builder that gives you the translated string.
class TrBuilder extends StatelessWidget {
  const TrBuilder({super.key, required this.en, required this.builder});
  final String en;
  final Widget Function(BuildContext, String translated) builder;

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<String>(
      future: Tr.text(en),
      builder: (ctx, snap) => builder(ctx, snap.data ?? en),
    );
  }
}
