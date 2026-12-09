import 'portfolio_data.dart';

/// Arabic content for the site. Mirrors PortfolioData one-to-one; technology
/// names and brand names stay in Latin script, everything else is Arabic.
class PortfolioDataAr {
  PortfolioDataAr._();

  static const experiences = <WorkExperience>[
    WorkExperience(
      role: 'مطوّرة فلاتر',
      company: 'Leggera Techs',
      location: 'عن بُعد',
      period: 'مارس ⁦2025⁩ – حتى الآن',
      summary:
          'المطوّرة الوحيدة لفلاتر في ⁦Leggera Techs⁩، أدير ستة مشاريع فلاتر من '
          'البداية إلى النهاية: البنية والتطوير والاختبار والإصدار على '
          '⁦App Store⁩ و⁦Google Play.⁩',
      bullets: [
        'دعمت اختيار العادات في روى للسوق السعودي عبر تقييم بالذكاء الاصطناعي، ومسار مخصص، وخطط اشتراك؛ وتطبيق العادات في الاختبار النهائي.',
        'بنيت وأطلقت ⁦Misimu⁩، تطبيق تجارة إلكترونية مباشر على ⁦App Store⁩، يشمل تصفح المنتجات والسلة والدفع.',
        'طوّرت تطبيق مختبرات (⁦white-label⁩) للصيادلة والعملاء، بنظام ⁦white-label⁩ قابل للتهيئة ووحدة ⁦flavors⁩ مخصصة.',
        'بنيت منصة كتب إلكترونية وصوتية مع مشتريات داخل التطبيق وخطط اشتراك للوصول لمرة واحدة وللمشتركين.',
        'عملت مع فريق ضمان الجودة خلال مراحل الاختبار لتثبيت الإصدارات قبل كل إطلاق.',
        'صممت وقدّمت برنامجًا صيفيًا لتدريب طلاب الجامعات على فلاتر، يغطي أساسيات ⁦Dart⁩ وإدارة الحالة وتكامل ⁦REST API⁩ وبناء تطبيق كامل.',
        'رتّبت الجلسات بحيث تتدرّج من أساسيات ⁦Dart⁩ والودجات إلى ⁦BLoC/Cubit⁩ والتنقل وبناء مشروع حي.',
        'أرشدت الطلاب في بناء وتشغيل تطبيقات فلاتر الخاصة بهم بنهاية البرنامج.',
      ],
      isCurrent: true,
    ),
    WorkExperience(
      role: 'مطوّرة فلاتر مستقلة',
      company: 'عمل حر',
      location: 'عن بُعد',
      period: 'أبريل ⁦2025⁩ – أكتوبر ⁦2025⁩',
      summary: 'صممت وأطلقت تطبيقين لعملاء بشكل مستقل، من البنية إلى الإصدار.',
      bullets: [
        'بنيت ⁦Stretch Out⁩، تطبيق تذكير بالتمدد للعاملين عن بُعد، مع تذكيرات مجدولة وإرشادات حركة.',
        'صممت وأطلقت ⁦Selsal⁩، تطبيق عقاري للسوق السعودي يتيح للمشترين متابعة تقدم الإنشاء والتسليم على عقاراتهم.',
      ],
    ),
    WorkExperience(
      role: 'مدرّبة ذكاء اصطناعي',
      company: 'iSchool',
      location: 'قائم على المشاريع',
      period: 'نوفمبر ⁦2024⁩ – يناير ⁦2025⁩',
      summary:
          'صممت وقدّمت منهجًا عمليًا في الذكاء الاصطناعي لطلاب من ⁦13⁩ إلى ⁦18⁩ عامًا، '
          'يغطي مفاهيم تعلّم الآلة وتطبيقاتها الواقعية.',
      bullets: [
        'درّست فصولًا تصل إلى ⁦20⁩ طالبًا، وحوّلت موضوعات الذكاء الاصطناعي المعقّدة إلى دروس واضحة قائمة على المشاريع.',
        'صممت خطط دروس تغطي التعلّم المُشرَف والشبكات العصبية والرؤية الحاسوبية وأساسيات ⁦NLP.⁩',
        'أرشدت الطلاب في بناء مشاريع ذكاء اصطناعي صغيرة باستخدام ⁦Python⁩ وأدوات مناسبة للمبتدئين.',
        'لقيت تفاعلًا قويًا وتقييمًا إيجابيًا؛ وواصل عدد من الطلاب مشاريعهم بشكل مستقل.',
      ],
    ),
    WorkExperience(
      role: 'مطوّرة فلاتر',
      company: 'Pyramakerz Tech',
      location: 'الإسكندرية، مصر',
      period: 'يناير ⁦2024⁩ – يوليو ⁦2024⁩',
      summary:
          'بنيت تطبيق فلاتر تعليميًا للأطفال من ⁦3⁩ إلى ⁦6⁩ سنوات، متصلًا بروبوت '
          'مادي عبر ⁦MQTT⁩، باستخدام ⁦Firebase⁩ و⁦MVVM⁩ و⁦Cubit.⁩',
      bullets: [
        'دمجت ⁦Firebase⁩ للمصادقة وتخزين البيانات والإشعارات اليومية.',
        'بنيت التطبيق بمعمارية ⁦MVVM⁩ و⁦Cubit⁩ لفصل واجهة المستخدم ومنطق العمل وطبقة البيانات.',
        'تعاونت مع المصممين لتحويل تصاميم ⁦Figma⁩ إلى واجهة متجاوبة، وحسّنت الأداء قبل الإصدار.',
      ],
    ),
    WorkExperience(
      role: 'دبلومة تطوير فلاتر',
      company: 'AMIT',
      location: 'الإسكندرية، مصر',
      period: 'مارس ⁦2023⁩ – يوليو ⁦2023⁩',
      summary:
          'دبلومة شاملة تغطي أساسيات ⁦Dart⁩ وإدارة الحالة وواجهات ⁦REST⁩ والتصميم المتجاوب.',
      bullets: [
        'طوّرت مهارات حل المشكلات وأتقنت لغة ⁦Dart.⁩',
        'أتقنت الاختبار وتصحيح الأخطاء ودمج قواعد البيانات المحلية و⁦Firebase⁩ للبيانات الفورية وإدارة المستخدمين.',
        'استخدمت تكامل ⁦REST API⁩ للتواصل مع البيانات الخارجية داخل فلاتر.',
        'اكتسبت خبرة في بناء الحركات لتحسين واجهات المستخدم.',
        'حوّلت تصاميم ⁦Adobe XD⁩ و⁦Figma⁩ إلى كود واجهة متجاوب.',
      ],
    ),
    WorkExperience(
      role: 'مهندسة برمجيات ← مديرة تقنية',
      company: 'فريق ⁦ROV⁩ الطلابي',
      location: 'الإسكندرية، مصر',
      period: 'يونيو ⁦2021⁩ – يونيو ⁦2022⁩',
      summary:
          'ترقّيت إلى مديرة تقنية؛ طوّرت برمجيات معالجة صور للملاحة تحت الماء '
          'وعرضًا واقعيًا افتراضيًا للروبوت في ⁦Unity⁩ لمسابقة ⁦MATE ROV.⁩',
      bullets: [
        'عملت تحت إشراف المدير التقني للفريق بعد إتمام مسار التدريب البرمجي.',
        'طوّرت برمجيات معالجة صور لملاحة الروبوت تحت الماء.',
        'بنيت عرضًا واقعيًا افتراضيًا للروبوت في ⁦Unity.⁩',
        'ساهمت في تحقيق الفريق لإنجاز إضافي في مسابقة ⁦MATE ROV⁩ الدولية.',
      ],
    ),
  ];

