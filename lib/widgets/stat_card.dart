import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class StatCard extends StatelessWidget {
  final String value;
  final String label;

  const StatCard({super.key, required this.value, required this.label});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        // On narrow screens the value and label sit side by side in a card
        // that is too narrow for the label, which breaks words mid-letter.
        final stacked = constraints.maxWidth < 220;

        final valueText = Text(
          value,
          style: TextStyle(
            // Digits always in the serif, even in Arabic.
            fontFamily: 'InstrumentSerif',
            fontStyle: FontStyle.italic,
            color: AppColors.accent,
            fontSize: 52,
            height: 1,
          ),
        );

        final labelText = Text(
          label,
          softWrap: true,
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                color: AppColors.textSecondary,
                fontWeight: FontWeight.w500,
                fontSize: stacked ? 15 : null,
              ),
        );

        return Container(
          padding: EdgeInsets.symmetric(
            horizontal: stacked ? 16 : 24,
            vertical: stacked ? 16 : 20,
          ),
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
          child: stacked
              ? Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    valueText,
                    const SizedBox(height: 6),
                    labelText,
                  ],
                )
              : Row(
                  children: [
                    valueText,
                    const SizedBox(width: 12),
                    Flexible(child: labelText),
                  ],
                ),
        );
      },
    );
  }
}
