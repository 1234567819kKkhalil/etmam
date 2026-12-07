import 'package:etmam/core/constants/countries.dart';
import 'package:etmam/core/widgets/country_flag_badge.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

/// تست واجهة بسيط. تستات المنطق موجودة بـ test/core و test/features بنفس ترتيب lib.
void main() {
  testWidgets('CountryFlagBadge shows the country flag', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(home: Scaffold(body: CountryFlagBadge(country: Country.kuwait))),
    );

    expect(find.text(Country.kuwait.flag), findsOneWidget);
  });
}