  static const projects = <Project>[
    Project(
      title: 'روى — تطبيق عادات',
      status: ProjectStatus.testing,
      description:
          'تطبيق عادات وإنتاجية للسوق السعودي: تقييم عادات بالذكاء الاصطناعي، '
          'ومسار مخصص، وخطط اشتراك. في مرحلة الاختبار النهائي والإصدار قيد الانتظار.',
      techTags: ['Flutter', 'Dart', 'ذكاء اصطناعي', 'اشتراكات', 'REST APIs'],
      screenshotUrls: [
        'assets/images/rawa-priorities.jpg',
        'assets/images/rawa-progress.jpg',
        'assets/images/rawa-reminders.jpg',
      ],
    ),
    Project(
      title: '⁦Misimu⁩ — تطبيق تجارة إلكترونية',
      status: ProjectStatus.live,
      description:
          'تطبيق تجارة إلكترونية متعدد المنصات لتصفح المنتجات والسلة والدفع، '
          'بُني وأُطلق من البداية إلى النهاية كمطوّرة فلاتر.',
      techTags: ['Flutter', 'Dart', 'BLoC/Cubit', 'REST APIs', 'Firebase'],
      imageUrl:
          'https://is1-ssl.mzstatic.com/image/thumb/Purple221/v4/78/7d/fa/'
          '787dfa6c-07c4-5b3a-0cee-f137ad3e6e2b/'
          'AppIcon-0-0-1x_U007emarketing-0-11-0-85-220.png/512x512bb.jpg',
      screenshotUrls: [
        'https://is1-ssl.mzstatic.com/image/thumb/PurpleSource221/v4/ed/30/f8/'
            'ed30f869-d18a-4100-da10-a47a09267885/app-1.png/392x696bb.jpg',
        'https://is1-ssl.mzstatic.com/image/thumb/PurpleSource221/v4/62/f4/a9/'
            '62f4a9e1-9994-c378-ee82-c364c09e9f30/app-2.png/392x696bb.jpg',
        'https://is1-ssl.mzstatic.com/image/thumb/PurpleSource221/v4/11/f2/3f/'
            '11f23f79-422e-3116-2945-c6fa2ff3c432/app-3.png/392x696bb.jpg',
      ],
      appStoreUrl: 'https://apps.apple.com/eg/app/misimu/id6745457448',
    ),
    Project(
      title: 'تطبيق مختبرات — ⁦White-label⁩',
      status: ProjectStatus.production,
      description:
          'تطبيقان متكاملان — أحدهما للصيادلة والآخر للعملاء — من قاعدة كود '
          'واحدة باستخدام ⁦Flutter flavors⁩، مع نظام ⁦white-label⁩ قابل للتهيئة '
          'يتيح لكل مختبر تمييز التطبيقين بشكل مستقل. ويتابع العميل مكان الدرايفر '
          'على الخريطة من الحجز لحد الباب، ويتواصل مع الدرايفر مباشرة من داخل التطبيق.',
      techTags: ['Flutter', 'Dart', 'Flavors', 'REST APIs', 'White-labeling'],
      screenshotUrls: [
        'assets/images/lab-home-visit.jpg',
        'assets/images/lab_customer_home.png',
        'assets/images/lab-book-test.jpg',
      ],
    ),
    Project(
      title: 'منصة كتب إلكترونية وصوتية',
      status: ProjectStatus.production,
      description:
          'تطبيق قراءة واستماع يشتري فيه المستخدمون الكتب أو يشتركون في الخطط، '
          'مع قارئ كتب داخل التطبيق ومشتريات واشتراكات وتشغيل صوتي.',
      techTags: [
        'Flutter',
        'Dart',
        'قارئ كتب',
        'مشتريات داخل التطبيق',
        'اشتراكات',
        'تشغيل صوتي',
      ],
      screenshotUrls: [
        'assets/images/dawen-detail.jpg',
        'assets/images/dawen-home.jpg',
        'assets/images/dawen-audio.jpg',
      ],
    ),
    Project(
      title: '⁦Selsal⁩ — تطبيق عقاري',
      status: ProjectStatus.live,
      description:
          'تطبيق عقاري للسوق السعودي يتيح للمشترين متابعة تقدم الإنشاء '
          'والتسليم على عقاراتهم في الوقت الفعلي.',
      techTags: ['Flutter', 'Dart', 'REST APIs'],
      imageUrl:
          'https://is1-ssl.mzstatic.com/image/thumb/Purple221/v4/29/82/22/'
          '2982223a-f092-969e-3c99-514c1347949b/'
          'AppIcon-0-1x_U007emarketing-0-11-0-0-85-220-0.png/512x512bb.jpg',
      screenshotUrls: [
        'https://is1-ssl.mzstatic.com/image/thumb/PurpleSource221/v4/7b/81/0d/'
            '7b810d89-353b-c38a-c180-67af5a6ea46d/0.jpg/392x696bb.jpg',
        'https://is1-ssl.mzstatic.com/image/thumb/PurpleSource221/v4/fa/f4/0e/'
            'faf40e26-2ea8-7933-ae34-5e2d73eb051b/2.png/392x696bb.jpg',
        'https://is1-ssl.mzstatic.com/image/thumb/PurpleSource221/v4/85/d6/dd/'
            '85d6dd9c-9193-30a1-3b0d-2c3753a40f7a/4.png/392x696bb.jpg',
      ],
      appStoreUrl: 'https://apps.apple.com/eg/app/selsal/id6744387094',
    ),
    Project(
      title: 'تطبيق ⁦Stretch Out⁩',
      status: ProjectStatus.freelance,
      description:
          'تطبيق ⁦Stretch Out⁩ يذكّر العاملين عن بُعد بالتمدد، مع تذكيرات مجدولة '
          'وفئات تمدد وإرشادات حركة مع مؤقتات عد تنازلي.',
      techTags: ['Flutter', 'Dart', 'Provider', 'إشعارات محلية'],
      screenshotUrls: [
        'assets/images/stretchout_home.png',
        'assets/images/stretchout_categories.png',
        'assets/images/stretchout_exercise.png',
      ],
    ),
    Project(
      title: 'تطبيق تعليمي للأطفال',
      status: ProjectStatus.production,
      description:
          'تطبيق فلاتر للأطفال من ⁦3⁩ إلى ⁦6⁩ سنوات لتعليم الصوتيات العربية '
          'والإنجليزية والرياضيات، متصل بروبوت مادي عبر ⁦MQTT⁩ للتفاعل الفوري.',
      techTags: [
        'Flutter',
        'Dart',
        'Firebase',
        'MQTT',
        'MVVM',
        'Cubit',
        'إشعارات',
      ],
      screenshotUrls: [
        'assets/images/alef_home.png',
        'assets/images/alef_arabic.png',
        'assets/images/alef_controller.png',
      ],
    ),
  ];

