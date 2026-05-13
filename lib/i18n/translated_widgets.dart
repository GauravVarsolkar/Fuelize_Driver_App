import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'language_provider.dart';
import 'remote_translation_service.dart';

/// For labels/titles — rebuilds automatically on language change.
class TranslatedText extends StatelessWidget {
  const TranslatedText(
      this.text, {
        super.key,
        this.style,
        this.textAlign,
        this.maxLines,
        this.overflow,
      });

  final String text;
  final TextStyle? style;
  final TextAlign? textAlign;
  final int? maxLines;
  final TextOverflow? overflow;

  @override
  Widget build(BuildContext context) {
    final lang = context.watch<LanguageProvider>().current;
    if (lang == 'en') {
      return Text(text, style: style, textAlign: textAlign, maxLines: maxLines, overflow: overflow);
    }
    return FutureBuilder<String>(
      future: RemoteTranslator.instance.translateOne(text, lang, source: 'en'),
      builder: (context, snap) {
        final t = snap.data ?? text;
        return Text(t, style: style, textAlign: textAlign, maxLines: maxLines, overflow: overflow);
      },
    );
  }
}

/// For places where you need a *String* (e.g., hintText, button title).
/// Rebuilds on language change and refetches translation as needed.
class TranslatedStringBuilder extends StatelessWidget {
  const TranslatedStringBuilder({
    super.key,
    required this.source,
    required this.builder,
  });

  final String source;
  final Widget Function(String translated) builder;

  @override
  Widget build(BuildContext context) {
    final lang = context.watch<LanguageProvider>().current;
    if (lang == 'en') return builder(source);
    return FutureBuilder<String>(
      future: RemoteTranslator.instance.translateOne(source, lang, source: 'en'),
      builder: (_, snap) => builder(snap.data ?? source),
    );
  }
}
