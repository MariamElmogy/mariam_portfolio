import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../utils/responsive.dart';
import '../i18n/i18n.dart';

/// Editorial section heading: a small outlined pill, then a large serif
/// title whose key word is set in italic accent.
class SectionTitle extends StatelessWidget {
  final String eyebrow;
  final String prefix;
  final String highlight;
  final String? subtitle;
  final bool centered;

  const SectionTitle({
    super.key,
    required this.eyebrow,
    this.prefix = '',
    required this.highlight,
    this.subtitle,
    this.centered = false,
  });

  @override
  Widget build(BuildContext context) {
    final isMobile = Responsive.isMobile(context);
    final align =
        centered ? CrossAxisAlignment.center : CrossAxisAlignment.start;
    final textAlign = centered ? TextAlign.center : TextAlign.start;

    return SizedBox(
      width: double.infinity,
      child: Column(
        crossAxisAlignment: align,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(999),
              border: Border.all(color: AppColors.glassBorder),
              color: Colors.white.withValues(alpha: 0.03),
            ),
            child: Text(
              eyebrow,
              style: TextStyle(
                fontFamily: I18n.textFont,
                color: AppColors.textSecondary,
                fontSize: 12,
                fontWeight: FontWeight.w500,
                letterSpacing: 0.3,
              ),
            ),
          ),
          const SizedBox(height: 18),
          RichText(
            textAlign: textAlign,
            text: TextSpan(
              style: TextStyle(
                fontFamily: I18n.serifFont,
                color: AppColors.textPrimary,
                fontSize: isMobile ? 44 : 64,
                height: 1.05,
                letterSpacing: I18n.isAr ? 0 : -1,
                fontWeight: I18n.isAr ? FontWeight.w600 : FontWeight.w400,
              ),
              children: [
                if (prefix.isNotEmpty) TextSpan(text: '$prefix '),
                TextSpan(
                  text: highlight,
                  style: TextStyle(
                    color: AppColors.accent,
                    fontStyle: I18n.serifItalic,
                  ),
                ),
              ],
            ),
          ),
          if (subtitle != null) ...[
            const SizedBox(height: 14),
            ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 560),
              child: Text(
                subtitle!,
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      color: AppColors.textSecondary,
                    ),
                textAlign: textAlign,
              ),
            ),
          ],
          SizedBox(height: isMobile ? 40 : 56),
        ],
      ),
    );
  }
}
