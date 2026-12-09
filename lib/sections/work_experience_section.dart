import 'package:flutter/material.dart';
import '../data/portfolio_data.dart';
import '../theme/app_theme.dart';
import '../utils/responsive.dart';
import '../widgets/content_container.dart';
import '../widgets/experience_card.dart';
import '../widgets/section_title.dart';
import '../i18n/i18n.dart';

class WorkExperienceSection extends StatelessWidget {
  const WorkExperienceSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = Responsive.isMobile(context);

    return SizedBox(
      width: double.infinity,
      child: ContentContainer(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SectionTitle(
              eyebrow: I18n.careerEyebrow,
              prefix: I18n.careerPrefix,
              highlight: I18n.careerHighlight,
              subtitle: I18n.careerSubtitle,
            ),
            isMobile
                ? _buildMobileLayout(context)
                : _buildDesktopLayout(context),
          ],
        ),
      ),
    );
  }

  Widget _buildDesktopLayout(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          flex: 3,
          child: _ExperienceColumn(),
        ),
        const SizedBox(width: 40),
        Expanded(
          flex: 2,
          child: _EducationColumn(),
        ),
      ],
    );
  }

  Widget _buildMobileLayout(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _ExperienceColumn(),
        const SizedBox(height: 40),
        _EducationColumn(),
      ],
    );
  }
}

// ─── Left column: work timeline ───────────────────────────────────────────────

class _ExperienceColumn extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _ColumnHeader(
          icon: Icons.work_outline_rounded,
          label: I18n.workExperience,
          color: AppColors.accent,
        ),
        const SizedBox(height: 20),
        _Timeline(experiences: I18n.experiences),
      ],
    );
  }
}

// ─── Right column: education + certs + awards ──────────────────────────────────

