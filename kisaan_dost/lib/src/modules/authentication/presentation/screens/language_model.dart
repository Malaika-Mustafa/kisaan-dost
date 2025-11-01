import 'dart:ui';

class LanguageOption {
  final String name;
  final String subtitle;
  final Locale locale;
  final String nativeName;

  LanguageOption({
    required this.name,
    required this.subtitle,
    required this.locale,
    required this.nativeName,
  });
}
