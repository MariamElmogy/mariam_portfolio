import 'dart:io';

import 'package:flutter/services.dart';

/// Loads the real font files so text measures exactly as on the site
/// (the default test font has very different metrics).
Future<void> loadRealFonts() async {
  const families = {
    'Inter': ['assets/fonts/Inter-Regular.ttf'],
    'Poppins': ['assets/fonts/Poppins-Regular.ttf'],
    'InstrumentSerif': [
      'assets/fonts/InstrumentSerif-Regular.ttf',
      'assets/fonts/InstrumentSerif-Italic.ttf',
    ],
    'PlexArabic': [
      'assets/fonts/IBMPlexSansArabic-Regular.ttf',
      'assets/fonts/IBMPlexSansArabic-Medium.ttf',
      'assets/fonts/IBMPlexSansArabic-SemiBold.ttf',
    ],
  };
  for (final entry in families.entries) {
    final loader = FontLoader(entry.key);
    for (final path in entry.value) {
      final bytes = File(path).readAsBytesSync();
      loader.addFont(Future.value(ByteData.view(bytes.buffer)));
    }
    await loader.load();
  }
}

