import 'package:flutter/material.dart' hide Text;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/core/backend/backend_config.dart';
import '../../../app/core/backend/hadi_ai_access.dart';
import '../../../app/core/hadi_ai_wiring.dart';
import '../../../app/router.dart';
import '../../../app/theme/app_colors.dart';
import '../../../app/theme/app_typography.dart';
import '../../../app/theme/widgets/glass_card.dart';
import '../../../app/theme/widgets/tr_text.dart';

/// Live answers for Hādi and Wasia need an Ar-Rayaan account (a verified
/// e-mail), so strangers cannot spend the service. This card is where a grown-up
/// turns that on, once. Shown only in a build that has a live service.
class LiveAnswersCard extends ConsumerStatefulWidget {
  const LiveAnswersCard({super.key});

  @override
  ConsumerState<LiveAnswersCard> createState() => _LiveAnswersCardState();
}

class _LiveAnswersCardState extends ConsumerState<LiveAnswersCard> {
  bool? _on;
  bool _busy = false;
  String? _note;

  @override
  void initState() {
    super.initState();
    _refresh();
  }

  Future<void> _refresh() async {
    final HadiAiAccess? a = ref.read(hadiAiAccessProvider);
    final bool v = a == null ? false : await a.hasSession();
    if (mounted) setState(() => _on = v);
  }

  Future<bool> _askAdult() async {
    bool tick = false;
    final bool? ok = await showDialog<bool>(
      context: context,
      builder: (BuildContext ctx) => StatefulBuilder(
        builder: (BuildContext ctx, void Function(void Function()) set) =>
            AlertDialog(
          backgroundColor: const Color(0xFF0A0F18),
          title: Text('Turn on live answers', style: AppText.titleMedium),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'This makes your Ar-Rayaan account on our service, tied to the '
                'e-mail you signed in with. Accounts are for people aged 18 or '
                'over. A child never has an account; children use a profile '
                'inside a parent’s. The Terms and the Privacy Policy are in '
                'Settings; read them first if you have not.',
                style: AppText.bodyMuted.copyWith(height: 1.45),
              ),
              CheckboxListTile(
                key: const Key('live-adult-confirm'),
                contentPadding: EdgeInsets.zero,
                controlAffinity: ListTileControlAffinity.leading,
                value: tick,
                onChanged: (bool? v) => set(() => tick = v ?? false),
                title: Text(
                  'I am 18 or over, and I accept the Terms and the Privacy '
                  'Policy.',
                  style: AppText.body,
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
                onPressed: () => Navigator.pop(ctx, false),
                child: const Text('Not now')),
            TextButton(
              onPressed: tick ? () => Navigator.pop(ctx, true) : null,
              child: const Text('Turn on',
                  style: TextStyle(color: AppColors.goldLight)),
            ),
          ],
        ),
      ),
    );
    return ok == true;
  }

  Future<void> _turnOn() async {
    final HadiAiAccess? a = ref.read(hadiAiAccessProvider);
    if (a == null || _busy) return;
    setState(() {
      _busy = true;
      _note = null;
    });
    HadiAiAccessResult r = await a.ensure();
    if (r == HadiAiAccessResult.needsAdultConfirm && mounted) {
      if (await _askAdult()) r = await a.ensure(confirmAdult: true);
    }
    if (!mounted) return;
    switch (r) {
      case HadiAiAccessResult.ready:
        setState(() => _note = 'Live answers are on.');
      case HadiAiAccessResult.needsSignIn:
        setState(() => _note =
            'Sign in with a verified e-mail address first, then come back '
            'here.');
        context.push(AppRoutes.login);
      case HadiAiAccessResult.needsAdultConfirm:
        setState(() => _note = 'Nothing was changed.');
      case HadiAiAccessResult.unavailable:
        setState(() => _note =
            'I could not reach the service just now. Please try again.');
    }
    setState(() => _busy = false);
    await _refresh();
  }

  Future<void> _turnOff() async {
    await ref.read(hadiAiAccessProvider)?.forget();
    if (mounted) setState(() => _note = 'Live answers are off on this device.');
    await _refresh();
  }

  @override
  Widget build(BuildContext context) {
    if (BackendConfig.aiBaseUrl.isEmpty) return const SizedBox.shrink();
    final bool on = _on ?? false;
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: GlassCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('LIVE ANSWERS', style: AppText.eyebrow),
            const SizedBox(height: 6),
            Text(
              on
                  ? 'On. Hādi and Wasia can write answers with AI, checked '
                      'against the app’s sources. Every one says it was '
                      'written with AI.'
                  : 'Off. Hādi and Wasia answer from the app’s own '
                      'library and lessons. Turn on to let them write answers '
                      'with AI, checked against the same sources.',
              style: AppText.bodyMuted.copyWith(height: 1.45),
            ),
            if (_note != null) ...[
              const SizedBox(height: 6),
              Text(_note!,
                  key: const Key('live-answers-note'),
                  style: AppText.caption
                      .copyWith(color: AppColors.goldLight)),
            ],
            Align(
              alignment: Alignment.centerLeft,
              child: TextButton(
                key: const Key('live-answers-toggle'),
                onPressed: _busy ? null : (on ? _turnOff : _turnOn),
                child: Text(on ? 'Turn off' : 'Turn on',
                    style: const TextStyle(color: AppColors.goldLight)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
