import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mariam_portfolio/i18n/i18n.dart';
import 'package:mariam_portfolio/main.dart';

import 'helpers/fonts.dart';

/// Every section must follow the EN / عربي toggle, both ways, without a
/// reload — including sections that are already on screen.
void main() {
  setUpAll(loadRealFonts);

  // Strings from each section, and from widgets that keep their own state.
  final probes = <String, (String, String)>{
    'nav link': ('Projects', 'المشاريع'),
    'hero name': ('Mariam Elmogy', 'مريم الموجي'),
    'hero point': ('Clean architecture, always.', 'كود نظيف، دائمًا.'),
    'hero button': ('Download CV', 'تحميل السيرة الذاتية'),
    'projects title': ('Built', 'ما بنيته'),
    'about title': ('Am', 'من أنا'),
    'experience title': ('Journey', 'الرحلة المهنية'),
    'experience toggle': ('See more', 'المزيد'),
    'skills title': ('Expertise', 'الخبرات التقنية'),
    'contact title': ('Touch', 'لنتحدث'),
  };

  Future<void> expectLang(WidgetTester tester, AppLang lang) async {
    final missing = <String>[];
    final stale = <String>[];
    for (final e in probes.entries) {
      final (en, ar) = e.value;
      final want = lang == AppLang.ar ? ar : en;
      final old = lang == AppLang.ar ? en : ar;
      if (find.textContaining(want, findRichText: true).evaluate().isEmpty) {
        missing.add(e.key);
      }
      if (find.text(old, findRichText: true).evaluate().isNotEmpty) {
        stale.add(e.key);
      }
    }
    expect(missing, isEmpty, reason: 'not shown in ${lang.name}');
    expect(stale, isEmpty, reason: 'still showing the old language');
    final dir = Directionality.of(tester.element(find.byType(Scaffold).first));
    expect(dir, lang == AppLang.ar ? TextDirection.rtl : TextDirection.ltr);
  }

  for (final width in [390.0, 900.0, 1440.0]) {
    testWidgets('EN → AR → EN switches every section at ${width.toInt()}px', (
      tester,
    ) async {
      tester.view.physicalSize = Size(width, 16000);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);

      I18n.lang = AppLang.en;
      await tester.pumpWidget(const PortfolioApp());
      await tester.pump(const Duration(seconds: 2));
      await expectLang(tester, AppLang.en);

      await tester.tap(find.text('عربي'));
      await tester.pump(const Duration(seconds: 2));
      await expectLang(tester, AppLang.ar);

      await tester.tap(find.text('EN'));
      await tester.pump(const Duration(seconds: 2));
      await expectLang(tester, AppLang.en);
    });
  }
}
