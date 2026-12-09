import 'dart:ui';

import 'package:flutter/material.dart';
import '../data/portfolio_data.dart';
import '../theme/app_theme.dart';
import '../utils/download_helper.dart';
import '../utils/responsive.dart';
import '../utils/url_launcher_helper.dart';
import '../widgets/hero_buttons.dart';
import '../widgets/marquee.dart';
import '../widgets/page_backdrop.dart';
import '../i18n/i18n.dart';

/// Opening section: one frosted card holding the name, three short claims,
/// the calls to action and the portrait, with a contact strip along the
/// bottom edge.
class HeroSection extends StatefulWidget {
  final VoidCallback? onViewWorkTap;

  /// Space left at the top for the floating nav pill.
  final double topInset;

  const HeroSection({super.key, this.onViewWorkTap, this.topInset = 96});

  @override
  State<HeroSection> createState() => _HeroSectionState();
}

class _HeroSectionState extends State<HeroSection>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1100),
    )..forward();
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  /// Fades and lifts [child] in during [start]..[end] of the intro.
  Widget _reveal(double start, double end, Widget child) {
    final curve = CurvedAnimation(
      parent: _ctrl,
      curve: Interval(start, end, curve: Curves.easeOutCubic),
    );
    return FadeTransition(
      opacity: curve,
      child: SlideTransition(
        position: Tween<Offset>(
          begin: const Offset(0, 0.12),
          end: Offset.zero,
        ).animate(curve),
        child: child,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isMobile = Responsive.isMobile(context);
    final isDesktop = Responsive.isDesktop(context);
    final hPad = isMobile ? 16.0 : (isDesktop ? 48.0 : 32.0);

    return Stack(
      clipBehavior: Clip.none,
      children: [
        // Warm light spilling from behind the card.
        PositionedDirectional(
          top: -260,
          start: -220,
          child: GlowSpot(size: 820, color: AppColors.accent, opacity: 0.16),
        ),
        PositionedDirectional(
          top: 120,
          end: -260,
          child: GlowSpot(size: 640, color: AppColors.orange, opacity: 0.08),
        ),
        Padding(
          padding: EdgeInsets.fromLTRB(hPad, widget.topInset, hPad, 40),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 1200),
              child: _reveal(0, 0.5, _GlassCard(
                child: isMobile ? _mobile(context) : _wide(context),
              )),
            ),
          ),
        ),
      ],
    );
  }

  Widget _wide(BuildContext context) {
    final isDesktop = Responsive.isDesktop(context);
    return Padding(
      padding: EdgeInsets.fromLTRB(
        isDesktop ? 56 : 36,
        isDesktop ? 52 : 40,
        isDesktop ? 48 : 32,
        28,
      ),
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(child: _copy(context, compact: !isDesktop)),
              SizedBox(width: isDesktop ? 48 : 28),
              _reveal(0.25, 0.85, _Portrait(width: isDesktop ? 360 : 260)),
            ],
          ),
          const SizedBox(height: 36),
          _reveal(0.5, 1, const _ContactStrip()),
        ],
      ),
    );
  }

  Widget _mobile(BuildContext context) {
    final w = MediaQuery.sizeOf(context).width;
    return Padding(
      padding: const EdgeInsets.fromLTRB(22, 28, 22, 22),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: _reveal(0.2, 0.8, _Portrait(width: (w * 0.62).clamp(200, 280))),
          ),
          const SizedBox(height: 32),
          _copy(context, compact: true, mobile: true),
          const SizedBox(height: 28),
          _reveal(0.5, 1, const _ContactStrip()),
        ],
      ),
    );
  }

  Widget _copy(BuildContext context, {bool compact = false, bool mobile = false}) {
    final nameSize = mobile ? 58.0 : (compact ? 76.0 : 104.0);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _reveal(
          0.05,
          0.5,
          Text(
            I18n.heroHi,
            style: TextStyle(
              fontFamily: I18n.serifFont,
              fontStyle: I18n.serifItalic,
              color: AppColors.accent,
              fontSize: mobile ? 22 : 28,
              height: 1,
            ),
          ),
        ),
        const SizedBox(height: 6),
        _reveal(
          0.1,
          0.55,
          FittedBox(
            fit: BoxFit.scaleDown,
            alignment: AlignmentDirectional.centerStart,
            child: Text(
              I18n.name,
              maxLines: 1,
              style: TextStyle(
                fontFamily: I18n.serifFont,
                color: AppColors.textPrimary,
                fontSize: nameSize,
                height: 1.02,
                letterSpacing: I18n.isAr ? 0 : -1.5,
                fontWeight: I18n.isAr ? FontWeight.w600 : FontWeight.w400,
              ),
            ),
          ),
        ),
        const SizedBox(height: 10),
        _reveal(
          0.15,
          0.6,
          Padding(
            padding: EdgeInsetsDirectional.only(start: mobile ? 0 : 64),
            child: Text(
              I18n.heroLead,
              style: TextStyle(
                fontFamily: I18n.serifFont,
                fontStyle: I18n.serifItalic,
                color: AppColors.textSecondary,
                fontSize: mobile ? 19 : 23,
                height: 1.3,
              ),
            ),
          ),
        ),
        SizedBox(height: mobile ? 28 : 40),
        for (var i = 0; i < I18n.heroThings.length; i++)
          _reveal(
            0.25 + i * 0.08,
            0.7 + i * 0.08,
            Padding(
              padding: const EdgeInsets.only(bottom: 20),
              child: _Thing(
                index: i + 1,
                title: I18n.heroThings[i].$1,
                caption: I18n.heroThings[i].$2,
              ),
            ),
          ),
        SizedBox(height: mobile ? 12 : 20),
        _reveal(
          0.45,
          0.95,
          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: [
              HeroPrimaryButton(
                label: I18n.viewWork,
                icon: Icons.arrow_downward_rounded,
                onTap: widget.onViewWorkTap ?? () {},
              ),
              HeroSecondaryButton(
                label: I18n.downloadCv,
                icon: Icons.file_download_outlined,
                onTap: () => downloadFile(PortfolioData.resumeUrl),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

// ─── Pieces ───────────────────────────────────────────────────────────────────

class _GlassCard extends StatelessWidget {
  final Widget child;
  const _GlassCard({required this.child});

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(Responsive.isMobile(context) ? 24 : 32);
    return Container(
      decoration: BoxDecoration(
        borderRadius: radius,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.5),
            blurRadius: 60,
            offset: const Offset(0, 30),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: radius,
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 24, sigmaY: 24),
          child: DecoratedBox(
            decoration: BoxDecoration(
              borderRadius: radius,
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  const Color(0xFF1B1A1D).withValues(alpha: 0.85),
                  const Color(0xFF111113).withValues(alpha: 0.80),
                ],
              ),
              border: Border.all(color: AppColors.glassBorder),
            ),
            child: child,
          ),
        ),
      ),
    );
  }
}

