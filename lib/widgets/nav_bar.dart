import 'dart:ui';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../data/portfolio_data.dart';
import '../theme/app_theme.dart';

import '../utils/url_launcher_helper.dart';
import '../utils/download_helper.dart';
import '../i18n/i18n.dart';

/// Floating glass pill that sits over the page. [activeIndex] is the
/// section currently on screen (0 = Projects … 4 = Contact, -1 = hero) and
/// drives the highlighted link.
class NavBar extends StatefulWidget {
  final VoidCallback onHeroTap;
  final VoidCallback onAboutTap;
  final VoidCallback onExperienceTap;
  final VoidCallback onProjectsTap;
  final VoidCallback onSkillsTap;
  final VoidCallback onContactTap;
  final ValueListenable<int> activeIndex;

  const NavBar({
    super.key,
    required this.onHeroTap,
    required this.onAboutTap,
    required this.onExperienceTap,
    required this.onProjectsTap,
    required this.onSkillsTap,
    required this.onContactTap,
    required this.activeIndex,
  });

  @override
  State<NavBar> createState() => _NavBarState();
}

class _NavBarState extends State<NavBar> {
  bool _menuOpen = false;

  void _handleNavTap(VoidCallback callback) {
    if (_menuOpen) setState(() => _menuOpen = false);
    callback();
  }

  List<(String, VoidCallback)> get _links => [
        (I18n.navProjects, widget.onProjectsTap),
        (I18n.navAbout, widget.onAboutTap),
        (I18n.navExperience, widget.onExperienceTap),
        (I18n.navSkills, widget.onSkillsTap),
        (I18n.navContact, widget.onContactTap),
      ];

