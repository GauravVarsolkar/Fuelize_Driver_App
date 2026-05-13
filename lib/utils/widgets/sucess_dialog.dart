import 'package:atd/utils/utils_export.dart';
import 'package:flutter/material.dart';
import '../../i18n/translated_widgets.dart';

class SucessDialog extends StatelessWidget {
  final String content;
  final VoidCallback? onTap;
  const SucessDialog({Key? key, required this.content, this.onTap}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      actions: [
        Padding(
          padding: const EdgeInsets.all(10),
          child: CustomButton(
            onTap: onTap ?? () => Navigator.of(context).pop(),
            title: "ok",
          ),
        ),
      ],
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
      content: SizedBox(
        width: double.maxFinite,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: const [
                TranslatedText(
                  'Success',
                  style: TextStyle(
                      fontSize: 20, fontWeight: FontWeight.w900, color: red500),
                ),
              ],
            ),
            const SizedBox(height: 10),
            TranslatedText(content),
            const SizedBox(height: 10),
          ],
        ),
      ),
    );
  }
}
