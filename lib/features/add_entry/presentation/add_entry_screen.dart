import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_spacing.dart';
import '../../../core/widgets/page_scaffold.dart';
import '../../../l10n/gen/app_localizations.dart';

/// Entry point for logging a transaction. Each source (manual, voice, SMS)
/// maps to `transactions.source` in the database.
class AddEntryScreen extends StatelessWidget {
  const AddEntryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final sources = [
      (Icons.edit_outlined, l10n.addManual),
      (Icons.mic_none_outlined, l10n.addVoice),
      (Icons.sms_outlined, l10n.addSms),
    ];
    return PageScaffold(
      title: l10n.addTitle,
      children: [
        for (final (icon, label) in sources) ...[
          Card(
            child: ListTile(
              leading: Icon(icon),
              title: Text(label),
              subtitle: Text(l10n.addComingSoon),
              enabled: false,
            ),
          ),
          const SizedBox(height: AppSpacing.sm),
        ],
      ],
    );
  }
}
