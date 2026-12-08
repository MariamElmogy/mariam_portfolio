import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../data/portfolio_data.dart';
import '../theme/app_theme.dart';
import '../utils/url_launcher_helper.dart';
import 'card_link_button.dart';
import 'project_image_placeholder.dart';
import '../i18n/i18n.dart';

class ProjectCard extends StatefulWidget {
  final Project project;

  const ProjectCard({super.key, required this.project});

  @override
  State<ProjectCard> createState() => _ProjectCardState();
}

class _ProjectCardState extends State<ProjectCard> {
  bool _hovered = false;

  Color get _statusColor => switch (widget.project.status) {
    ProjectStatus.live => AppColors.live,
    ProjectStatus.production => AppColors.production,
    ProjectStatus.freelance => AppColors.freelance,
    ProjectStatus.openSource => AppColors.openSource,
    ProjectStatus.testing => AppColors.cyan,
  };

  String get _statusLabel => switch (widget.project.status) {
    ProjectStatus.live => I18n.statusLive,
    ProjectStatus.production => I18n.statusProduction,
    ProjectStatus.freelance => I18n.statusFreelance,
    ProjectStatus.openSource => I18n.statusOpenSource,
    ProjectStatus.testing => I18n.statusTesting,
  };

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final statusColor = _statusColor;

    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      cursor: SystemMouseCursors.basic,
      child: GestureDetector(
        onTap: () => setState(() => _hovered = !_hovered),
        child: AnimatedScale(
        scale: _hovered ? 1.015 : 1.0,
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeOut,
        child: SizedBox(
          height: 480,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 250),
            clipBehavior: Clip.hardEdge,
            decoration: BoxDecoration(
              color: _hovered ? AppColors.cardHover : AppColors.card,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: _hovered
                    ? AppColors.accent.withValues(alpha: 0.4)
                    : AppColors.border,
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: _hovered ? 0.0 : 0.06),
                  blurRadius: 16,
                  offset: const Offset(0, 4),
                ),
                BoxShadow(
                  color: AppColors.accent.withValues(
                    alpha: _hovered ? 0.12 : 0.0,
                  ),
                  blurRadius: 28,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Fixed 220px image area
                ProjectImagePlaceholder(
                  status: widget.project.status,
                  statusColor: statusColor,
                  imageUrl: widget.project.imageUrl,
                  assetImagePath: widget.project.assetImagePath,
                  screenshotUrls: widget.project.screenshotUrls,
                  hovered: _hovered,
                  appStoreUrl: widget.project.appStoreUrl,
                  playStoreUrl: widget.project.playStoreUrl,
                ),
                // Card body — Expanded fills the remaining 280px
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        // Status badge + store link
                        Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 4,
                              ),
                              decoration: BoxDecoration(
                                color: statusColor.withValues(alpha: 0.12),
                                borderRadius: BorderRadius.circular(20),
                                border: Border.all(
                                  color: statusColor.withValues(alpha: 0.3),
                                ),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Container(
                                    width: 6,
                                    height: 6,
                                    decoration: BoxDecoration(
                                      color: statusColor,
                                      shape: BoxShape.circle,
                                    ),
                                  ),
                                  const SizedBox(width: 6),
                                  Text(
                                    _statusLabel,
                                    style: TextStyle(fontFamily: I18n.textFont,
                                      color: statusColor,
                                      fontSize: 11,
                                      fontWeight: FontWeight.w600,
                                      letterSpacing: 0.3,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const Spacer(),
                            if (widget.project.appStoreUrl != null)
                              _StoreLink(url: widget.project.appStoreUrl!),
                            if (widget.project.playStoreUrl != null)
                              _StoreLink(
                                url: widget.project.playStoreUrl!,
                                label: I18n.googlePlay,
                                icon: FontAwesomeIcons.googlePlay,
                              ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        // Title
                        Text(
                          widget.project.title,
                          style: theme.textTheme.titleLarge,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 8),
                        // Description — capped at 3 lines
                        Text(
                          widget.project.description,
                          style: theme.textTheme.bodyMedium,
                          maxLines: 3,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 16),
                        // Tech tags
                        Wrap(
                          spacing: 6,
                          runSpacing: 6,
                          children: widget.project.techTags
                              .map(
                                (tag) => Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 8,
                                    vertical: 3,
                                  ),
                                  decoration: BoxDecoration(
                                    color: AppColors.accent.withValues(
                                      alpha: 0.08,
                                    ),
                                    borderRadius: BorderRadius.circular(6),
                                    border: Border.all(
                                      color: AppColors.accent.withValues(
                                        alpha: 0.2,
                                      ),
                                    ),
                                  ),
                                  child: Text(
                                    tag,
                                    style: TextStyle(fontFamily: I18n.textFont,
                                      color: AppColors.accent.withValues(
                                        alpha: 0.9,
                                      ),
                                      fontSize: 11,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ),
                              )
                              .toList(),
                        ),
                        // Button row
                        if (widget.project.githubUrl != null ||
                            widget.project.websiteUrl != null) ...[
                          const SizedBox(height: 16),
                          Wrap(
                            spacing: 8,
                            runSpacing: 8,
                            children: [
                              if (widget.project.githubUrl != null)
                                CardLinkButton(
                                  url: widget.project.githubUrl!,
                                  label: I18n.viewSource,
                                ),
                              if (widget.project.websiteUrl != null)
                                CardLinkButton(
                                  url: widget.project.websiteUrl!,
                                  label: I18n.viewProject,
                                ),
                            ],
                          ),
                        ],
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      ),
    );
  }
}

// Compact store link shown next to the status badge, so the live apps are
// always clickable on desktop and on touch screens.
class _StoreLink extends StatefulWidget {
  final String url;
  final String? label;
  final FaIconData icon;

  const _StoreLink({
    required this.url,
    this.label,
    this.icon = FontAwesomeIcons.apple,
  });

  @override
  State<_StoreLink> createState() => _StoreLinkState();
}

class _StoreLinkState extends State<_StoreLink> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final color = _hovered ? AppColors.accent : AppColors.textSecondary;
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: GestureDetector(
        onTap: () => launchLink(widget.url),
        behavior: HitTestBehavior.opaque,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 2, horizontal: 2),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              FaIcon(widget.icon, size: 13, color: color),
              const SizedBox(width: 5),
              Text(
                widget.label ?? I18n.appStore,
                style: TextStyle(
                  fontFamily: I18n.textFont,
                  fontSize: 11.5,
                  fontWeight: FontWeight.w600,
                  color: color,
                  decoration: TextDecoration.underline,
                  decorationColor: color.withValues(alpha: 0.4),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
