import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../data/portfolio_data.dart';
import '../theme/app_theme.dart';
import '../utils/responsive.dart';
import '../utils/url_launcher_helper.dart';
import '../i18n/i18n.dart';
import 'brand_icons.dart';

// Soft per-project tints, picked by position so neighbouring tiles differ.
const _tints = <Color>[
  Color(0xFFF3A86B), // apricot
  Color(0xFF6FC3B2), // teal
  Color(0xFFE88BA0), // rose
  Color(0xFF9D8CF0), // violet
  Color(0xFFE5C07B), // gold
  Color(0xFF7DB7F0), // sky
  Color(0xFFB4D67A), // lime
];

Color projectTint(int index) => _tints[index % _tints.length];

String _number(int index) => (index + 1).toString().padLeft(2, '0');

// ─── Featured project (full width) ────────────────────────────────────────────

/// The first project, shown large: an info panel beside a screenshot stage.
class FeaturedProject extends StatefulWidget {
  final Project project;
  final int index;
  final int total;

  const FeaturedProject({
    super.key,
    required this.project,
    required this.index,
    required this.total,
  });

  @override
  State<FeaturedProject> createState() => _FeaturedProjectState();
}

class _FeaturedProjectState extends State<FeaturedProject> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final p = widget.project;
    final tint = projectTint(widget.index);
    final wide = Responsive.isDesktop(context);
    final isMobile = Responsive.isMobile(context);

    final info = Padding(
      padding: EdgeInsets.all(isMobile ? 24 : 40),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              Text(
                '\u2066${_number(widget.index)} / ${_number(widget.total - 1)}\u2069',
                style: TextStyle(
                  fontFamily: 'InstrumentSerif',
                  fontStyle: FontStyle.italic,
                  color: tint,
                  fontSize: 18,
                ),
              ),
              const SizedBox(width: 12),
              _StatusPill(status: p.status),
            ],
          ),
          const SizedBox(height: 20),
          _TitleWithIcon(project: p, fontSize: isMobile ? 32 : 42, serif: true),
          const SizedBox(height: 16),
          Text(
            p.description,
            style: TextStyle(
              fontFamily: I18n.textFont,
              color: AppColors.textSecondary,
              fontSize: 15,
              height: 1.65,
            ),
          ),
          const SizedBox(height: 24),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [for (final t in p.techTags) _TagChip(label: t)],
          ),
          if (p.hasLinks) ...[const SizedBox(height: 26), _LinkRow(project: p)],
        ],
      ),
    );

    final stage = _Stage(
      project: p,
      tint: tint,
      hovered: _hovered,
      height: isMobile ? 300 : 440,
      radius: 0,
    );

    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(28),
          border: Border.all(
            color: _hovered
                ? tint.withValues(alpha: 0.35)
                : AppColors.glassBorder,
          ),
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              const Color(0xFF19181B).withValues(alpha: 0.92),
              const Color(0xFF111113).withValues(alpha: 0.92),
            ],
          ),
          boxShadow: [
            BoxShadow(
              color: tint.withValues(alpha: _hovered ? 0.12 : 0.04),
              blurRadius: 50,
              offset: const Offset(0, 20),
            ),
          ],
        ),
        clipBehavior: Clip.antiAlias,
        child: wide
            ? IntrinsicHeight(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Expanded(flex: 5, child: info),
                    Expanded(flex: 6, child: stage),
                  ],
                ),
              )
            : Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [stage, info],
              ),
      ),
    );
  }
}

// ─── Grid tile ────────────────────────────────────────────────────────────────

/// A large image tile with the caption underneath: title on one side,
/// description on the other.
class ProjectTile extends StatefulWidget {
  final Project project;
  final int index;
  final double stageHeight;

  const ProjectTile({
    super.key,
    required this.project,
    required this.index,
    this.stageHeight = 340,
  });

  @override
  State<ProjectTile> createState() => _ProjectTileState();
}

