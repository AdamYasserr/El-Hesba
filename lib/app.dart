import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'core/l10n/locale_provider.dart';
import 'core/router/app_router.dart';
import 'core/theme/app_theme.dart';
import 'features/intro/presentation/startup_intro.dart';
import 'l10n/gen/app_localizations.dart';

class AlHesbaApp extends ConsumerWidget {
  const AlHesbaApp({
    super.key,
    this.useGoogleFonts = true,
    this.showIntro = true,
  });

  /// Set to false in tests to avoid fetching fonts over the network.
  final bool useGoogleFonts;

  /// Plays the startup intro on launch.
  final bool showIntro;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(routerProvider);
    final locale = ref.watch(localeProvider);

    return MaterialApp.router(
      onGenerateTitle: (context) => AppLocalizations.of(context).appName,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(useGoogleFonts: useGoogleFonts),
      locale: locale,
      supportedLocales: AppLocalizations.supportedLocales,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      routerConfig: router,
      builder: (context, child) => StartupIntro(
        enabled: showIntro,
        child: child ?? const SizedBox.shrink(),
      ),
    );
  }
}
