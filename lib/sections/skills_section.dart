import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/content_container.dart';
import '../widgets/section_title.dart';
import '../widgets/skill_widgets.dart';
import '../i18n/i18n.dart';

class SkillsSection extends StatelessWidget {
  const SkillsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.background,
      child: ContentContainer(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SectionTitle(
              eyebrow: I18n.skillsEyebrow,
              prefix: I18n.skillsPrefix,
              highlight: I18n.skillsHighlight,
              subtitle: I18n.skillsSubtitle,
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                for (var i = 0; i < I18n.skillGroups.length; i++) ...[
                  SkillRow(group: I18n.skillGroups[i]),
                  if (i < I18n.skillGroups.length - 1)
                    const Padding(
                      padding: EdgeInsets.symmetric(vertical: 28),
                      child: Divider(color: AppColors.border, height: 1),
                    ),
                ],
              ],
            ),
          ],
        ),
      ),
    );
  }
}