class _ProjectTileState extends State<ProjectTile> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final p = widget.project;
    final tint = projectTint(widget.index);
    final isMobile = Responsive.isMobile(context);

    final titleBlock = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          _number(widget.index),
          style: TextStyle(
            fontFamily: 'InstrumentSerif',
            fontStyle: FontStyle.italic,
            color: tint,
            fontSize: 16,
            height: 1,
          ),
        ),
        const SizedBox(height: 8),
        _TitleWithIcon(project: p, fontSize: 18),
        const SizedBox(height: 6),
        Text(
          p.techTags.take(3).join('  ·  '),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            fontFamily: I18n.textFont,
            color: AppColors.textMuted,
            fontSize: 12,
            height: 1.5,
          ),
        ),
      ],
    );

    final descBlock = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          p.description,
          style: TextStyle(
            fontFamily: I18n.textFont,
            color: AppColors.textSecondary,
            fontSize: 13.5,
            height: 1.6,
          ),
        ),
        if (p.hasLinks) ...[
          const SizedBox(height: 12),
          _LinkRow(project: p, compact: true),
        ],
      ],
    );

    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: GestureDetector(
        // Touch screens have no hover: a tap fans the screenshots out.
        onTap: () => setState(() => _hovered = !_hovered),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(24),
                border: Border.all(
                  color: _hovered
                      ? tint.withValues(alpha: 0.4)
                      : AppColors.glassBorder,
                ),
                boxShadow: [
                  BoxShadow(
                    color: tint.withValues(alpha: _hovered ? 0.14 : 0),
                    blurRadius: 40,
                    offset: const Offset(0, 16),
                  ),
                ],
              ),
              child: _Stage(
                project: p,
                tint: tint,
                hovered: _hovered,
                height: widget.stageHeight,
                radius: 23,
                showCorner: true,
              ),
            ),
            const SizedBox(height: 18),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4),
              child: LayoutBuilder(
                builder: (context, c) => isMobile || c.maxWidth < 520
                    ? Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          titleBlock,
                          const SizedBox(height: 12),
                          descBlock,
                        ],
                      )
                    : Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(flex: 4, child: titleBlock),
                          const SizedBox(width: 24),
                          Expanded(flex: 6, child: descBlock),
                        ],
                      ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ─── Stage: tinted backdrop + fanned phone screenshots ──────────────────────

class _Stage extends StatelessWidget {
  final Project project;
  final Color tint;
  final bool hovered;
  final double height;
  final double radius;
  final bool showCorner;

  const _Stage({
    required this.project,
    required this.tint,
    required this.hovered,
    required this.height,
    required this.radius,
    this.showCorner = false,
  });