class _Thing extends StatelessWidget {
  final int index;
  final String title;
  final String caption;

  const _Thing({
    required this.index,
    required this.title,
    required this.caption,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 30,
          child: Text(
            '$index',
            style: TextStyle(
              fontFamily: 'InstrumentSerif',
              fontStyle: FontStyle.italic,
              color: AppColors.accent.withValues(alpha: 0.85),
              fontSize: 24,
              height: 1,
            ),
          ),
        ),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: TextStyle(
                  fontFamily: I18n.textFont,
                  color: AppColors.textPrimary,
                  fontSize: 18,
                  fontWeight: FontWeight.w500,
                  height: 1.3,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                caption,
                style: TextStyle(
                  fontFamily: I18n.textFont,
                  color: AppColors.textMuted,
                  fontSize: 13.5,
                  height: 1.45,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

/// Arch-framed portrait with a ribbon running across its lower edge.
class _Portrait extends StatelessWidget {
  final double width;
  const _Portrait({required this.width});

  @override
  Widget build(BuildContext context) {
    final height = width * 1.25;
    return SizedBox(
      width: width,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(
            height: height,
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                // Offset outline, echoing the arch.
                PositionedDirectional(
                  start: 0.5,
                  end: -0.5,
                  top: -0.5,
                  bottom: 0.5,
                  child: CustomPaint(painter: _ArchOutlinePainter()),
                ),
                Positioned.fill(
                  child: ClipPath(
                    clipper: const _ArchClipper(),
                    child: Stack(
                      fit: StackFit.expand,
                      children: [
                        Image.asset(
                          'assets/images/me_portrait.jpg',
                          fit: BoxFit.cover,
                          alignment: Alignment.topCenter,
                          filterQuality: FilterQuality.medium,
                        ),
                        // Ground the bottom so the ribbon reads.
                        const DecoratedBox(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              stops: [0.6, 1],
                              colors: [Colors.transparent, Color(0xCC0C0C0E)],
                            ),
                          ),
                        ),
                        Positioned(
                          left: 0,
                          right: 0,
                          bottom: 22,
                          child: Container(
                            padding: const EdgeInsets.symmetric(vertical: 8),
                            decoration: BoxDecoration(
                              color: AppColors.background.withValues(alpha: 0.55),
                              border: Border.symmetric(
                                horizontal: BorderSide(
                                  color: AppColors.accent.withValues(alpha: 0.35),
                                ),
                              ),
                            ),
                            child: Marquee(
                              text: I18n.photoRibbon,
                              speed: 36,
                              style: TextStyle(
                                fontFamily: I18n.serifFont,
                                fontStyle: I18n.serifItalic,
                                color: AppColors.accentLight,
                                fontSize: 20,
                                height: 1.1,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            alignment: WrapAlignment.center,
            children: [
              _Pill(
                leading: Container(
                  width: 7,
                  height: 7,
                  decoration: BoxDecoration(
                    color: AppColors.live,
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.live.withValues(alpha: 0.6),
                        blurRadius: 6,
                      ),
                    ],
                  ),
                ),
                label: I18n.openToRemote,
              ),
              _Pill(
                leading: const Icon(Icons.location_on_outlined,
                    size: 13, color: AppColors.textSecondary),
                label: I18n.basedIn,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _Pill extends StatelessWidget {
  final Widget leading;
  final String label;
  const _Pill({required this.leading, required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.04),
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: AppColors.glassBorder),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          leading,
          const SizedBox(width: 7),
          Text(
            label,
            style: TextStyle(
              fontFamily: I18n.textFont,
              color: AppColors.textSecondary,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }
}

Path _archPath(Size s) {
  final r = s.width / 2;
  return Path()
    ..moveTo(0, s.height)
    ..lineTo(0, r)
    ..arcToPoint(Offset(s.width, r), radius: Radius.circular(r))
    ..lineTo(s.width, s.height)
    ..close();
}

class _ArchClipper extends CustomClipper<Path> {
  const _ArchClipper();
  @override
  Path getClip(Size size) => _archPath(size);
  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) => false;
}

class _ArchOutlinePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawPath(
      _archPath(size),
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1
        ..color = AppColors.accent.withValues(alpha: 0.35),
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

/// "Email — …   LinkedIn — …" row along the bottom of the hero card.
class _ContactStrip extends StatelessWidget {
  const _ContactStrip();

  @override
  Widget build(BuildContext context) {
    final items = <(String, String, VoidCallback)>[
      (
        I18n.emailLabel,
        PortfolioData.email.toLowerCase(),
        () => launchEmail(PortfolioData.email),
      ),
      ('LinkedIn', 'mariam-elmogy', () => launchLink(PortfolioData.linkedinUrl)),
      ('GitHub', 'MariamElmogy', () => launchLink(PortfolioData.githubUrl)),
      (I18n.resume, 'PDF ↓', () => downloadFile(PortfolioData.resumeUrl)),
    ];
    return Column(
      children: [
        Container(height: 1, color: AppColors.glassBorder),
        const SizedBox(height: 20),
        Wrap(
          alignment: Responsive.isMobile(context)
              ? WrapAlignment.start
              : WrapAlignment.spaceBetween,
          spacing: 28,
          runSpacing: 12,
          children: [
            for (final item in items)
              _StripLink(label: item.$1, value: item.$2, onTap: item.$3),
          ],
        ),
      ],
    );
  }
}

class _StripLink extends StatefulWidget {
  final String label;
  final String value;
  final VoidCallback onTap;
  const _StripLink({
    required this.label,
    required this.value,
    required this.onTap,
  });

  @override
  State<_StripLink> createState() => _StripLinkState();
}

class _StripLinkState extends State<_StripLink> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final valueColor = _hovered ? AppColors.accent : AppColors.textSecondary;
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: GestureDetector(
        onTap: widget.onTap,
        behavior: HitTestBehavior.opaque,
        child: Text.rich(
          TextSpan(
            style: TextStyle(fontFamily: I18n.textFont, fontSize: 12.5),
            children: [
              TextSpan(
                text: '${widget.label} — ',
                style: const TextStyle(color: AppColors.textMuted),
              ),
              TextSpan(
                // Keep Latin handles readable inside Arabic text.
                text: '\u2066${widget.value}\u2069',
                style: TextStyle(
                  color: valueColor,
                  decoration: TextDecoration.underline,
                  decorationColor: valueColor.withValues(alpha: 0.4),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
