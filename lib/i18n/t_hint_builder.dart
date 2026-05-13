import 'package:flutter/material.dart';
import 'language_memory.dart';
import 'tr_common.dart'; // where Tr.text lives (or replace with RemoteTranslator.instance.translateOne)

/// Builds a widget with a translated hint.
/// Rebuilds automatically when language changes.
class THintBuilder extends StatelessWidget {
  const THintBuilder({
    Key? key,
    required this.hintEn,
    required this.builder,
    this.fallbackToEnglishWhileLoading = true,
  }) : super(key: key);

  /// English base string for the hint.
  final String hintEn;

  /// Build your field with the translated hint string.
  final Widget Function(String translatedHint) builder;

  /// If true, shows English until translation finishes (prevents empty hint).
  final bool fallbackToEnglishWhileLoading;

  @override
  Widget build(BuildContext context) {
    // Rebuild when language changes.
    return AnimatedBuilder(
      animation: LanguageMemory.instance,
      builder: (_, __) {
        final future = Tr.text(hintEn); // async translation
        return FutureBuilder<String>(
          future: future,
          builder: (ctx, snap) {
            final hint = snap.hasData
                ? (snap.data ?? hintEn)
                : (fallbackToEnglishWhileLoading ? hintEn : '');
            return builder(hint);
          },
        );
      },
    );
  }
}
