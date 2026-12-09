import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mariam_portfolio/i18n/i18n.dart';
import 'package:mariam_portfolio/sections/work_experience_section.dart';
import 'package:mariam_portfolio/theme/app_theme.dart';

import 'helpers/fonts.dart';

Widget _host(Widget child, AppLang lang) {
  I18n.lang = lang;
  return MaterialApp(
    theme: AppTheme.dark,
    home: Directionality(
      textDirection: lang == AppLang.ar ? TextDirection.rtl : TextDirection.ltr,
      child: Scaffold(body: SingleChildScrollView(child: child)),
    ),
  );
}

void main() {
  setUpAll(loadRealFonts);

  const widths = [320.0, 360.0, 390.0, 600.0, 768.0, 900.0, 1100.0, 1440.0];

  for (final lang in AppLang.values) {
    for (final width in widths) {
      testWidgets('experience timeline fits at ${width.toInt()}px (${lang.name})',
          (tester) async {
        tester.view.physicalSize = Size(width, 1600);
        tester.view.devicePixelRatio = 1;
        addTearDown(tester.view.reset);

        await tester.pumpWidget(_host(const WorkExperienceSection(), lang));
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull, reason: 'collapsed');

        // Expand every card ("See more") and check again.
        final seeMore = find.text(I18n.seeMore);
        final count = seeMore.evaluate().length;
        for (var i = 0; i < count; i++) {
          await tester.ensureVisible(find.text(I18n.seeMore).first);
          await tester.tap(find.text(I18n.seeMore).first);
          await tester.pumpAndSettle();
        }
        expect(tester.takeException(), isNull, reason: 'expanded');
      });
    }
  }
}
