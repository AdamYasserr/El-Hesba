import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../core/theme/app_colors.dart';
import '../core/theme/app_spacing.dart';
import '../l10n/gen/app_localizations.dart';

/// Responsive app frame. Navigation is emerald structure with a gold active
/// tab.
///
/// - Phone (< 600): floating pill bottom bar.
/// - Tablet (600 to 900): compact navigation rail.
/// - Laptop (>= 900): extended sidebar with labels.
class AppShell extends StatelessWidget {
  const AppShell({super.key, required this.navigationShell});

  final StatefulNavigationShell navigationShell;

  void _onSelect(int index) => navigationShell.goBranch(
    index,
    initialLocation: index == navigationShell.currentIndex,
  );

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final destinations = <_Destination>[
      _Destination(Icons.home_outlined, Icons.home, l10n.navHome),
      _Destination(Icons.add_circle_outline, Icons.add_circle, l10n.navAdd),
      _Destination(Icons.pie_chart_outline, Icons.pie_chart, l10n.navBudget),
      _Destination(Icons.flag_outlined, Icons.flag, l10n.navGoals),
      _Destination(Icons.route_outlined, Icons.route, l10n.navPlan),
    ];

    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        if (width < Breakpoints.tablet) {
          return Scaffold(
            extendBody: true,
            body: navigationShell,
            bottomNavigationBar: SafeArea(
              minimum: const EdgeInsets.fromLTRB(14, 0, 14, 14),
              child: Center(
                heightFactor: 1,
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 460),
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(
                        AppSpacing.radiusPill,
                      ),
                      border: Border.all(color: AppColors.emeraldLine),
                      boxShadow: const [
                        BoxShadow(
                          color: Color(0x590A1F1A),
                          blurRadius: 30,
                          offset: Offset(0, 10),
                        ),
                      ],
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(
                        AppSpacing.radiusPill,
                      ),
                      child: NavigationBar(
                        selectedIndex: navigationShell.currentIndex,
                        onDestinationSelected: _onSelect,
                        destinations: [
                          for (final d in destinations)
                            NavigationDestination(
                              icon: Icon(d.icon),
                              selectedIcon: Icon(d.selectedIcon),
                              label: d.label,
                              tooltip: d.label,
                            ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          );
        }

        final extended = width >= Breakpoints.desktop;
        return Scaffold(
          body: Row(
            children: [
              NavigationRail(
                extended: extended,
                minExtendedWidth: 240,
                selectedIndex: navigationShell.currentIndex,
                onDestinationSelected: _onSelect,
                labelType: extended
                    ? NavigationRailLabelType.none
                    : NavigationRailLabelType.all,
                leading: Padding(
                  padding: const EdgeInsets.symmetric(vertical: AppSpacing.lg),
                  child: _Wordmark(label: l10n.appName, compact: !extended),
                ),
                destinations: [
                  for (final d in destinations)
                    NavigationRailDestination(
                      icon: Icon(d.icon),
                      selectedIcon: Icon(d.selectedIcon),
                      label: Text(d.label),
                    ),
                ],
              ),
              Expanded(child: navigationShell),
            ],
          ),
        );
      },
    );
  }
}

/// Gold dot plus the app name, on emerald.
class _Wordmark extends StatelessWidget {
  const _Wordmark({required this.label, required this.compact});

  final String label;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final style = Theme.of(context).textTheme.titleLarge?.copyWith(
      color: AppColors.onDark,
      fontWeight: FontWeight.w700,
      fontSize: compact ? 16 : 22,
    );
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: compact ? 10 : 14,
          height: compact ? 10 : 14,
          decoration: const BoxDecoration(
            color: AppColors.goldOnDark,
            shape: BoxShape.circle,
          ),
        ),
        const SizedBox(width: 10),
        Text(label, style: style),
      ],
    );
  }
}

class _Destination {
  const _Destination(this.icon, this.selectedIcon, this.label);

  final IconData icon;
  final IconData selectedIcon;
  final String label;
}
