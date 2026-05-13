import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:atd/i18n/translated_widgets.dart';
import 'package:atd/i18n/language_provider.dart';
import 'package:atd/i18n/remote_translation_service.dart';

import '../../../../i18n/language_memory.dart';

class LanguageSettingsScreen extends StatelessWidget {
  const LanguageSettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final current = context.watch<LanguageProvider>().current;

    return Scaffold(
      appBar: AppBar(
        // Translated title
        title: const TranslatedText('Select language'),
      ),
      body: ListView(
        children: [
          _LangTile(code: 'en', label: 'English', selected: current == 'en'),
          const Divider(height: 0),
          _LangTile(code: 'fr', label: 'French',  selected: current == 'fr'),
        ],
      ),
    );
  }
}

class _LangTile extends StatelessWidget {
  const _LangTile({
    required this.code,
    required this.label,
    required this.selected,
  });

  final String code;
  final String label;
  final bool selected;

  @override
  Widget build(BuildContext context) {
    final lp = context.read<LanguageProvider>();

    return ListTile(
      title: Text(label),
      trailing: selected ? const Icon(Icons.check, color: Colors.green) : null,
      onTap: () async {
        if (lp.current == code) return; // no-op if already set

        // 1) apply new language
        await lp.setLanguage(code);
        await LanguageMemory.instance.set(code);

        // 2) translated feedback
        final lang    = lp.current; // now updated
        final changed = await RemoteTranslator.instance.translateOne('Language changed to', lang);
        final lbl     = await RemoteTranslator.instance.translateOne(label, lang);

        if (!context.mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('$changed $lbl')),
        );
      },
    );
  }
}