  static const skillGroups = <SkillGroup>[
    SkillGroup(title: 'اللغات', skills: ['Dart', 'Python', 'Java']),
    SkillGroup(
      title: 'الموبايل وفلاتر',
      skills: [
        'Flutter',
        'BLoC / Cubit',
        'Riverpod',
        'Provider',
        'Firebase',
        'Supabase',
        'REST APIs',
        'GraphQL',
        'MQTT',
        'المشتريات داخل التطبيق',
        'الإشعارات',
        'Hive',
        'Isar',
        'الحركات',
        'واجهات متجاوبة',
        'التوطين (عربي/إنجليزي)',
        'White-labeling',
      ],
    ),
    SkillGroup(
      title: 'البنية',
      skills: ['Clean Architecture', 'MVVM', 'SOLID', 'OOP'],
    ),
    SkillGroup(
      title: 'الأدوات والتسليم',
      skills: [
        'Git',
        'GitHub',
        'Postman',
        'Android Studio',
        'VS Code',
        'النشر على ⁦App Store⁩',
        'النشر على ⁦Google Play⁩',
      ],
    ),
    SkillGroup(
      title: 'التدريس والتدريب',
      skills: [
        'تدريس ⁦Flutter⁩',
        'تصميم المناهج',
        'الإرشاد التقني',
        'تعليم الذكاء الاصطناعي',
        'التعلّم القائم على المشاريع',
      ],
    ),
  ];

