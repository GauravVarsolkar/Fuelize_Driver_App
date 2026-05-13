import 'package:atd/i18n/translated_widgets.dart';
import 'package:flutter/material.dart';

class TitleContentTr extends StatelessWidget {
  final String title;
  final String content;
  final bool isBold;
  const TitleContentTr({super.key, required this.title, required this.content, this.isBold = false});

  @override
  Widget build(BuildContext context) {
    final titleStyle = isBold
        ? const TextStyle(fontWeight: FontWeight.w700)
        : const TextStyle(fontWeight: FontWeight.w500);

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(child: TranslatedText(title, style: titleStyle)),
        const SizedBox(width: 12),
        Expanded(
          child: Align(
            alignment: Alignment.centerRight,
            child: Text(content, textAlign: TextAlign.right), // value is usually server/user data
          ),
        ),
      ],
    );
  }
}
