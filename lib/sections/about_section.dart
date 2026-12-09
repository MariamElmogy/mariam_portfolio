import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../utils/responsive.dart';
import '../widgets/content_container.dart';
import '../widgets/section_title.dart';
import '../widgets/stat_card.dart';
import 'hero_section.dart';
import '../i18n/i18n.dart';

/// A large serif statement on one side, the story and numbers on the other.
class AboutSection extends StatelessWidget {
  const AboutSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = Responsive.isMobile(context);

    final statement = Text(
      I18n.aboutSubtitle,
      style: TextStyle(
        fontFamily: I18n.serifFont,
        fontStyle: I18n.serifItalic,
        color: AppColors.textPrimary,
        fontSize: isMobile ? 30 : 40,
        height: 1.2,
      ),
    );

    final stats = Row(
      children: [
        Expanded(child: StatCard(value: '3+', label: I18n.yearsExperience)),
        const SizedBox(width: 16),
        Expanded(child: StatCard(value: '6', label: I18n.projectsOwned)),
      ],
    );

    final story = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(I18n.aboutBody1, style: Theme.of(context).textTheme.bodyLarge),
        const SizedBox(height: 16),
        Text(I18n.aboutBody2, style: Theme.of(context).textTheme.bodyLarge),
      ],
    );

    return SizedBox(
      width: double.infinity,
      child: ContentContainer(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SectionTitle(
              eyebrow: I18n.aboutEyebrow,
              prefix: I18n.aboutPrefix,
              highlight: I18n.aboutHighlight,
            ),
            if (isMobile) ...[
              Center(child: PortraitCard(width: 240, showRibbon: false)),
              const SizedBox(height: 28),
              statement,
              const SizedBox(height: 28),
              story,
              const SizedBox(height: 28),
              stats,
            ] else
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    flex: 6,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        statement,
                        const SizedBox(height: 28),
                        story,
                        const SizedBox(height: 36),
                        stats,
                      ],
                    ),
                  ),
                  const SizedBox(width: 48),
                  Expanded(
                    flex: 5,
                    child: PortraitCard(width: 320, showRibbon: false),
                  ),
                ],
              ),
          ],
        ),
      ),
    );
  }
}
