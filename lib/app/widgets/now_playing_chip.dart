/// The floating "now playing" chip: on every screen, while anything is
/// playing (Qur'an, nasheed, naat, khutbah, hadith, stories, streams, adhan),
/// a small pill with Pause/Resume and Stop. Tap the words to go back to the
/// screen that started it. Drag it anywhere; it settles on the nearest side
/// edge and remembers where you left it.
///
/// It hides on the screen that started the sound, because that screen has
/// its own controls.
library;

import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../features/elder/application/elder_mode.dart';
import '../core/sound/now_playing.dart';
import '../router.dart' show kShellTabPaths;
import '../theme/app_colors.dart';

/// Where the chip rests: 0..1 across and down the free area.
class ChipSpot {
  const ChipSpot(this.dx, this.dy);
  final double dx;
  final double dy;

  /// Settles on the nearest side edge; keeps the height.
  ChipSpot snapped() =>
      ChipSpot(dx < 0.5 ? 0 : 1, dy.clamp(0.0, 1.0).toDouble());
}

const String _kDx = 'ar.nowplaying.dx';
const String _kDy = 'ar.nowplaying.dy';

class NowPlayingChip extends ConsumerStatefulWidget {
  const NowPlayingChip({super.key, required this.router});

  final GoRouter router;

  @override
  ConsumerState<NowPlayingChip> createState() => _NowPlayingChipState();
}

class _NowPlayingChipState extends ConsumerState<NowPlayingChip> {
  // Default: left edge, well above the bottom bar and the Ask Hādi pill.
  ChipSpot _spot = const ChipSpot(0, 0.9);
  Offset? _drag; // pixel offset while the finger is down
  String? _origin; // where the current sound was started
  NowPlayingKind? _lastKind;

  /// Where the person is now. go_router's own `uri` ignores screens that
  /// were pushed on top (a Qur'an reader, a guide), so the top pushed screen
  /// is read first.
  String get _here {
    final dynamic cfg = widget.router.routerDelegate.currentConfiguration;
    try {
      final dynamic last = cfg.last;
      return (last.matches.uri as Uri).toString();
    } catch (_) {
      return (cfg.uri as Uri).toString();
    }
  }

  String get _herePath => Uri.parse(_here).path;

  @override
  void initState() {
    super.initState();
    widget.router.routerDelegate.addListener(_onRoute);
    unawaited(_load());
  }

  @override
  void dispose() {
    widget.router.routerDelegate.removeListener(_onRoute);
    super.dispose();
  }

  void _onRoute() {
    if (mounted) setState(() {});
  }

  Future<void> _load() async {
    try {
      final SharedPreferencesAsync p = SharedPreferencesAsync();
      final double? dx = await p.getDouble(_kDx);
      final double? dy = await p.getDouble(_kDy);
      if (dx != null && dy != null && mounted) {
        setState(() => _spot = ChipSpot(dx, dy).snapped());
      }
    } catch (_) {}
  }

  Future<void> _save() async {
    try {
      final SharedPreferencesAsync p = SharedPreferencesAsync();
      await p.setDouble(_kDx, _spot.dx);
      await p.setDouble(_kDy, _spot.dy);
    } catch (_) {}
  }

