import 'package:atd/utils/utils_export.dart';
import 'package:flutter/material.dart';

import '../../i18n/translated_widgets.dart';

class FailureDialogWithRetry extends StatelessWidget {
  final String content;
  final Function() onRetry;
  final Function() onCancel;

  const FailureDialogWithRetry(
      {Key? key,
      required this.content,
      required this.onRetry,
      required this.onCancel})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      actions: [
        Padding(
          padding: const EdgeInsets.all(10),
          child: CustomButton(
            onTap: onCancel,
            title: "Cancel",
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(10),
          child: CustomButton(
            onTap: onRetry,
            title: "Retry",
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
                Icon(
                  Icons.error,
                  color: red500,
                ),
                SizedBox(width: 4),
                TranslatedText(
                  'ERROR',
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
