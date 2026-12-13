import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';
import '../theme/app_spacing.dart';

/// Emerald summary card for the headline number on a screen.
///
/// One per screen. The figure is gold; an optional [badge] (e.g. the change
/// against last month) sits next to the label.
class HeroCard extends StatelessWidget {
  const HeroCard({
    super.key,
    required this.label,
    required this.value,
    this.unit,
    this.badge,
    this.footer,
  });

  final String label;
  final String value;
  final String? unit;
  final String? badge;
  final Widget? footer;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
        gradient: const RadialGradient(
          center: AlignmentDirectional.topStart,
          radius: 1.6,
          colors: [AppColors.emeraldRaised, AppColors.emerald],
          stops: [0, 0.62],
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg - 2),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Flexible(
                  child: Text(
                    label,
                    style: text.bodyMedium?.copyWith(
                      color: AppColors.onDarkMuted,
                    ),
                  ),
                ),
                if (badge != null) ...[
                  const SizedBox(width: AppSpacing.sm + 2),
                  DecoratedBox(
                    decoration: BoxDecoration(
                      color: AppColors.goldOnDark,
                      borderRadius: BorderRadius.circular(
                        AppSpacing.radiusPill,
                      ),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 2,
                      ),
                      child: Text(
                        badge!,
                        style: text.labelSmall?.copyWith(
                          color: AppColors.emerald,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                ],
              ],
            ),
            const SizedBox(height: AppSpacing.xs),
            Row(
              crossAxisAlignment: CrossAxisAlignment.baseline,
              textBaseline: TextBaseline.alphabetic,
              children: [
                Flexible(
                  child: Text(
                    value,
                    style: text.displayLarge?.copyWith(
                      color: AppColors.goldOnDark,
                    ),
                  ),
                ),
                if (unit != null) ...[
                  const SizedBox(width: AppSpacing.sm),
                  Text(
                    unit!,
                    style: text.bodyLarge?.copyWith(
                      color: AppColors.onDarkMuted,
                    ),
                  ),
                ],
              ],
            ),
            if (footer != null) ...[
              const SizedBox(height: AppSpacing.md),
              footer!,
            ],
          ],
        ),
      ),
    );
  }
}
