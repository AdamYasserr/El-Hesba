import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../features/auth/data/auth_repository.dart';
import '../../l10n/gen/app_localizations.dart';
import '../l10n/locale_provider.dart';
import '../theme/app_spacing.dart';

/// Standard page frame: title bar with language switch, and a centered,
/// width-capped scrolling content column.
class PageScaffold extends ConsumerWidget {
  const PageScaffold({super.key, required this.title, required this.children});

  final String title;
  final List<Widget> children;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final auth = ref.watch(authRepositoryProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text(title),
        actions: [
          TextButton(
            onPressed: () => ref.read(localeProvider.notifier).toggle(),
            child: Text(l10n.switchLanguage),
          ),
          if (auth.isSignedIn)
            IconButton(
              tooltip: l10n.authSignOut,
              icon: const Icon(Icons.logout),
              onPressed: auth.signOut,
            ),
          const SizedBox(width: AppSpacing.sm),
        ],
      ),
      body: Align(
        alignment: AlignmentDirectional.topStart,
        child: ConstrainedBox(
          constraints: const BoxConstraints(
            maxWidth: AppSpacing.contentMaxWidth,
          ),
          child: ListView(
            // Bottom inset clears the floating phone nav bar.
            padding: EdgeInsets.fromLTRB(
              AppSpacing.md,
              AppSpacing.md,
              AppSpacing.md,
              AppSpacing.md + MediaQuery.paddingOf(context).bottom,
            ),
            children: children,
          ),
        ),
      ),
    );
  }
}
