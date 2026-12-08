import 'package:flutter/widgets.dart';

/// Apple, Google Play and WhatsApp glyphs.
///
/// These come from `assets/fonts/BrandIcons.otf`, a three-glyph subset of the
/// Font Awesome brands font (SIL OFL). The web build's icon tree-shaking
/// dropped these glyphs from the package font and they rendered as an empty
/// box, so they now ship in their own font that tree-shaking does not touch.
enum BrandIcon {
  apple(0xf179),
  googlePlay(0xf3ab),
  whatsapp(0xf232);

  final int codePoint;
  const BrandIcon(this.codePoint);
}

class BrandGlyph extends StatelessWidget {
  final BrandIcon icon;
  final double size;
  final Color? color;

  const BrandGlyph(this.icon, {super.key, required this.size, this.color});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: Center(
        child: Text(
          String.fromCharCode(icon.codePoint),
          textAlign: TextAlign.center,
          style: TextStyle(
            fontFamily: 'BrandIcons',
            fontSize: size,
            height: 1,
            color: color,
            decoration: TextDecoration.none,
          ),
        ),
      ),
    );
  }
}
