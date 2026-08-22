import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';

class LocaleProvider extends ChangeNotifier {
  Locale _locale;
  final Box _settingsBox;

  static const String _languageKey = 'language';
  static const String _defaultLanguage = 'en';
  static const List<String> supportedLanguageCodes = ['en', 'ur'];

  LocaleProvider(this._settingsBox)
      : _locale = Locale(
          _settingsBox.get(_languageKey, defaultValue: _defaultLanguage),
        );

  Locale get locale => _locale;

  String get languageCode => _locale.languageCode;

  bool get isUrdu => _locale.languageCode == 'ur';

  bool get isEnglish => _locale.languageCode == 'en';

  Future<void> setLocale(String langCode) async {
    if (!supportedLanguageCodes.contains(langCode)) {
      return;
    }
    if (_locale.languageCode == langCode) {
      return;
    }
    _locale = Locale(langCode);
    await _settingsBox.put(_languageKey, langCode);
    notifyListeners();
  }

  Future<void> toggleLocale() async {
    final newCode = isEnglish ? 'ur' : 'en';
    await setLocale(newCode);
  }

  Locale? get fallbackLocale => const Locale('en');

  List<Locale> get supportedLocales =>
      supportedLanguageCodes.map((code) => Locale(code)).toList();
}