  @override
  Widget build(BuildContext context) {
    ref.watch(soundCoordinatorProvider); // one sound at a time
    final NowPlaying? now = ref.watch(nowPlayingProvider);
    // A new sound started: remember the screen it came from.
    final NowPlayingKind? kind = now?.kind;
    if (kind != _lastKind) {
      _origin = kind == null ? null : _here;
      _lastKind = kind;
    }
    if (now == null) return const SizedBox.shrink();
    // Already on the screen that started it (its own controls are there).
    final String? origin = _origin;
    if (origin != null && Uri.parse(origin).path == _herePath) {
      return const SizedBox.shrink();
    }
    final bool elder = ref.watch(elderModeProvider);
    final double h = elder ? 64 : 48;

    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints box) {
        const double edge = 8;
        const double top = 64;
        const double bottom = 170; // clears the bottom bar and Ask Hādi
        final double maxW = (elder ? 300.0 : 230.0)
            .clamp(160.0, box.maxWidth - edge * 2)
            .toDouble();
        final double freeH = (box.maxHeight - top - bottom - h).clamp(1.0, 4000.0).toDouble();
        double left = _spot.dx == 0 ? edge : box.maxWidth - edge - maxW;
        double topPx = top + _spot.dy * freeH;
        if (_drag != null) {
          left = _drag!.dx;
          topPx = _drag!.dy;
        }
        return Stack(
          children: <Widget>[
            Positioned(
              left: left.clamp(0.0, box.maxWidth - 60).toDouble(),
              top: topPx.clamp(top, box.maxHeight - bottom).toDouble(),
              width: maxW,
              child: GestureDetector(
                onPanStart: (_) => setState(() => _drag = Offset(left, topPx)),
                onPanUpdate: (DragUpdateDetails d) => setState(
                  () => _drag = (_drag ?? Offset(left, topPx)) + d.delta,
                ),
                onPanEnd: (_) {
                  final Offset d = _drag ?? Offset(left, topPx);
                  setState(() {
                    _spot = ChipSpot(
                      (d.dx + maxW / 2) / box.maxWidth,
                      ((d.dy - top) / freeH).clamp(0.0, 1.0).toDouble(),
                    ).snapped();
                    _drag = null;
                  });
                  unawaited(_save());
                },
                child: _Pill(
                  now: now,
                  height: h,
                  elder: elder,
                  canReturn: origin != null,
                  onReturn: () {
                    if (origin == null) return;
                    if (kShellTabPaths.contains(Uri.parse(origin).path)) {
                      widget.router.go(origin);
                    } else {
                      unawaited(widget.router.push(origin));
                    }
                  },
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}

class _Pill extends ConsumerWidget {
  const _Pill({
    required this.now,
    required this.height,
    required this.elder,
    required this.canReturn,
    required this.onReturn,
  });

  final NowPlaying now;
  final double height;
  final bool elder;
  final bool canReturn;
  final VoidCallback onReturn;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final double icon = elder ? 30 : 24;
    return Material(
      color: AppColors.navy.withValues(alpha: 0.96),
      elevation: 6,
      shape: StadiumBorder(
        side: BorderSide(color: AppColors.gold.withValues(alpha: 0.7)),
      ),
      child: SizedBox(
        height: height,
        child: Row(
          children: <Widget>[
            if (now.canPause)
              _Btn(
                label: now.playing ? 'Pause' : 'Resume',
                icon: now.playing ? Icons.pause_rounded : Icons.play_arrow_rounded,
                size: icon,
                box: height,
                onTap: () =>
                    unawaited(now.playing ? now.pause() : now.resume()),
              )
            else
              SizedBox(width: height * 0.4),
            Expanded(
              child: Semantics(
                button: canReturn,
                label: canReturn
                    ? 'Now playing: ${now.label}. Go back to it'
                    : 'Now playing: ${now.label}',
                excludeSemantics: true,
                child: InkWell(
                  onTap: canReturn ? onReturn : null,
                  borderRadius: BorderRadius.circular(height),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 6),
                    child: Align(
                      alignment: AlignmentDirectional.centerStart,
                      child: Text(
                        now.label,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          color: AppColors.textPrimary,
                          fontSize: elder ? 17 : 13,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
            _Btn(
              label: 'Stop',
              icon: Icons.stop_rounded,
              size: icon,
              box: height,
              onTap: () => unawaited(stopEverything(ref)),
            ),
          ],
        ),
      ),
    );
  }
}

class _Btn extends StatelessWidget {
  const _Btn({
    required this.label,
    required this.icon,
    required this.size,
    required this.box,
    required this.onTap,
  });

  final String label;
  final IconData icon;
  final double size;
  final double box;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Semantics(
        button: true,
        label: label,
        excludeSemantics: true,
        child: InkResponse(
          onTap: onTap,
          radius: box / 2,
          child: SizedBox(
            width: box,
            height: box,
            child: Icon(icon, size: size, color: AppColors.gold),
          ),
        ),
      );
}
