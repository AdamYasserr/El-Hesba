import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/money_format.dart';
import '../../../core/widgets/empty_state.dart';
import '../../../core/widgets/hero_card.dart';
import '../../../core/widgets/page_scaffold.dart';
import '../../../l10n/gen/app_localizations.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return PageScaffold(
      title: l10n.homeTitle,
      children: [
        HeroCard(
          label: l10n.homeSurplusLabel,
          value: formatMinorUnits(0),
          unit: l10n.currencyEgp,
        ),
        const SizedBox(height: AppSpacing.md),
        EmptyState(icon: Icons.receipt_long_outlined, message: l10n.homeEmpty),
      ],
    );
  }
}
