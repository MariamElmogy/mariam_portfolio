import 'package:flutter/material.dart';

import '../data/portfolio_data.dart';
import '../data/portfolio_data_ar.dart';
import 'browser_lang.dart';

enum AppLang { en, ar }

/// Language state for the whole site. The root widget rebuilds everything when
/// the language changes, so widgets can read these getters directly in build.
class I18n {
  static AppLang lang = AppLang.en;

  static bool get isAr => lang == AppLang.ar;

  static String get code => isAr ? 'ar' : 'en';

  /// Arabic first load: stored choice, else the browser language, else English.
  static AppLang initialLang() {
    final stored = storedLang();
    if (stored == 'ar') return AppLang.ar;
    if (stored == 'en') return AppLang.en;
    final browser = browserLang();
    if (browser != null && browser.toLowerCase().startsWith('ar')) {
      return AppLang.ar;
    }
    return AppLang.en;
  }

  static void set(AppLang value) {
    lang = value;
    saveLang(value == AppLang.ar ? 'ar' : 'en');
  }

  static String t(String en, String ar) => isAr ? ar : en;

  // Fonts: Inter and Poppins carry no Arabic glyphs.
  static String get displayFont => isAr ? 'PlexArabic' : 'Poppins';
  static String get textFont => isAr ? 'PlexArabic' : 'Inter';
  // Editorial serif for big headings. Arabic stays on Plex; it has no italic,
  // so use [serifItalic] instead of hard-coding FontStyle.italic.
  static String get serifFont => isAr ? 'PlexArabic' : 'InstrumentSerif';
  static FontStyle get serifItalic =>
      isAr ? FontStyle.normal : FontStyle.italic;

  // Content
  static List<Project> get projects =>
      isAr ? PortfolioDataAr.projects : PortfolioData.projects;
  static List<WorkExperience> get experiences =>
      isAr ? PortfolioDataAr.experiences : PortfolioData.experiences;
  static List<SkillGroup> get skillGroups =>
      isAr ? PortfolioDataAr.skillGroups : PortfolioData.skillGroups;
  static List<Education> get education =>
      isAr ? PortfolioDataAr.education : PortfolioData.education;
  static List<Certification> get certificationItems =>
      isAr ? PortfolioDataAr.certifications : PortfolioData.certifications;
  static List<String> get awards =>
      isAr ? PortfolioDataAr.awards : PortfolioData.awards;

  // Nav
  static String get navProjects => t('Projects', 'المشاريع');
  static String get navAbout => t('About', 'نبذة');
  static String get navExperience => t('Experience', 'الخبرة');
  static String get navSkills => t('Skills', 'المهارات');
  static String get navContact => t('Contact', 'تواصل');
  static String get resume => t('Resume', 'السيرة الذاتية');
  static String get logoLetter => t('M', 'م');