  String? get _primaryLink =>
      project.appStoreUrl ??
      project.playStoreUrl ??
      project.websiteUrl ??
      project.githubUrl;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(radius),
      child: SizedBox(
        height: height,
        child: Stack(
          fit: StackFit.expand,
          children: [
            DecoratedBox(
              decoration: BoxDecoration(
                gradient: RadialGradient(
                  center: const Alignment(0, -0.3),
                  radius: 1.0,
                  colors: [
                    tint.withValues(alpha: 0.30),
                    tint.withValues(alpha: 0.06),
                    const Color(0xFF111113),
                  ],
                  stops: const [0, 0.55, 1],
                ),
              ),
            ),
            CustomPaint(painter: _DotGridPainter(tint.withValues(alpha: 0.10))),
            if (project.screenshotUrls.isNotEmpty)
              _PhoneFan(
                urls: project.screenshotUrls,
                stageHeight: height,
                spread: hovered,
              )
            else
              Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.phone_android_rounded,
                      size: 34,
                      color: tint.withValues(alpha: 0.6),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      I18n.screenshotSoon,
                      style: TextStyle(
                        fontFamily: I18n.textFont,
                        color: AppColors.textMuted,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
            // Darken the floor so the phones feel grounded.
            const DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  stops: [0.7, 1],
                  colors: [Colors.transparent, Color(0x99000000)],
                ),
              ),
            ),
            if (showCorner)
              PositionedDirectional(
                top: 16,
                start: 16,
                child: _StatusPill(status: project.status, glass: true),
              ),
            if (showCorner && _primaryLink != null)
              PositionedDirectional(
                top: 14,
                end: 14,
                child: _ArrowButton(
                  url: _primaryLink!,
                  tint: tint,
                  active: hovered,
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _PhoneFan extends StatelessWidget {
  final List<String> urls;
  final double stageHeight;
  final bool spread;

  const _PhoneFan({
    required this.urls,
    required this.stageHeight,
    required this.spread,
  });

  @override
  Widget build(BuildContext context) {
    final centerH = stageHeight * 0.74;
    final sideH = stageHeight * 0.64;
    final centerW = centerH * (392 / 696);
    final center = urls.length >= 2 ? urls[1] : urls[0];
    final left = urls.length >= 2 ? urls[0] : null;
    final right = urls.length >= 3 ? urls[2] : null;

    return TweenAnimationBuilder<double>(
      tween: Tween(end: spread ? 1 : 0),
      duration: const Duration(milliseconds: 420),
      curve: Curves.easeOutCubic,
      builder: (context, t, _) {
        final offset = centerW * (0.72 + 0.20 * t);
        final angle = (6 + 4 * t) * math.pi / 180;
        final lift = -10.0 * t;
        Widget side(String url, double dir) => Transform.translate(
          offset: Offset(offset * dir, stageHeight * 0.06 - lift * 0.3),
          child: Transform.rotate(
            angle: angle * dir,
            child: _Phone(url: url, height: sideH, dim: 0.25 - 0.15 * t),
          ),
        );
        return Stack(
          alignment: Alignment.center,
          children: [
            if (left != null) side(left, -1),
            if (right != null) side(right, 1),
            Transform.translate(
              offset: Offset(0, stageHeight * 0.04 + lift),
              child: _Phone(url: center, height: centerH, dim: 0),
            ),
          ],
        );
      },
    );
  }
}

class _Phone extends StatelessWidget {
  final String url;
  final double height;
  final double dim;

  const _Phone({required this.url, required this.height, required this.dim});

  @override
  Widget build(BuildContext context) {
    final width = height * (392 / 696);
    final r = width * 0.13;
    final image = url.startsWith('assets/')
        ? Image.asset(
            url,
            fit: BoxFit.cover,
            errorBuilder: (_, e, s) => const SizedBox.shrink(),
          )
        : Image.network(
            url,
            fit: BoxFit.cover,
            loadingBuilder: (_, child, progress) =>
                progress == null ? child : const SizedBox.shrink(),
            errorBuilder: (_, e, s) => const SizedBox.shrink(),
          );
    return Container(
      width: width,
      height: height,
      padding: const EdgeInsets.all(3),
      decoration: BoxDecoration(
        color: const Color(0xFF0A0A0B),
        borderRadius: BorderRadius.circular(r + 3),
        border: Border.all(color: Colors.white.withValues(alpha: 0.10)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.30),
            blurRadius: 18,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(r),
        child: Stack(
          fit: StackFit.expand,
          children: [
            ColoredBox(color: AppColors.card, child: image),
            if (dim > 0) ColoredBox(color: Colors.black.withValues(alpha: dim)),
          ],
        ),
      ),
    );
  }
}

// ─── Small pieces ─────────────────────────────────────────────────────────────

class _TitleWithIcon extends StatelessWidget {
  final Project project;
  final double fontSize;
  final bool serif;

  const _TitleWithIcon({
    required this.project,
    required this.fontSize,
    this.serif = false,
  });

  @override
  Widget build(BuildContext context) {
    final title = Text(
      project.title,
      style: serif
          ? TextStyle(
              fontFamily: I18n.serifFont,
              color: AppColors.textPrimary,
              fontSize: fontSize,
              height: 1.1,
              letterSpacing: I18n.isAr ? 0 : -0.5,
              fontWeight: I18n.isAr ? FontWeight.w600 : FontWeight.w400,
            )
          : TextStyle(
              fontFamily: I18n.textFont,
              color: AppColors.textPrimary,
              fontSize: fontSize,
              fontWeight: FontWeight.w500,
              height: 1.3,
            ),
    );
    final icon = project.imageUrl;
    if (icon == null) return title;
    final size = serif ? 44.0 : 26.0;
    return Row(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(size * 0.24),
          child: Image.network(
            icon,
            width: size,
            height: size,
            fit: BoxFit.cover,
            errorBuilder: (_, e, s) => const SizedBox.shrink(),
          ),
        ),
        SizedBox(width: serif ? 14 : 10),
        Flexible(child: title),
      ],
    );
  }
}

class _StatusPill extends StatelessWidget {
  final ProjectStatus status;
  final bool glass;

  const _StatusPill({required this.status, this.glass = false});

  Color get _color => switch (status) {
    ProjectStatus.live => AppColors.live,
    ProjectStatus.production => AppColors.production,
    ProjectStatus.freelance => AppColors.freelance,
    ProjectStatus.openSource => AppColors.openSource,
    ProjectStatus.testing => AppColors.cyan,
  };

  String get _label => switch (status) {
    ProjectStatus.live => I18n.statusLive,
    ProjectStatus.production => I18n.statusProduction,
    ProjectStatus.freelance => I18n.statusFreelance,
    ProjectStatus.openSource => I18n.statusOpenSource,
    ProjectStatus.testing => I18n.statusTesting,
  };

  @override
  Widget build(BuildContext context) {
    final c = _color;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: glass
            ? Colors.black.withValues(alpha: 0.45)
            : Colors.white.withValues(alpha: 0.04),
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: Colors.white.withValues(alpha: 0.12)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 6,
            height: 6,
            decoration: BoxDecoration(
              color: c,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(color: c.withValues(alpha: 0.7), blurRadius: 6),
              ],
            ),
          ),
          const SizedBox(width: 7),
          Text(
            _label,
            style: TextStyle(
              fontFamily: I18n.textFont,
              color: AppColors.textPrimary.withValues(alpha: 0.9),
              fontSize: 11.5,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}

class _ArrowButton extends StatefulWidget {
  final String url;
  final Color tint;
  final bool active;

  const _ArrowButton({
    required this.url,
    required this.tint,
    required this.active,
  });

  @override
  State<_ArrowButton> createState() => _ArrowButtonState();
}

class _ArrowButtonState extends State<_ArrowButton> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final on = widget.active || _hovered;
    return Tooltip(
      message: I18n.viewProject,
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        onEnter: (_) => setState(() => _hovered = true),
        onExit: (_) => setState(() => _hovered = false),
        child: GestureDetector(
          onTap: () => launchLink(widget.url),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 250),
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: on ? widget.tint : Colors.black.withValues(alpha: 0.45),
              border: Border.all(
                color: on ? widget.tint : Colors.white.withValues(alpha: 0.15),
              ),
            ),
            child: AnimatedScale(
              scale: _hovered ? 1.1 : 1,
              duration: const Duration(milliseconds: 200),
              child: Icon(
                Directionality.of(context) == TextDirection.rtl
                    ? Icons.north_west_rounded
                    : Icons.north_east_rounded,
                size: 17,
                color: on ? AppColors.onAccent : AppColors.textPrimary,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _TagChip extends StatelessWidget {
  final String label;
  const _TagChip({required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 5),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.04),
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: AppColors.glassBorder),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontFamily: I18n.textFont,
          color: AppColors.textSecondary,
          fontSize: 12,
        ),
      ),
    );
  }
}

