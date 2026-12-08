import 'package:web/web.dart' as web;

String? storedLang() {
  try {
    return web.window.localStorage.getItem('lang');
  } catch (_) {
    return null;
  }
}

void saveLang(String code) {
  try {
    web.window.localStorage.setItem('lang', code);
  } catch (_) {}
}

String? browserLang() {
  try {
    return web.window.navigator.language;
  } catch (_) {
    return null;
  }
}