  // Hero
  static String get heroGreeting => t("Hello I'm", 'مرحبًا، أنا');
  static String get name => t('Mariam Elmogy', 'مريم الموجي');
  static String get role => t('Flutter Developer', 'مطوّرة فلاتر');
  static String get heroBio => t(
        'Flutter developer with 3+ years building and shipping cross-platform '
        'mobile apps. Currently the sole Flutter developer at Leggera Techs, '
        'owning six Flutter projects end-to-end — architecture, development, '
        'testing, and App Store / Google Play release. Two of my apps are live '
        'on the App Store. I build in Arabic and English with full RTL support.',
        'مطوّرة فلاتر بخبرة تتجاوز ثلاث سنوات في بناء وإطلاق تطبيقات موبايل '
        'متعددة المنصات. أعمل حاليًا كمطوّرة فلاتر الوحيدة في Leggera Techs، '
        'وأدير ستة مشاريع فلاتر من البداية إلى النهاية — البنية والتطوير '
        'والاختبار والإصدار على App Store وGoogle Play. تطبيقان من تطبيقاتي '
        'متاحان على App Store، وأبني كل تطبيق بالعربية والإنجليزية مع دعم كامل '
        'للاتجاه من اليمين إلى اليسار.',
      );
  static String get location => t('Cairo, Egypt', 'القاهرة، مصر');
  static String get heroHi => t("Hi, I'm", 'مرحبًا، أنا');
  static String get heroLead => t(
        'Flutter developer, and three things about me:',
        'مطوّرة فلاتر، وثلاثة أشياء عني:',
      );
  static List<(String, String)> get heroThings => isAr
      ? const [
          (
            'أبني التطبيقات من البداية للنهاية.',
            'البنية والتطوير والاختبار والإطلاق، أتولى الرحلة كاملة.',
          ),
          (
            'أتعمّق في المشكلات الصعبة.',
            'من روبوتات تحت الماء إلى الاتصال الفوري عبر ⁦MQTT⁩ '
                'والمدفوعات داخل التطبيق: لا أتوقف حتى يعمل الحل.',
          ),
          (
            'كود نظيف، دائمًا.',
            'بنية يسهل على الفرق صيانتها وتوسيعها.',
          ),
        ]
      : const [
          (
            'I build apps end-to-end.',
            'Architecture, development, testing, and release. I own the whole journey.',
          ),
          (
            'I go deep on hard problems.',
            'Underwater robots, real-time MQTT, in-app payments: '
                'I keep digging until it works.',
          ),
          (
            'Clean architecture, always.',
            'Code that teams can maintain and scale.',
          ),
        ];
  static String get basedIn => t('Based in Cairo, Egypt', 'مقيمة في القاهرة، مصر');
  static String get openToRemote =>
      t('Open to remote roles', 'متاحة للعمل عن بُعد');
  static String get photoRibbon =>
      t('Flutter Developer  ✦  Mobile Apps  ✦  ', 'مطوّرة فلاتر  ✦  تطبيقات موبايل  ✦  ');
  static String get downloadCv => t('Download CV', 'تحميل السيرة الذاتية');
  static String get emailLabel => t('Email', 'البريد');
  static String get viewWork => t('View My Work', 'شاهد أعمالي');
  static String get getInTouch => t('Get In Touch', 'تواصل معي');
  static String get openResume => t('Open Resume', 'السيرة الذاتية');
  static String get downloadResume => t('Resume', 'السيرة الذاتية');

  // About
  static String get aboutEyebrow => t('About Me', 'نبذة عني');
  static String get aboutPrefix => t('Who I', '');
  static String get aboutHighlight => t('Am', 'من أنا');
  static String get aboutSubtitle => t(
        'Passionate about crafting mobile experiences that matter.',
        'أهتم بصناعة تجارب موبايل تُحدث فرقًا.',
      );
  static String get aboutBody1 => t(
        'Flutter developer with 3+ years building and shipping cross-platform '
        'mobile apps. Currently at Leggera Techs, I own six Flutter projects '
        'end-to-end — from architecture decisions and feature development '
        'through to App Store and Google Play release. Two of them are live on '
        'the App Store.',
        'مطوّرة فلاتر بخبرة تتجاوز ثلاث سنوات في بناء وإطلاق تطبيقات موبايل '
        'متعددة المنصات. في Leggera Techs أدير ستة مشاريع فلاتر من البداية إلى '
        'النهاية — من قرارات البنية وتطوير الميزات حتى الإصدار على App Store '
        'وGoogle Play. تطبيقان منها متاحان على App Store.',
      );
  static String get aboutBody2 => t(
        "I care deeply about clean architecture, maintainable code, and building "
        "apps that feel great to use. I ship every app in Arabic and English with "
        "full RTL support — whether it's real-time robot interaction over MQTT, "
        "in-app subscriptions, or a white-label multi-flavor build, I enjoy the "
        "full depth of the Flutter ecosystem.",
        'أهتم كثيرًا بالبنية النظيفة والكود القابل للصيانة وبناء تطبيقات مريحة '
        'في الاستخدام. أطلق كل تطبيق بالعربية والإنجليزية مع دعم كامل للاتجاه '
        'من اليمين إلى اليسار — سواء كان تفاعلًا فوريًا مع روبوت عبر ⁦MQTT⁩ أو '
        'اشتراكات داخل التطبيق أو بناءً بعلامة بيضاء متعدد الـ ⁦flavors⁩، أستمتع '
        'بكل عمق منظومة فلاتر.',
      );
  static String get yearsExperience => t('Years Experience', 'سنوات خبرة');
  static String get projectsOwned => t('Projects Owned', 'مشاريع');