/// Either a Font Awesome glyph or one of the bundled brand glyphs.
///
/// The release web build's icon tree-shaker drops the App Store and Google Play
/// glyphs from the Font Awesome brands font (only the GitHub one survives), so
/// those two come from the three-glyph BrandIcons font instead.
class _LinkIcon {
  final FaIconData? fa;
  final BrandIcon? brand;

  const _LinkIcon.fa(FaIconData this.fa) : brand = null;
  const _LinkIcon.brand(BrandIcon this.brand) : fa = null;
}

class _LinkGlyph extends StatelessWidget {
  final _LinkIcon icon;
  final double size;
  final Color color;

  const _LinkGlyph(this.icon, {super.key, required this.size, required this.color});

  @override
  Widget build(BuildContext context) {
    final brand = icon.brand;
    if (brand != null) {
      return BrandGlyph(brand, size: size, color: color);
    }
    return FaIcon(icon.fa!, size: size, color: color);
  }
}

/// Store / source / website links as small underlined text links.
class _LinkRow extends StatelessWidget {
  final Project project;
  final bool compact;
  const _LinkRow({required this.project, this.compact = false});

  @override
  Widget build(BuildContext context) {
    final links = <(String, _LinkIcon?, String)>[
      if (project.appStoreUrl != null)
        (I18n.appStore, const _LinkIcon.brand(BrandIcon.apple), project.appStoreUrl!),
      if (project.playStoreUrl != null)
        (I18n.googlePlay, const _LinkIcon.brand(BrandIcon.googlePlay), project.playStoreUrl!),
      if (project.githubUrl != null)
        (I18n.viewSource, const _LinkIcon.fa(FontAwesomeIcons.github), project.githubUrl!),
      if (project.websiteUrl != null)
        (I18n.viewProject, null, project.websiteUrl!),
    ];
    return Wrap(
      spacing: compact ? 18 : 12,
      runSpacing: 10,
      children: [
        for (final l in links)
          compact
              ? _TextLink(label: l.$1, icon: l.$2, url: l.$3)
              : _PillLink(label: l.$1, icon: l.$2, url: l.$3),
      ],
    );
  }
}

