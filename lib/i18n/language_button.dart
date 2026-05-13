// lib/i18n/language_button.dart
import 'package:flutter/material.dart';
import 'language_dialog.dart';
import 'package:provider/provider.dart';
import 'language_provider.dart';

class LanguageButton extends StatelessWidget {
  const LanguageButton({super.key});

  @override
  Widget build(BuildContext context) {
    final code = context.watch<LanguageProvider>().current.toUpperCase();
    return OutlinedButton.icon(
      style: OutlinedButton.styleFrom(shape: const StadiumBorder()),
      onPressed: () => showLanguageDialog(context),
      icon: const Icon(Icons.language),
      label: Text(code == 'FR' ? 'French' : 'English'),
    );
  }
}
