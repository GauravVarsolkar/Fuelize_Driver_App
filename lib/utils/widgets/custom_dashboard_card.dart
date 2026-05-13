import 'package:flutter/material.dart';
import '../../i18n/translated_widgets.dart';

class CustomDashboardCard extends StatelessWidget {
  final String title;
  final String content;
  const CustomDashboardCard(
      {Key? key, required this.title, required this.content})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 90,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: Colors.white,
      ),
      child: Padding(
        padding: const EdgeInsets.all(8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TranslatedText(
              title,
              style: const TextStyle(fontSize: 12),
            ),
            const Spacer(),
            TranslatedText(
              content,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}
