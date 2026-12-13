import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/empty_state.dart';
import '../../../core/widgets/page_scaffold.dart';
import '../../../l10n/gen/app_localizations.dart';

class BudgetScreen extends StatelessWidget {
  const BudgetScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return PageScaffold(
      title: l10n.budgetTitle,
      children: [
        EmptyState(icon: Icons.pie_chart_outline, message: l10n.budgetEmpty),
      ],
    );
  }
}
