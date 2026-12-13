import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_motion.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../l10n/gen/app_localizations.dart';

/// Startup intro shown once per launch on top of [child].
///
/// On emerald, four bars rise, then the wordmark and tagline fade up, then the
/// whole layer fades out (about 2 seconds). It has a Skip button and, when the
/// platform asks for reduced motion, shows the final frame briefly instead.
///
/// Driven by a single [AnimationController] (no timers), so widget tests can
/// run it to completion with `pumpAndSettle`.
class StartupIntro extends StatefulWidget {
  const StartupIntro({super.key, required this.child, this.enabled = true});

  final Widget child;

  /// When false the intro is skipped entirely.
  final bool enabled;

  /// Full timeline in milliseconds (normal motion).
  static const fullMs = 2480;

  /// Full timeline in milliseconds (reduced motion).
  static const reducedMs = 1280;

  @override
  State<StartupIntro> createState() => _StartupIntroState();
}

class _StartupIntroState extends State<StartupIntro>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(vsync: this);
  bool _visible = true;
  bool _started = false;
  bool _reduced = false;

  @override
  void initState() {
    super.initState();
    _visible = widget.enabled;
    _controller.addStatusListener((status) {
      if (status == AnimationStatus.completed && mounted) {
        setState(() => _visible = false);
      }
    });
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_started || !_visible) return;
    _started = true;
    _reduced = MediaQuery.maybeDisableAnimationsOf(context) ?? false;
    _controller.duration = Duration(
      milliseconds: _reduced ? StartupIntro.reducedMs : StartupIntro.fullMs,
    );
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  /// Fraction of the timeline where the fade-out starts.
  double get _exitStart =>
      _reduced ? 900 / StartupIntro.reducedMs : 2100 / StartupIntro.fullMs;

  void _skip() {
    if (_controller.value < _exitStart) _controller.value = _exitStart;
    _controller.forward();
  }

  @override
  Widget build(BuildContext context) {
    if (!_visible) return widget.child;
    return Stack(
      fit: StackFit.expand,
      children: [
        widget.child,
        AnimatedBuilder(
          animation: _controller,
          builder: (context, _) => _IntroLayer(
            t: _controller.value,
            reduced: _reduced,
            exitStart: _exitStart,
            onSkip: _skip,
          ),
        ),
      ],
    );
  }
}

class _IntroLayer extends StatelessWidget {
  const _IntroLayer({
    required this.t,
    required this.reduced,
    required this.exitStart,
    required this.onSkip,
  });

  final double t;
  final bool reduced;
  final double exitStart;
  final VoidCallback onSkip;

  /// Progress of a step from [startMs] lasting [lengthMs], eased by [curve].
  double _step(int startMs, int lengthMs, Curve curve) {
    if (reduced) return 1;
    const total = StartupIntro.fullMs;
    final v = ((t * total - startMs) / lengthMs).clamp(0.0, 1.0);
    return curve.transform(v);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final text = Theme.of(context).textTheme;
    final exit = t <= exitStart
        ? 0.0
        : AppMotion.exit.transform(((t - exitStart) / (1 - exitStart)));
    final word = _step(850, 500, AppMotion.standard);
    final tag = _step(1050, 500, AppMotion.standard);

    return IgnorePointer(
      ignoring: exit > 0.5,
      child: Opacity(
        opacity: 1 - exit,
        child: Semantics(
          liveRegion: true,
          label: l10n.appName,
          child: Material(
            color: AppColors.emerald,
            child: SafeArea(
              child: Stack(
                children: [
                  Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        ExcludeSemantics(
                          child: _Bars(
                            progress: [
                              for (var i = 0; i < 4; i++)
                                _step(i * 120, 500, AppMotion.rise),
                            ],
                          ),
                        ),
                        const SizedBox(height: 22),
                        _FadeUp(
                          value: word,
                          child: Text(
                            l10n.appName,
                            style: text.displayMedium?.copyWith(
                              color: AppColors.onDark,
                              fontWeight: FontWeight.w700,
                              height: 1,
                            ),
                          ),
                        ),
                        const SizedBox(height: 22),
                        _FadeUp(
                          value: tag,
                          child: Text(
                            l10n.introTagline,
                            textAlign: TextAlign.center,
                            style: text.bodyLarge?.copyWith(
                              color: AppColors.onDarkMuted,
                              fontSize: 15,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Align(
                    alignment: Alignment.bottomCenter,
                    child: Padding(
                      padding: const EdgeInsets.only(bottom: 28),
                      child: OutlinedButton(
                        onPressed: onSkip,
                        style: OutlinedButton.styleFrom(
                          foregroundColor: AppColors.onDarkMuted,
                          side: const BorderSide(color: AppColors.emeraldLine),
                        ),
                        child: Text(l10n.introSkip),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _FadeUp extends StatelessWidget {
  const _FadeUp({required this.value, required this.child});

  final double value;
  final Widget child;

  @override
  Widget build(BuildContext context) => Opacity(
    opacity: value.clamp(0.0, 1.0),
    child: Transform.translate(
      offset: Offset(0, 10 * (1 - value)),
      child: child,
    ),
  );
}

/// The four rising bars of the logo mark, in a 120 x 120 box.
class _Bars extends StatelessWidget {
  const _Bars({required this.progress});

  final List<double> progress;

  static const _heights = [36.0, 58.0, 76.0, 94.0];
  static const _colors = [
    AppColors.emeraldLine,
    AppColors.progress,
    AppColors.ivory,
    AppColors.goldOnDark,
  ];

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.ltr,
      child: SizedBox(
        width: 120,
        height: 120,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(14, 12, 10, 14),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              for (var i = 0; i < 4; i++)
                Transform.scale(
                  scaleX: 1,
                  scaleY: progress[i],
                  alignment: Alignment.bottomCenter,
                  child: Container(
                    key: ValueKey('intro-bar-$i'),
                    width: 18,
                    height: _heights[i],
                    decoration: BoxDecoration(
                      color: _colors[i],
                      borderRadius: BorderRadius.circular(
                        AppSpacing.radiusPill,
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
