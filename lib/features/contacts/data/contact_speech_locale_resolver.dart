import 'package:speech_to_text/speech_to_text.dart';

class ContactSpeechLocaleResolver {
  const ContactSpeechLocaleResolver();

  String? resolve({
    required LocaleName? systemLocale,
    required List<LocaleName> supportedLocales,
  }) {
    if (systemLocale == null) {
      return null;
    }

    final systemLocaleId = systemLocale.localeId;

    for (final locale in supportedLocales) {
      if (locale.localeId == systemLocaleId) {
        return systemLocaleId;
      }
    }

    final languageCode = systemLocaleId.split('_').first;
    for (final locale in supportedLocales) {
      final localeId = locale.localeId;
      if (localeId.startsWith('${languageCode}_')) {
        return localeId;
      }
    }

    return null;
  }
}
