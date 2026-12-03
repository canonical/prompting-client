import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:prompting_client_ui/l10n.dart';

void main() {
  for (final locale in [const Locale('en'), const Locale('en', 'US')]) {
    testWidgets(
      'loads Flutter and Ubuntu localizations for $locale',
      (tester) async {
        await tester.pumpWidget(
          MaterialApp(
            locale: locale,
            supportedLocales: [locale],
            localizationsDelegates: localizationsDelegates,
            home: Builder(
              builder: (context) {
                expect(MaterialLocalizations.of(context), isNotNull);
                expect(CupertinoLocalizations.of(context), isNotNull);
                expect(AppLocalizations.of(context), isNotNull);
                expect(UbuntuLocalizations.of(context), isNotNull);
                return const SizedBox.shrink();
              },
            ),
          ),
        );
        await tester.pumpAndSettle();

        expect(tester.takeException(), isNull);
      },
    );
  }
}