  static const education = <Education>[
    Education(
      degree: 'بكالوريوس علوم الحاسب (شهادة مزدوجة)',
      institution:
          'الأكاديمية العربية للعلوم والتكنولوجيا، مصر · جامعة نورثهامبتون، المملكة المتحدة',
      period: '2019 – 2023',
      detail: '⁦GPA 3.61⁩ · مرتبة الشرف الأولى',
    ),
  ];

  static const certifications = <Certification>[
    Certification(
      title: 'تدريب تطوير تطبيقات الموبايل',
      issuer: '⁦DEPI⁩ — مبادرة رواد مصر الرقمية · الإسكندرية',
      year: 'أبريل – ديسمبر ⁦2024⁩',
    ),
    Certification(
      title: 'دبلومة تطوير فلاتر',
      issuer: '⁦AMIT⁩ · الإسكندرية',
      year: 'مارس – يوليو ⁦2023⁩',
      bullets: [
        'طوّرت مهارات حل المشكلات وأتقنت لغة ⁦Dart.⁩',
        'أتقنت الاختبار وتصحيح الأخطاء ودمج قواعد البيانات المحلية و⁦Firebase⁩ للبيانات الفورية وإدارة المستخدمين.',
        'استخدمت تكامل ⁦REST API⁩ للتواصل مع البيانات الخارجية في فلاتر.',
        'اكتسبت خبرة في بناء الحركات لتحسين واجهات المستخدم.',
        'حوّلت تصاميم ⁦Adobe XD⁩ و⁦Figma⁩ إلى كود واجهة متجاوب.',
      ],
    ),
    Certification(
      title: 'تكامل المدفوعات في فلاتر: ⁦Stripe⁩ و⁦PayPal⁩',
      issuer: 'Udemy',
      year: 'أبريل – يوليو ⁦2024⁩',
      bullets: [
        'تطبيق عملي لتكامل مدفوعات ⁦Stripe⁩ و⁦PayPal.⁩',
        'فهم الفرق بين بوابات الدفع والمشتريات داخل التطبيق.',
        'اختيار بوابة الدفع المناسبة لتطبيقات فلاتر.',
      ],
    ),
    Certification(
      title: 'إتقان فلاتر: تصميم واجهات متجاوبة وتكيفية',
      issuer: 'Udemy',
      year: 'يناير – مارس ⁦2024⁩',
      bullets: [
        'مفاهيم الواجهات المتجاوبة والتكيفية بما يشمل الودجات وأفضل الممارسات وتحسين الأداء.',
        'بناء مشروع واقعي لتطبيق ما تم تعلّمه.',
      ],
    ),
    Certification(
      title: 'دورة فلاتر متقدمة — ⁦BLoC⁩ و⁦MVVM⁩',
      issuer: 'Udemy',
      year: 'يناير – فبراير ⁦2024⁩',
      bullets: [
        'تعمّق في مفاهيم ⁦BLoC⁩: الكيوبت والبلوك والأحداث وأنماط الوصول المحلي والعالمي.',
        'اعتماد نمط ⁦MVVM⁩ لفصل واجهة المستخدم ومنطق العمل وطبقة البيانات.',
      ],
    ),
  ];

  static const awards = <String>[
    'مسابقة ⁦MATE ROV⁩ — أفضل برمجة ومعالجة صور وأفضل عرض هندسي (⁦2022⁩)؛ المركز الثاني (⁦2021⁩)',
    'مسابقة الروبوتات تحت الماء — المركز الثالث، فئة ⁦AUV⁩، وأفضل عرض هندسي (⁦2022⁩)',
  ];
}
