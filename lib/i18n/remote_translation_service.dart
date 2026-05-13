// remote_translation_service.dart
import 'dart:convert';
import 'package:html_unescape/html_unescape.dart';
import 'package:http/http.dart' as http;
import 'google_api.dart';

class RemoteTranslator {
  RemoteTranslator._();
  static final RemoteTranslator instance = RemoteTranslator._();

  final _client = http.Client();
  final _unescape = HtmlUnescape();
  final Map<String, String> _cache = {}; // "src|tgt|text" -> translation

  // 🔹 Minimal offline dictionary for must-work messages
  static const Map<String, Map<String, String>> _offlineLexicon = {
    'fr': {
      'No internet connection': 'Pas de connexion Internet',
      'No internet connection !': 'Pas de connexion Internet !',
      'Server error': 'Erreur du serveur',
      // Add more critical one-liners if you want:
      'The mobile field is required.': 'Le champ mobile est obligatoire.',
      'The otp field is required.': 'Le champ OTP est obligatoire.',
    },
    // You can add other target languages here if needed.
  };

  Future<String> translateOne(String text, String target, {String source = 'en'}) async {
    final safe = text.trim();
    if (safe.isEmpty || target == source) return text;

    // 1) offline dictionary hit (works without internet)
    final lex = _offlineLexicon[target];
    final localHit = (source == 'en' && lex != null) ? lex[safe] : null;
    if (localHit != null) return localHit;

    // 2) memory cache
    final key = '$source|$target|$safe';
    final cached = _cache[key];
    if (cached != null) return cached;

    // 3) remote request
    final uri = Uri.parse(
      'https://translation.googleapis.com/language/translate/v2?key=${GoogleApiConfig.translateApiKey}',
    );

    final res = await _client.post(
      uri,
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'q': safe, 'target': target, 'source': source, 'format': 'text'}),
    );

    if (res.statusCode == 200) {
      final data = jsonDecode(res.body);
      final raw = (data['data']['translations'][0]['translatedText'] ?? '') as String;
      final translated = raw.isEmpty ? text : _unescape.convert(raw);
      _cache[key] = translated;
      return translated;
    }

    // fallback
    return text;
  }

  Future<List<String>> translateMany(List<String> texts, String target, {String source = 'en'}) async {
    if (texts.isEmpty) return const [];
    final out = List<String>.filled(texts.length, '');
    final needIdx = <int>[];
    final needTexts = <String>[];

    for (int i = 0; i < texts.length; i++) {
      final t = texts[i].trim();
      if (t.isEmpty || target == source) {
        out[i] = texts[i];
        continue;
      }

      // offline dictionary first
      final lex = _offlineLexicon[target];
      if (source == 'en' && lex != null) {
        final hit = lex[t];
        if (hit != null) {
          out[i] = hit;
          continue;
        }
      }

      final key = '$source|$target|$t';
      final cached = _cache[key];
      if (cached != null) {
        out[i] = cached;
      } else {
        needIdx.add(i);
        needTexts.add(t);
      }
    }

    if (needTexts.isEmpty) return out;

    final uri = Uri.parse(
      'https://translation.googleapis.com/language/translate/v2?key=${GoogleApiConfig.translateApiKey}',
    );

    final res = await _client.post(
      uri,
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'q': needTexts, 'target': target, 'source': source, 'format': 'text'}),
    );

    if (res.statusCode == 200) {
      final data = jsonDecode(res.body);
      final list = (data['data']['translations'] as List);
      for (int j = 0; j < list.length; j++) {
        final raw = (list[j]['translatedText'] ?? '') as String;
        final translated = raw.isEmpty ? needTexts[j] : _unescape.convert(raw);
        final original = needTexts[j];
        final key = '$source|$target|$original';
        _cache[key] = translated;
        out[needIdx[j]] = translated;
      }
      return out;
    }

    for (final i in needIdx) {
      out[i] = texts[i];
    }
    return out;
  }
}
