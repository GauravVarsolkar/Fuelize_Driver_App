import 'package:flutter/material.dart';
import 'package:provider/provider.dart';import 'language_memory.dart';

import 'language_provider.dart';
import 'translated_widgets.dart';
import 'remote_translation_service.dart';

Future<void> showLanguageDialog(BuildContext context) async {
  final current = context.read<LanguageProvider>().current;

  await showDialog<void>(
    context: context,
    builder: (dialogCtx) => AlertDialog(
      title: const TranslatedText('Select language'),
      contentPadding: EdgeInsets.zero,
      content:
      ConstrainedBox(
        constraints: const BoxConstraints(maxHeight: 300),
        child: ListView(
          shrinkWrap: true,
          children: [
            _LangTile(code: 'en', label: 'English', selected: current == 'en', rootContext: context),
            const Divider(height: 0),
            _LangTile(code: 'fr', label: 'French',  selected: current == 'fr', rootContext: context),

          ],
        ),
      ),
    ),
  );
}

class _LangTile extends StatelessWidget {
  const _LangTile({
    required this.code,
    required this.label,
    required this.selected,
    required this.rootContext,
  });

  final String code;
  final String label;
  final bool selected;
  final BuildContext rootContext; // safe context from the page (not the dialog)

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(label),
      trailing: selected ? const Icon(Icons.check, color: Colors.green) : null,

        onTap: () async {
          final lp = rootContext.read<LanguageProvider>();
          if (lp.current == code) {
            if (context.mounted) Navigator.of(context).pop();
            return;
          }

          await lp.setLanguage(code);
          await LanguageMemory.instance.set(code);

          final lang = lp.current; // already updated
          final changed = await RemoteTranslator.instance.translateOne('Language changed to', lang);
          final lbl     = await RemoteTranslator.instance.translateOne(label, lang);

          if (context.mounted) Navigator.of(context).pop();
          ScaffoldMessenger.of(rootContext).showSnackBar(
            SnackBar(content: Text('$changed $lbl')),
          );
        },

    );
  }
}
