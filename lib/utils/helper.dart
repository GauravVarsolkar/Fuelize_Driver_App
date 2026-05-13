import 'package:atd/utils/palette.dart';
import 'package:flutter/material.dart';
import '../i18n/translated_widgets.dart';

const imagesPath = "lib/utils/images";

void showSnackBar({required BuildContext context, required String message}) {
  ScaffoldMessenger.of(context).hideCurrentSnackBar();
  ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Container(
          decoration: BoxDecoration(borderRadius: BorderRadius.circular(10)),
          height: 50,
          child: Center(
              child: TranslatedText(
            message,
            style: const TextStyle(
                color: Colors.black, fontSize: 15, fontWeight: FontWeight.bold),
          ))),
      backgroundColor: primary500));
}
