import 'package:flutter/material.dart';
import '../sections/about_section.dart';
import '../sections/contact_section.dart';
import '../sections/hero_section.dart';
import '../sections/projects_section.dart';
import '../sections/skills_section.dart';
import '../sections/work_experience_section.dart';
import '../theme/app_theme.dart';
import '../widgets/nav_bar.dart';
import '../widgets/page_backdrop.dart';
import '../widgets/scroll_reveal.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final _scrollController = ScrollController();
  final _scrollNotifier = ValueNotifier<double>(0);
  final _aboutKey = GlobalKey();
  final _experienceKey = GlobalKey();
  final _projectsKey = GlobalKey();
  final _skillsKey = GlobalKey();
  final _contactKey = GlobalKey();
  final _activeSection = ValueNotifier<int>(-1);

  // Same order as the nav links.
  List<GlobalKey> get _sectionKeys =>
      [_projectsKey, _aboutKey, _experienceKey, _skillsKey, _contactKey];

  /// The last section whose top has scrolled past the upper third of the
  /// screen; -1 while the hero is in view.
  void _updateActiveSection() {
    final probe = MediaQuery.sizeOf(context).height * 0.35;
    var active = -1;
    for (var i = 0; i < _sectionKeys.length; i++) {
      final box =
          _sectionKeys[i].currentContext?.findRenderObject() as RenderBox?;
      if (box == null || !box.attached) continue;
      if (box.localToGlobal(Offset.zero).dy <= probe) active = i;
    }
    // At the very bottom the short Contact section never reaches the probe.
    final pos = _scrollController.position;
    if (pos.pixels >= pos.maxScrollExtent - 4) active = _sectionKeys.length - 1;
    _activeSection.value = active;
  }

  void _scrollToTop() {
    _scrollController.animateTo(
      0,
      duration: const Duration(milliseconds: 700),
      curve: Curves.easeInOutCubic,
    );
  }

  void _scrollTo(GlobalKey key) {
    final ctx = key.currentContext;
    if (ctx == null) return;
    Scrollable.ensureVisible(
      ctx,
      duration: const Duration(milliseconds: 700),
      curve: Curves.easeInOutCubic,
      alignment: 0.0,
    );
  }

  @override
  void dispose() {
    _scrollController.dispose();
    _scrollNotifier.dispose();
    _activeSection.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Stack(
        children: [
          NotificationListener<ScrollNotification>(
            onNotification: (n) {
              _scrollNotifier.value = _scrollController.offset;
              _updateActiveSection();
              return false;
            },
            child: ScrollRevealScope(
              notifier: _scrollNotifier,
              child: SingleChildScrollView(
                controller: _scrollController,
                child: GridBackdrop(
                  child: Column(
                    children: [
                      HeroSection(
                        onViewWorkTap: () => _scrollTo(_projectsKey),
                      ),
                      ScrollReveal(
                        child: ProjectsSection(key: _projectsKey),
                      ),
                      ScrollReveal(
                        child: AboutSection(key: _aboutKey),
                      ),
                      ScrollReveal(
                        delay: const Duration(milliseconds: 80),
                        child: WorkExperienceSection(key: _experienceKey),
                      ),
                      ScrollReveal(
                        child: SkillsSection(key: _skillsKey),
                      ),
                      ScrollReveal(
                        child: ContactSection(key: _contactKey),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          Positioned(
            top: 16,
            left: 0,
            right: 0,
            child: NavBar(
              activeIndex: _activeSection,
              onHeroTap: _scrollToTop,
              onAboutTap: () => _scrollTo(_aboutKey),
              onExperienceTap: () => _scrollTo(_experienceKey),
              onProjectsTap: () => _scrollTo(_projectsKey),
              onSkillsTap: () => _scrollTo(_skillsKey),
              onContactTap: () => _scrollTo(_contactKey),
            ),
          ),
        ],
      ),
    );
  }
}
