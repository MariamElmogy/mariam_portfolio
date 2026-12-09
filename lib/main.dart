import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'i18n/i18n.dart';
import 'pages/home_page.dart';
import 'theme/app_theme.dart';

void main() {
  I18n.lang = I18n.initialLang();
  runApp(const PortfolioApp());
}

class PortfolioApp extends StatefulWidget {
  const PortfolioApp({super.key});

  @override
  State<PortfolioApp> createState() => _PortfolioAppState();
}

class _PortfolioAppState extends State<PortfolioApp> {
  late AppLang _lang = I18n.initialLang();

  void _setLang(AppLang value) {
    if (value == _lang) return;
    I18n.set(value);
    setState(() => _lang = value);
    // Widgets read their strings from I18n's static getters, which Flutter
    // can't track, so a plain setState only refreshes widgets that happen to
    // depend on Theme/Directionality. Mark the whole tree dirty instead:
    // every build runs again with the new language while all state (scroll
    // position, expanded cards, animations) is kept.
    void rebuild(Element element) {
      element.markNeedsBuild();
      element.visitChildren(rebuild);
    }

    (context as Element).visitChildren(rebuild);
  }

  @override
  Widget build(BuildContext context) {
    I18n.lang = _lang;
    final base = AppTheme.dark;
    // Inter and Poppins have no Arabic glyphs, so the whole text theme moves
    // to the Arabic face when the site is in Arabic.
    final theme = I18n.isAr
        ? base.copyWith(
            textTheme: base.textTheme.apply(fontFamily: I18n.displayFont),
          )
        : base;

    return LangScope(
      onChanged: _setLang,
      child: MaterialApp(
        title: I18n.t('Mariam Elmogy — Flutter Developer',
            'مريم الموجي — مطوّرة فلاتر'),
        debugShowCheckedModeBanner: false,
        theme: theme,
        scrollBehavior: const MaterialScrollBehavior().copyWith(
          dragDevices: {
            PointerDeviceKind.mouse,
            PointerDeviceKind.touch,
            PointerDeviceKind.stylus,
            PointerDeviceKind.unknown,
          },
        ),
        builder: (context, child) => Directionality(
          textDirection: I18n.isAr ? TextDirection.rtl : TextDirection.ltr,
          child: child ?? const SizedBox.shrink(),
        ),
        home: const HomePage(),
      ),
    );
  }
}