  // Projects
  static String get projectsEyebrow => t('My Projects', 'أعمالي');
  static String get projectsPrefix => t("What I've", '');
  static String get projectsHighlight => t('Built', 'ما بنيته');
  static String get projectsSubtitle => t(
        "A selection of the mobile apps I've built and shipped.",
        'مختارات من التطبيقات التي بنيتها وأطلقتها.',
      );
  static String get statusLive => t('Live', 'مباشر');
  static String get statusProduction => t('Production', 'في الإنتاج');
  static String get statusFreelance => t('Freelance', 'عمل حر');
  static String get statusOpenSource => t('Open Source', 'مفتوح المصدر');
  static String get statusTesting => t('In Testing', 'قيد الاختبار');
  static String get appStore => t('App Store', 'App Store');
  static String get googlePlay => t('Google Play', 'Google Play');
  static String get viewSource => t('View Source', 'الكود');
  static String get viewProject => t('View Project', 'المشروع');
  static String get screenshotSoon => t('Screenshot coming soon', 'الصور قريبًا');

  // Experience
  static String get careerEyebrow => t('Career', 'المسار');
  static String get careerPrefix => t('Professional', '');
  static String get careerHighlight => t('Journey', 'الرحلة المهنية');
  static String get careerSubtitle => t(
        'My career timeline and educational background.',
        'مساري المهني وخلفيتي التعليمية.',
      );
  static String get workExperience => t('Work Experience', 'الخبرة العملية');
  static String get educationLabel => t('Education', 'التعليم');
  static String get certificationsLabel => t('Certifications', 'الشهادات');
  static String get awardsLabel => t('Awards', 'الجوائز');
  static String get current => t('Current', 'الحالية');
  static String get seeMore => t('See more', 'المزيد');
  static String get seeLess => t('See less', 'أقل');

  // Skills
  static String get skillsEyebrow => t('Skills', 'المهارات');
  static String get skillsPrefix => t('Technical', '');
  static String get skillsHighlight => t('Expertise', 'الخبرات التقنية');
  static String get skillsSubtitle => t(
        'My tech stack and tools I use every day.',
        'التقنيات والأدوات التي أستخدمها يوميًا.',
      );

  // Contact
  static String get contactEyebrow => t('Contact', 'تواصل');
  static String get contactPrefix => t('Get In', '');
  static String get contactHighlight => t('Touch', 'لنتحدث');
  static String get contactSubtitle => t(
        "I'm open to full-time roles, freelance projects, and international "
        'remote opportunities.',
        'منفتحة على الأدوار الكاملة والمشاريع المستقلة وفرص العمل عن بُعد دوليًا.',
      );
  static String get emailMe => t('Email Me', 'راسليني');
  static String get whatsapp => t('WhatsApp', 'واتساب');
  static String get chatDirectly => t("Let's chat directly", 'لنتحدث مباشرة');
  static String get footerCopy => t('© 2026 Mariam Elmogy', '© ⁦2026⁩ مريم الموجي');
  static String get footerBuilt => t('Designed & built with ', 'صُمم وبُني بـ ');
  static String get langToggleLabel => t('عربي', 'EN');
}

/// Gives widgets a way to switch the language without threading callbacks.
class LangScope extends InheritedWidget {
  final void Function(AppLang) onChanged;

  const LangScope({super.key, required this.onChanged, required super.child});

  static LangScope of(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<LangScope>();
    assert(scope != null, 'LangScope missing above this widget');
    return scope!;
  }

  @override
  bool updateShouldNotify(LangScope oldWidget) => false;
}
