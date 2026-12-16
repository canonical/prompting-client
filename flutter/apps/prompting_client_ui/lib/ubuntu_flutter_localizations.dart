import 'package:collection/collection.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart';
// ubuntu_localizations >=0.6.0 only provides its extra Material/Cupertino
// languages for the standalone material_ui/cupertino_ui types, which Flutter
// SDK widgets (and yaru) don't look up. Reuse its locale data to build the SDK
// types until the app migrates to material_ui/cupertino_ui.
// ignore: implementation_imports
import 'package:ubuntu_localizations/src/flutter/flutter_localizations.dart'
    as ubuntu;

/// Material and Cupertino localizations for the languages supported by
/// ubuntu_localizations but not by the Flutter SDK.
const ubuntuFlutterLocalizationsDelegates = <LocalizationsDelegate<dynamic>>[
  _SupplementalLocalizationsDelegate<MaterialLocalizations>(
    GlobalMaterialLocalizations.delegate,
    ubuntu.FlutterMaterialLocalizations.delegates,
    _materialLocalizations,
  ),
  _SupplementalLocalizationsDelegate<CupertinoLocalizations>(
    GlobalCupertinoLocalizations.delegate,
    ubuntu.FlutterCupertinoLocalizations.delegates,
    _cupertinoLocalizations,
  ),
];

class _SupplementalLocalizationsDelegate<T> extends LocalizationsDelegate<T> {
  const _SupplementalLocalizationsDelegate(
    this._sdkDelegate,
    this._ubuntuDelegates,
    this._create,
  );

  final LocalizationsDelegate<T> _sdkDelegate;
  final List<LocalizationsDelegate<dynamic>> _ubuntuDelegates;
  final T Function(String localeName, String numberLocaleName) _create;

  ubuntu.FlutterLocalizationsDelegate<dynamic>? _ubuntuDelegateFor(
    Locale locale,
  ) =>
      _ubuntuDelegates
          .whereType<ubuntu.FlutterLocalizationsDelegate<dynamic>>()
          .firstWhereOrNull((delegate) => delegate.isSupported(locale));

  @override
  bool isSupported(Locale locale) =>
      !_sdkDelegate.isSupported(locale) && _ubuntuDelegateFor(locale) != null;

  @override
  Future<T> load(Locale locale) async {
    final ubuntuDelegate = _ubuntuDelegateFor(locale)!;
    // Registers Ubuntu's date symbols and patterns for the locale with intl.
    await ubuntuDelegate.load(locale);
    return _create(
      Intl.canonicalizedLocale(locale.toString()),
      ubuntuDelegate.baseLocaleName ?? 'en_US',
    );
  }

  @override
  bool shouldReload(_SupplementalLocalizationsDelegate<T> old) => false;
}

// Same fallback as ubuntu_localizations: Norwegian Bokmål labels with
// locale-specific date formats.
MaterialLocalizations _materialLocalizations(
  String localeName,
  String numberLocaleName,
) =>
    MaterialLocalizationNb(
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

CupertinoLocalizations _cupertinoLocalizations(
  String localeName,
  String numberLocaleName,
) =>
    CupertinoLocalizationNb(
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