  @override
  Widget build(BuildContext context) {
    // The full link pill needs ~1000px; below that use the compact bar.
    final isMobile = MediaQuery.sizeOf(context).width < 1000;
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: isMobile ? 12 : 24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Center(
            child: _Glass(
              radius: 999,
              child: Padding(
                padding: const EdgeInsets.all(6),
                child: isMobile ? _mobileBar() : _desktopBar(),
              ),
            ),
          ),
          if (isMobile)
            AnimatedSize(
              duration: const Duration(milliseconds: 280),
              curve: Curves.easeInOut,
              child: _menuOpen
                  ? Padding(
                      padding: const EdgeInsets.only(top: 8),
                      child: _Glass(
                        radius: 22,
                        child: _mobileMenu(),
                      ),
                    )
                  : const SizedBox(width: double.infinity, height: 0),
            ),
        ],
      ),
    );
  }

  Widget _desktopBar() {
    return ValueListenableBuilder<int>(
      valueListenable: widget.activeIndex,
      builder: (context, active, _) => Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          _Logo(onTap: widget.onHeroTap),
          const SizedBox(width: 8),
          for (var i = 0; i < _links.length; i++)
            _NavLink(
              _links[i].$1,
              () => _handleNavTap(_links[i].$2),
              selected: active == i,
            ),
          const SizedBox(width: 6),
          Container(width: 1, height: 22, color: AppColors.glassBorder),
          const SizedBox(width: 10),
          const _LangToggle(),
          const SizedBox(width: 8),
          const _ResumeButton(),
        ],
      ),
    );
  }

  Widget _mobileBar() {
    return Row(
      children: [
        _Logo(onTap: widget.onHeroTap),
        const SizedBox(width: 10),
        Text(
          I18n.name,
          style: TextStyle(
            fontFamily: I18n.serifFont,
            color: AppColors.textPrimary,
            fontSize: 19,
          ),
        ),
        const Spacer(),
        const _LangToggle(),
        const SizedBox(width: 4),
        IconButton(
          tooltip: _menuOpen ? 'Close menu' : 'Open menu',
          icon: Icon(
            _menuOpen ? Icons.close_rounded : Icons.menu_rounded,
            color: AppColors.textPrimary,
            size: 22,
          ),
          onPressed: () => setState(() => _menuOpen = !_menuOpen),
        ),
      ],
    );
  }

  Widget _mobileMenu() {
    return ValueListenableBuilder<int>(
      valueListenable: widget.activeIndex,
      builder: (context, active, _) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 10),
        child: Column(
          children: [
            for (var i = 0; i < _links.length; i++)
              _MobileNavLink(
                _links[i].$1,
                () => _handleNavTap(_links[i].$2),
                selected: active == i,
              ),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 10, 16, 4),
              child: Row(
                children: [
                  const Expanded(child: _GitHubButton()),
                  const SizedBox(width: 10),
                  const Expanded(child: _ResumeButton(fullWidth: true)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Glass extends StatelessWidget {
  final double radius;
  final Widget child;
  const _Glass({required this.radius, required this.child});

  @override
  Widget build(BuildContext context) {
    final r = BorderRadius.circular(radius);
    return Container(
      decoration: BoxDecoration(
        borderRadius: r,
        boxShadow: [
          BoxShadow(
            color: AppColors.accent.withValues(alpha: 0.10),
            blurRadius: 30,
            spreadRadius: -4,
          ),
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.4),
            blurRadius: 24,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: r,
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 18, sigmaY: 18),
          child: Container(
            decoration: BoxDecoration(
              color: AppColors.glass,
              borderRadius: r,
              border: Border.all(color: AppColors.glassBorder),
            ),
            child: child,
          ),
        ),
      ),
    );
  }
}

class _Logo extends StatefulWidget {
  final VoidCallback onTap;
  const _Logo({required this.onTap});

  @override
  State<_Logo> createState() => _LogoState();
}

class _LogoState extends State<_Logo> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: I18n.t('Back to top', 'إلى الأعلى'),
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        onEnter: (_) => setState(() => _hovered = true),
        onExit: (_) => setState(() => _hovered = false),
        child: GestureDetector(
          onTap: widget.onTap,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: AppColors.accent,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: AppColors.accent.withValues(alpha: _hovered ? 0.55 : 0.2),
                  blurRadius: _hovered ? 16 : 8,
                ),
              ],
            ),
            child: Center(
              child: Text(
                I18n.logoLetter,
                style: TextStyle(
                  fontFamily: I18n.serifFont,
                  fontStyle: I18n.serifItalic,
                  color: AppColors.onAccent,
                  fontSize: I18n.isAr ? 17 : 22,
                  fontWeight: I18n.isAr ? FontWeight.w600 : FontWeight.w400,
                  height: 1,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _NavLink extends StatefulWidget {
  final String label;
  final VoidCallback onTap;
  final bool selected;
  const _NavLink(this.label, this.onTap, {this.selected = false});

  @override
  State<_NavLink> createState() => _NavLinkState();
}

class _NavLinkState extends State<_NavLink> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final selected = widget.selected;
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 220),
          curve: Curves.easeOut,
          padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
          decoration: BoxDecoration(
            color: selected
                ? Colors.white.withValues(alpha: 0.08)
                : (_hovered
                    ? Colors.white.withValues(alpha: 0.04)
                    : Colors.transparent),
            borderRadius: BorderRadius.circular(999),
            border: Border.all(
              color: selected
                  ? Colors.white.withValues(alpha: 0.14)
                  : Colors.transparent,
            ),
          ),
          child: Text(
            widget.label,
            style: TextStyle(
              fontFamily: I18n.textFont,
              color: selected || _hovered
                  ? AppColors.textPrimary
                  : AppColors.textSecondary,
              fontSize: 13.5,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ),
    );
  }
}

class _MobileNavLink extends StatelessWidget {
  final String label;
  final VoidCallback onTap;
  final bool selected;
  const _MobileNavLink(this.label, this.onTap, {this.selected = false});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 13),
        child: Row(
          children: [
            AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              width: 6,
              height: 6,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: selected ? AppColors.accent : AppColors.border,
              ),
            ),
            const SizedBox(width: 14),
            Text(
              label,
              style: TextStyle(
                fontFamily: I18n.textFont,
                color: selected ? AppColors.textPrimary : AppColors.textSecondary,
                fontSize: 16,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ResumeButton extends StatefulWidget {
  final bool fullWidth;
  const _ResumeButton({this.fullWidth = false});

  @override
  State<_ResumeButton> createState() => _ResumeButtonState();
}

class _ResumeButtonState extends State<_ResumeButton> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: GestureDetector(
        onTap: () => downloadFile(PortfolioData.resumeUrl),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          width: widget.fullWidth ? double.infinity : null,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 9),
          decoration: BoxDecoration(
            color: _hovered ? AppColors.accentLight : AppColors.accent,
            borderRadius: BorderRadius.circular(999),
          ),
          child: Row(
            mainAxisSize:
                widget.fullWidth ? MainAxisSize.max : MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                I18n.resume,
                style: TextStyle(
                  fontFamily: I18n.textFont,
                  color: AppColors.onAccent,
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(width: 6),
              const Icon(
                Icons.file_download_outlined,
                size: 15,
                color: AppColors.onAccent,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _GitHubButton extends StatelessWidget {
  const _GitHubButton();

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => launchLink(PortfolioData.githubUrl),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 9),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(999),
          border: Border.all(color: AppColors.glassBorder),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const FaIcon(FontAwesomeIcons.github,
                size: 14, color: AppColors.textPrimary),
            const SizedBox(width: 8),
            Text(
              'GitHub',
              style: TextStyle(
                fontFamily: I18n.textFont,
                color: AppColors.textPrimary,
                fontSize: 13,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// EN / عربي switch. Changing it rebuilds the whole site in the other
/// language and direction.
class _LangToggle extends StatelessWidget {
  const _LangToggle();

  @override
  Widget build(BuildContext context) {
    final scope = LangScope.of(context);
    return Container(
      padding: const EdgeInsets.all(3),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.04),
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: AppColors.glassBorder),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          _pill(scope, AppLang.en, 'EN'),
          _pill(scope, AppLang.ar, 'عربي'),
        ],
      ),
    );
  }

  Widget _pill(LangScope scope, AppLang lang, String text) {
    final selected = I18n.lang == lang;
    return GestureDetector(
      onTap: () => scope.onChanged(lang),
      behavior: HitTestBehavior.opaque,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 160),
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
        decoration: BoxDecoration(
          color: selected
              ? Colors.white.withValues(alpha: 0.12)
              : Colors.transparent,
          borderRadius: BorderRadius.circular(999),
        ),
        child: Text(
          text,
          textAlign: TextAlign.center,
          style: TextStyle(
            fontFamily: lang == AppLang.ar ? 'PlexArabic' : I18n.textFont,
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: selected ? AppColors.textPrimary : AppColors.textMuted,
          ),
        ),
      ),
    );
  }
}