class _TextLink extends StatefulWidget {
  final String label;
  final _LinkIcon? icon;
  final String url;
  const _TextLink({required this.label, this.icon, required this.url});

  @override
  State<_TextLink> createState() => _TextLinkState();
}

class _TextLinkState extends State<_TextLink> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final c = _hovered ? AppColors.accent : AppColors.textPrimary;
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: GestureDetector(
        onTap: () => launchLink(widget.url),
        behavior: HitTestBehavior.opaque,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (widget.icon != null) ...[
              _LinkGlyph(widget.icon!, size: 12, color: c),
              const SizedBox(width: 6),
            ],
            Text(
              widget.label,
              style: TextStyle(
                fontFamily: I18n.textFont,
                color: c,
                fontSize: 12.5,
                fontWeight: FontWeight.w500,
                decoration: TextDecoration.underline,
                decorationColor: c.withValues(alpha: 0.4),
              ),
            ),
            const SizedBox(width: 3),
            Icon(Icons.arrow_outward_rounded, size: 13, color: c),
          ],
        ),
      ),
    );
  }
}

class _PillLink extends StatefulWidget {
  final String label;
  final _LinkIcon? icon;
  final String url;
  const _PillLink({required this.label, this.icon, required this.url});

  @override
  State<_PillLink> createState() => _PillLinkState();
}

class _PillLinkState extends State<_PillLink> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: GestureDetector(
        onTap: () => launchLink(widget.url),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 11),
          decoration: BoxDecoration(
            color: _hovered ? AppColors.accentLight : AppColors.accent,
            borderRadius: BorderRadius.circular(999),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (widget.icon != null) ...[
                _LinkGlyph(widget.icon!, size: 14, color: AppColors.onAccent),
                const SizedBox(width: 8),
              ],
              Text(
                widget.label,
                style: TextStyle(
                  fontFamily: I18n.textFont,
                  color: AppColors.onAccent,
                  fontSize: 13.5,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(width: 6),
              const Icon(
                Icons.arrow_outward_rounded,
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

class _DotGridPainter extends CustomPainter {
  final Color color;
  const _DotGridPainter(this.color);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = color;
    const spacing = 20.0;
    for (double x = spacing / 2; x < size.width; x += spacing) {
      for (double y = spacing / 2; y < size.height; y += spacing) {
        canvas.drawCircle(Offset(x, y), 1.1, paint);
      }
    }
  }

  @override
  bool shouldRepaint(_DotGridPainter old) => old.color != color;
}
