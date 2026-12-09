import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../data/portfolio_data.dart';
import '../theme/app_theme.dart';
import '../widgets/contact_widgets.dart';
import '../widgets/content_container.dart';
import '../widgets/section_title.dart';
import '../i18n/i18n.dart';

class ContactSection extends StatelessWidget {
  const ContactSection({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      decoration: BoxDecoration(
        gradient: RadialGradient(
          center: Alignment.bottomCenter,
          radius: 1.1,
          colors: [
            AppColors.accent.withValues(alpha: 0.10),
            AppColors.accent.withValues(alpha: 0),
          ],
        ),
        border: const Border(
          top: BorderSide(color: AppColors.border, width: 0.5),
        ),
      ),
      child: ContentContainer(
        bottomPadding: 60,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Heading
            SectionTitle(
              eyebrow: I18n.contactEyebrow,
              prefix: I18n.contactPrefix,
              highlight: I18n.contactHighlight,
              subtitle: I18n.contactSubtitle,
              centered: true,
            ),

            // Contact cards
            Wrap(
              spacing: 20,
              runSpacing: 16,
              alignment: WrapAlignment.center,
              children: const [
                ContactEmailButton(),
                ContactWhatsAppButton(),
              ],
            ),

            const SizedBox(height: 32),

            // Social links
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ContactSocialButton(
                  icon: FontAwesomeIcons.github,
                  url: PortfolioData.githubUrl,
                  tooltip: 'GitHub',
                ),
                const SizedBox(width: 16),
                ContactSocialButton(
                  icon: FontAwesomeIcons.linkedin,
                  url: PortfolioData.linkedinUrl,
                  tooltip: 'LinkedIn',
                ),
                const SizedBox(width: 16),
                ContactSocialButton(
                  icon: Icons.email_outlined,
                  url: 'mailto:${PortfolioData.email}',
                  tooltip: 'Email',
                  isMaterial: true,
                ),
                if (PortfolioData.resumeUrl.isNotEmpty) ...[
                  const SizedBox(width: 16),
                  ContactSocialButton(
                    icon: Icons.description_outlined,
                    url: PortfolioData.resumeUrl,
                    tooltip: 'Resume',
                    isMaterial: true,
                    isDownload: false,
                  ),
                ],
              ],
            ),

            const SizedBox(height: 56),

            // Divider
            Container(height: 0.5, color: AppColors.border),
            const SizedBox(height: 28),

            // Footer row
            Wrap(
              spacing: 24,
              runSpacing: 8,
              alignment: WrapAlignment.center,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                Text(
                  I18n.footerCopy,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: AppColors.textSecondary.withValues(alpha: 0.7),
                  ),
                ),
                Container(
                  width: 4,
                  height: 4,
                  decoration: BoxDecoration(
                    color: AppColors.textSecondary.withValues(alpha: 0.3),
                    shape: BoxShape.circle,
                  ),
                ),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      I18n.footerBuilt,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: AppColors.textSecondary.withValues(alpha: 0.7),
                      ),
                    ),
                    Text(
                      'Flutter',
                      style: TextStyle(fontFamily: I18n.textFont,
                        color: AppColors.accent.withValues(alpha: 0.9),
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
