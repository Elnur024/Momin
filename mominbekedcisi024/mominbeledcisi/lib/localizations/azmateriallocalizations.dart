/*
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

class AzMaterialLocalizations extends GlobalMaterialLocalizations {
  AzMaterialLocalizations(Locale locale) : super(locale);

  static const List<String> _shortWeekdays = <String>[
    'B.e', // Monday (Bazar ertəsi)
    'Ç.a', // Tuesday (Çərşənbə axşamı)
    'Ç.',  // Wednesday (Çərşənbə)
    'C.a', // Thursday (Cümə axşamı)
    'C',   // Friday (Cümə)
    'Ş',   // Saturday (Şənbə)
    'B',   // Sunday (Bazar)
  ];

  @override
  List<String> get narrowWeekdays => _shortWeekdays;

  @override
  List<String> get veryShortWeekdays => _shortWeekdays;

  @override
  List<String> get shortWeekdays => _shortWeekdays;

  // Override to set Monday as the first day of the week
  @override
  int get firstDayOfWeekIndex => 1; // Monday is the first day of the week

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class AzMaterialLocalizationsDelegate
    extends LocalizationsDelegate<MaterialLocalizations> {
  const AzMaterialLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) => locale.languageCode == 'az';

  @override
  Future<MaterialLocalizations> load(Locale locale) async {
    return AzMaterialLocalizations(locale);
  }

  @override
  bool shouldReload(LocalizationsDelegate<MaterialLocalizations> old) => false;
}*/
