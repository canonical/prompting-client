import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/date_symbol_data_custom.dart' as intl_custom;
import 'package:intl/date_symbol_data_local.dart' as intl_local;
import 'package:intl/date_symbols.dart';
import 'package:intl/date_time_patterns.dart' as intl_patterns;
import 'package:intl/intl.dart';
// Ubuntu 0.6.0 exposes only standalone UI delegates. Reuse their locale data
// while constructing localizations for Flutter's framework widget types.
// ignore: implementation_imports
import 'package:ubuntu_localizations/src/flutter/flutter_localizations.dart'
    as ubuntu;
import 'package:ubuntu_localizations/ubuntu_localizations.dart';

const ubuntuFlutterLocalizationsDelegates = <LocalizationsDelegate<dynamic>>[
  _UbuntuMaterialLocalizationsDelegate(),
  _UbuntuCupertinoLocalizationsDelegate(),
];

final _supplementalDelegates = GlobalUbuntuLocalizations.delegates
    .whereType<ubuntu.FlutterLocalizationsDelegate<dynamic>>();

bool _isSupported(Locale locale) =>
    _supplementalDelegates.any((delegate) => delegate.isSupported(locale));

Future<({String localeName, String numberLocaleName})> _loadLocale(
  Locale locale,
) async {
  final delegate = _supplementalDelegates.firstWhere(
    (delegate) => delegate.isSupported(locale),
  );
  final localeName = Intl.canonicalizedLocale(locale.toString());
  final baseLocaleName = delegate.baseLocaleName ?? localeName;
  await intl_local.initializeDateFormatting();
  final symbols = delegate.dateTimeSymbols ??
      intl_local.dateTimeSymbolMap()[baseLocaleName] as DateSymbols;
  intl_custom.initializeDateFormattingCustom(
    locale: localeName,
    symbols: DateSymbols.deserializeFromMap(
      symbols.serializeToMap()..['NAME'] = localeName,
    ),
    patterns: delegate.dateTimePatterns ??
        intl_patterns.dateTimePatternMap()[baseLocaleName],
  );
  return (
    localeName: localeName,
    numberLocaleName: delegate.baseLocaleName ?? 'en_US',
  );
}

class _UbuntuMaterialLocalizationsDelegate
    extends LocalizationsDelegate<MaterialLocalizations> {
  const _UbuntuMaterialLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) => _isSupported(locale);

  @override
  Future<MaterialLocalizations> load(Locale locale) async {
    final (:localeName, :numberLocaleName) = await _loadLocale(locale);
    if (GlobalMaterialLocalizations.delegate.isSupported(locale)) {
      return getMaterialTranslation(
        locale,
        DateFormat.y(localeName),
        DateFormat.yMd(localeName),
        DateFormat.yMMMd(localeName),
        DateFormat.MMMEd(localeName),
        DateFormat.yMMMMEEEEd(localeName),
        DateFormat.yMMMM(localeName),
        DateFormat.MMMd(localeName),
        NumberFormat.decimalPattern(numberLocaleName),
        NumberFormat('00', numberLocaleName),
      )!;
    }

    // Match Ubuntu's supplemental fallback, but use Flutter's framework class.
    return MaterialLocalizationNb(
      localeName: localeName,
      fullYearFormat: DateFormat.y(localeName),
      compactDateFormat: DateFormat.yMd(localeName),
      shortDateFormat: DateFormat.yMMMd(localeName),
      mediumDateFormat: DateFormat.MMMEd(localeName),
      longDateFormat: DateFormat.yMMMMEEEEd(localeName),
      yearMonthFormat: DateFormat.yMMMM(localeName),
      shortMonthDayFormat: DateFormat.MMMd(localeName),
      decimalFormat: NumberFormat.decimalPattern(numberLocaleName),
      twoDigitZeroPaddedFormat: NumberFormat('00', numberLocaleName),
    );
  }

  @override
  bool shouldReload(_UbuntuMaterialLocalizationsDelegate old) => false;
}

class _UbuntuCupertinoLocalizationsDelegate
    extends LocalizationsDelegate<CupertinoLocalizations> {
  const _UbuntuCupertinoLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) => _isSupported(locale);

  @override
  Future<CupertinoLocalizations> load(Locale locale) async {
    final (:localeName, :numberLocaleName) = await _loadLocale(locale);
    if (GlobalCupertinoLocalizations.delegate.isSupported(locale)) {
      return getCupertinoTranslation(
        locale,
        DateFormat.y(localeName),
        DateFormat.d(localeName),
        DateFormat.EEEE(localeName),
        DateFormat.MMMEd(localeName),
        DateFormat('HH', localeName),
        DateFormat.m(localeName),
        DateFormat('mm', localeName),
        DateFormat.s(localeName),
        NumberFormat.decimalPattern(numberLocaleName),
      )!;
    }

    return CupertinoLocalizationNb(
      localeName: localeName,
      fullYearFormat: DateFormat.y(localeName),
      dayFormat: DateFormat.d(localeName),
      mediumDateFormat: DateFormat.MMMEd(localeName),
      singleDigitHourFormat: DateFormat('HH', localeName),
      singleDigitMinuteFormat: DateFormat.m(localeName),
      doubleDigitMinuteFormat: DateFormat('mm', localeName),
      singleDigitSecondFormat: DateFormat.s(localeName),
      decimalFormat: NumberFormat.decimalPattern(numberLocaleName),
      weekdayFormat: DateFormat.EEEE(localeName),
    );
  }

  @override
  bool shouldReload(_UbuntuCupertinoLocalizationsDelegate old) => false;
}