class _EducationColumn extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _ColumnHeader(
          icon: Icons.school_outlined,
          label: I18n.educationLabel,
          color: AppColors.cyan,
        ),
        const SizedBox(height: 20),
        ...I18n.education.map(
          (edu) => Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: AppColors.card,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: AppColors.border),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.04),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Text(
                          edu.degree,
                          style: theme.textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Text(
                        edu.period,
                        style: TextStyle(fontFamily: I18n.textFont,
                          color: AppColors.cyan,
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text(edu.institution, style: theme.textTheme.bodyMedium),
                  if (edu.detail != null) ...[
                    const SizedBox(height: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: AppColors.cyan.withValues(alpha: 0.08),
                        borderRadius: BorderRadius.circular(6),
                        border: Border.all(
                            color: AppColors.cyan.withValues(alpha: 0.2)),
                      ),
                      child: Text(
                        edu.detail!,
                        style: TextStyle(fontFamily: I18n.textFont,
                          color: AppColors.cyan,
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
        const SizedBox(height: 28),
        _ColumnHeader(
          icon: Icons.workspace_premium_outlined,
          label: I18n.certificationsLabel,
          color: AppColors.orange,
        ),
        const SizedBox(height: 16),
        ...I18n.certificationItems.map(
          (cert) => Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              decoration: BoxDecoration(
                color: AppColors.card,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: AppColors.orange.withValues(alpha: 0.2),
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.04),
                    blurRadius: 10,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              child: Row(
                children: [
                  Container(
                    width: 38,
                    height: 38,
                    decoration: BoxDecoration(
                      color: AppColors.orange.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(
                        color: AppColors.orange.withValues(alpha: 0.25),
                      ),
                    ),
                    child: Icon(
                      Icons.workspace_premium_rounded,
                      size: 18,
                      color: AppColors.orange,
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          cert.title,
                          style: TextStyle(fontFamily: I18n.displayFont,
                            color: AppColors.textPrimary,
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 3),
                        Text(
                          '${cert.issuer} · ${cert.year}',
                          style: TextStyle(fontFamily: I18n.textFont,
                            color: AppColors.textSecondary,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 8, vertical: 3),
                    decoration: BoxDecoration(
                      color: AppColors.orange.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      cert.year,
                      style: TextStyle(fontFamily: I18n.textFont,
                        color: AppColors.orange,
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        if (I18n.awards.isNotEmpty) ...[
          const SizedBox(height: 28),
          _ColumnHeader(
            icon: Icons.emoji_events_outlined,
            label: I18n.awardsLabel,
            color: AppColors.freelance,
          ),
          const SizedBox(height: 16),
          ...I18n.awards.map(
            (award) => Container(
              margin: const EdgeInsets.only(bottom: 8),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.card,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: AppColors.border),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(Icons.emoji_events_outlined,
                      size: 18,
                      color: AppColors.freelance.withValues(alpha: 0.7)),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(award,
                        style: Theme.of(context).textTheme.bodyMedium),
                  ),
                ],
              ),
            ),
          ),
        ],
      ],
    );
  }
}

// ─── Shared column header ──────────────────────────────────────────────────────

class _ColumnHeader extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;

  const _ColumnHeader({
    required this.icon,
    required this.label,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 36,
          height: 36,
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: color.withValues(alpha: 0.2)),
          ),
          child: Icon(icon, size: 18, color: color),
        ),
        const SizedBox(width: 12),
        Text(
          label,
          style: TextStyle(fontFamily: I18n.displayFont,
            color: AppColors.textPrimary,
            fontSize: 17,
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    );
  }
}

// ─── Timeline ──────────────────────────────────────────────────────────────────

/// One continuous glowing rail with an icon node per role.
class _Timeline extends StatelessWidget {
  final List<WorkExperience> experiences;

  const _Timeline({required this.experiences});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (var i = 0; i < experiences.length; i++)
          _TimelineEntry(
            experience: experiences[i],
            isFirst: i == 0,
            isLast: i == experiences.length - 1,
          ),
      ],
    );
  }
}

class _TimelineEntry extends StatelessWidget {
  final WorkExperience experience;
  final bool isFirst;
  final bool isLast;

  const _TimelineEntry({
    required this.experience,
    required this.isFirst,
    required this.isLast,
  });

  @override
  Widget build(BuildContext context) {
    final isMobile = Responsive.isMobile(context);
    // Narrower rail on phones leaves more room for the card.
    final railWidth = isMobile ? 28.0 : 40.0;
    final nodeSize = isMobile ? 28.0 : 36.0;
    final gap = isMobile ? 12.0 : 18.0;
    const nodeTop = 14.0;

    // The card alone decides the height; the rail is positioned to fill
    // whatever height that turns out to be. (No IntrinsicHeight: its
    // estimate can come up a few pixels short and overflow the card.)
    return Stack(
      children: [
        Padding(
          padding: EdgeInsetsDirectional.only(
            start: railWidth + gap,
            bottom: isLast ? 0 : 20,
          ),
          child: ExperienceCard(experience: experience),
        ),
        PositionedDirectional(
          start: 0,
          top: 0,
          bottom: 0,
          width: railWidth,
          child: Stack(
            alignment: Alignment.topCenter,
            children: [
              // Rail: from the node above to the node below.
              Positioned(
                top: isFirst ? nodeTop + nodeSize / 2 : 0,
                bottom: isLast ? null : 0,
                height: isLast ? nodeTop + nodeSize / 2 : null,
                child: Container(
                  width: 2,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        AppColors.accent.withValues(alpha: isFirst ? 0.9 : 0.45),
                        AppColors.accent.withValues(alpha: isLast ? 0.45 : 0.25),
                      ],
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.accent.withValues(alpha: 0.35),
                        blurRadius: 8,
                      ),
                    ],
                  ),
                ),
              ),
              Positioned(
                top: nodeTop,
                child: _Node(isCurrent: experience.isCurrent, size: nodeSize),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _Node extends StatelessWidget {
  final bool isCurrent;
  final double size;

  const _Node({required this.isCurrent, required this.size});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: AppColors.background,
        border: Border.all(
          color: AppColors.accent.withValues(alpha: isCurrent ? 0.9 : 0.4),
          width: 1.5,
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.accent.withValues(alpha: isCurrent ? 0.45 : 0.15),
            blurRadius: isCurrent ? 18 : 10,
          ),
        ],
      ),
      child: Icon(
        Icons.work_outline_rounded,
        size: size * 0.44,
        color: isCurrent ? AppColors.accent : AppColors.textSecondary,
      ),
    );
  }
}
