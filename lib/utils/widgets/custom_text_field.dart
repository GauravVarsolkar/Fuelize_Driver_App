import 'package:flutter/material.dart';
import '../utils_export.dart';
import 'package:atd/i18n/language_memory.dart';
import 'package:atd/i18n/remote_translation_service.dart';
class CustomTextField extends StatefulWidget {
  final TextEditingController controller;
  final String hintText;
  final bool isCaps;
  final bool isNumber;
  final int? maxLength;
  final void Function(String)? onChanged;
  final String? Function(String?)? validator;

  const CustomTextField({
    Key? key,
    required this.controller,
    required this.hintText,
    this.isNumber = false,
    this.isCaps = true,
    this.maxLength = 20,
    this.validator,
    this.onChanged,
  }) : super(key: key);

  @override
  State<CustomTextField> createState() => _CustomTextFieldState();
}

class _CustomTextFieldState extends State<CustomTextField> {
  String _translatedHint = '';
  bool _isTranslating = false;

  @override
  void initState() {
    super.initState();
    _translatedHint = widget.hintText;
    // react to language changes
    LanguageMemory.instance.addListener(_onLangChanged);
    _translateHint();
  }

  @override
  void didUpdateWidget(covariant CustomTextField oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.hintText != widget.hintText) {
      _translatedHint = widget.hintText; // reset while we re-translate
      _translateHint();
    }
  }

  @override
  void dispose() {
    LanguageMemory.instance.removeListener(_onLangChanged);
    super.dispose();
  }

  void _onLangChanged() {
    _translateHint();
  }

  Future<void> _translateHint() async {
    final src = 'en';
    final tgt = LanguageMemory.current;

    if (!mounted) return;

    // If empty or already in source language, use the original text.
    if (widget.hintText.trim().isEmpty || tgt == src) {
      setState(() => _translatedHint = widget.hintText);
      return;
    }

    setState(() => _isTranslating = true);
    try {
      final t = await RemoteTranslator.instance
          .translateOne(widget.hintText, tgt, source: src);
      if (!mounted) return;
      setState(() {
        _translatedHint = t.isEmpty ? widget.hintText : t;
        _isTranslating = false;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _translatedHint = widget.hintText; // safe fallback
        _isTranslating = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: widget.controller,
      autovalidateMode: AutovalidateMode.onUserInteraction,
      textCapitalization:
      widget.isCaps ? TextCapitalization.characters : TextCapitalization.none,
      keyboardType: widget.isNumber ? TextInputType.number : null,
      maxLength: widget.maxLength,
      decoration: InputDecoration(
        counterText: "",
        filled: true,
        fillColor: white300,
        // show English while translating so UI never blanks
        hintText: _isTranslating ? widget.hintText : _translatedHint,
        focusedBorder: const OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(20)),
          borderSide: BorderSide(
            color: Colors.black12,
            style: BorderStyle.solid,
            width: 2,
          ),
        ),
        border: const OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(20)),
          borderSide: BorderSide(style: BorderStyle.none, width: 0),
        ),
      ),
      onChanged: widget.onChanged,
      validator: widget.validator,
    );
  }
}
/*class CustomTextField extends StatelessWidget {
  final TextEditingController controller;
  final String hintText;
  final bool isCaps;
  final bool isNumber;
  final int? maxLength;
  
  final void Function(String)? onChanged;
  final String? Function(String?)? validator;
  const CustomTextField({
    Key? key,
    required this.controller,
    required this.hintText,
    this.isNumber = false,
    this.isCaps = true,
    this.maxLength = 20,
    this.validator,
    this.onChanged
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      autovalidateMode: AutovalidateMode.onUserInteraction,
      textCapitalization:
          isCaps ? TextCapitalization.characters : TextCapitalization.none,
      keyboardType: isNumber ? TextInputType.number : null,
      maxLength: maxLength,

      decoration: InputDecoration(
        counterText: "",
        // contentPadding: const EdgeInsets.symmetric(vertical: 10.0, horizontal: 12.0),
        filled: true,
        fillColor: white300,
        hintText: hintText,
        focusedBorder: const OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(20)),
          borderSide: BorderSide(
              color: Colors.black12, style: BorderStyle.solid, width: 2),
        ),
        border: const OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(20)),
          borderSide: BorderSide(style: BorderStyle.none, width: 0),
        ),
      ),
      onChanged: onChanged,
      validator: validator,
    );
  }
}*/
