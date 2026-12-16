import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:prompting_client_ui/l10n.dart';

void main() {
  // `bo` is translated by the Flutter SDK. `eo` and `oc` (based on `ca`) are
  // only provided by ubuntu_localizations, which falls back to Norwegian Bokmål
  // labels with locale-specific dates and numbers.
  for (final testCase in [
    (
      locale: const Locale('en'),
      cancel: 'Cancel',
      month: 'January',
      decimal: '1,234,567',
    ),
    (
      locale: const Locale('bo'),
      cancel: 'ཕྱིར་འཐེན།',
      month: 'January',
      decimal: '1,234,567',
    ),
    (
      locale: const Locale('eo'),
      cancel: 'Avbryt',
      month: 'januaro',
      decimal: '1,234,567',
    ),
    (
      locale: const Locale('oc'),
      cancel: 'Avbryt',
      month: 'de gener',
      decimal: '1.234.567',
    ),
  ]) {
    testWidgets('framework localizations for ${testCase.locale}', (
      tester,
    ) async {
      await tester.pumpWidget(
        MaterialApp(
          locale: testCase.locale,
          supportedLocales: supportedLocales,
          localizationsDelegates: localizationsDelegates,
          home: const Placeholder(),
        ),
      );
      await tester.pumpAndSettle();

      final context = tester.element(find.byType(Placeholder));
      final material = MaterialLocalizations.of(context);
      final cupertino = CupertinoLocalizations.of(context);
      expect(Localizations.localeOf(context), testCase.locale);
      expect(material.cancelButtonLabel, testCase.cancel);
      expect(material.formatDecimal(1234567), testCase.decimal);
      expect(cupertino.datePickerMonth(1), testCase.month);
    });
  }
}
