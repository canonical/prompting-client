import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:prompting_client_ui/l10n.dart';

void main() {
  for (final (locale, sunday, january) in [
    (const Locale('en'), 'S', 'January'),
    (const Locale('en', 'US'), 'S', 'January'),
    (const Locale('eo'), 'D', 'januaro'),
    (const Locale('eo', 'US'), 'D', 'januaro'),
    (const Locale('bo'), 'ཉི', 'ཟླ་བ་དང་པོ'),
    (const Locale('dz'), 'ཟླ', 'ཟླ་དངཔ་'),
    (const Locale('oc'), 'dg.', 'de gener'),
  ]) {
    testWidgets('loads all localizations for $locale', (tester) async {
      expect(supportedLocales, contains(Locale(locale.languageCode)));
      await tester.pumpWidget(
        MaterialApp(
          locale: locale,
          supportedLocales: {...supportedLocales, locale}.toList(),
          localizationsDelegates: localizationsDelegates,
          home: Builder(
            builder: (context) {
              expect(Localizations.localeOf(context), locale);
              expect(
                MaterialLocalizations.of(context).narrowWeekdays.first,
                sunday,
              );
              expect(
                CupertinoLocalizations.of(context).datePickerMonth(1),
                january,
              );
              if (locale.languageCode == 'bo') {
                expect(
                  MaterialLocalizations.of(context).cancelButtonLabel,
                  'ཕྱིར་འཐེན།',
                );
                expect(
                  CupertinoLocalizations.of(context).backButtonLabel,
                  'ཕྱིར་ལོག',
                );
              }
              expect(AppLocalizations.of(context), isNotNull);
              expect(UbuntuLocalizations.of(context), isNotNull);
              return const SizedBox.shrink();
            },
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(tester.takeException(), isNull);
    });
  }
}
