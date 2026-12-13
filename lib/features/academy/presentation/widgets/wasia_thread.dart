import 'package:flutter/material.dart' hide Text;
import '../../../../app/theme/widgets/tr_text.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_typography.dart';
import '../../../../app/theme/widgets/speak_button.dart';
import '../../../sakina/presentation/widgets/need_help_button.dart';
import '../../application/family_service.dart';
import '../../application/wasia_controller.dart';
import '../../domain/lesson_grounding.dart' show kWasiaAiNotice;
import 'parent_gate.dart';

/// The Wasia conversation thread. A child's thread and the parent's own
/// thread are different: [parent] selects the parent's, which never contains
/// anything a child typed. A child's thread is dropped when another child
/// takes over.
class WasiaThread extends ConsumerStatefulWidget {
  const WasiaThread({super.key, this.parent = false});

  final bool parent;

  @override
  ConsumerState<WasiaThread> createState() => _WasiaThreadState();
}

class _WasiaThreadState extends ConsumerState<WasiaThread> {
  StateNotifierProvider<WasiaController, WasiaState> get _provider =>
      widget.parent ? wasiaParentControllerProvider : wasiaControllerProvider;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      if (widget.parent) {
        // The parent's box always starts empty.
        ref.read(wasiaParentControllerProvider.notifier).clear();
      } else {
        ref.read(wasiaControllerProvider.notifier).syncChild();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    if (widget.parent) {
      ref.listen(parentGateProvider, (_, __) {
        if (!ref.read(parentGateProvider.notifier).isOpen()) {
          ref.read(wasiaParentControllerProvider.notifier).clear();
        }
      });
    } else {
      ref.listen(activeChildProvider, (_, __) {
        ref.read(wasiaControllerProvider.notifier).clear();
      });
    }
    final s = ref.watch(_provider);
    if (s.messages.isEmpty && s.notice == null) {
      return const SizedBox.shrink();
    }
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Row(children: [
        Expanded(child: Text('CONVERSATION', style: AppText.eyebrow)),
        GestureDetector(
          onTap: () => ref.read(_provider.notifier).clear(),
          child: const Padding(
            padding: EdgeInsets.all(4),
            child: Icon(Icons.restart_alt, size: 15, color: AppColors.gold),
          ),
        ),
      ]),
      const SizedBox(height: 6),
      for (final m in s.messages)
        Align(
          alignment: m.fromHadi ? Alignment.centerLeft : Alignment.centerRight,
          child: Container(
            margin: const EdgeInsets.only(bottom: 6),
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
            constraints: const BoxConstraints(maxWidth: 300),
            decoration: BoxDecoration(
              color: m.fromHadi
                  ? AppColors.sand.withValues(alpha: 0.08)
                  : AppColors.gold.withValues(alpha: 0.14),
              borderRadius: BorderRadius.circular(10),
              border: Border.all(
                  color: AppColors.gold.withValues(alpha: 0.18)),
            ),
            child: m.fromHadi
                ? Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(mainAxisSize: MainAxisSize.min, children: [
                        Flexible(
                            child: Text(m.text,
                                style: AppText.body
                                    .copyWith(fontSize: 13, height: 1.5))),
                        const SizedBox(width: 6),
                        SpeakButton(
                          profile: VoiceProfile.wasia,
                          // Wasia's own library answers are fixed text that
                          // never carries a child's words, so they may use
                          // the natural voice. An AI-written reply (m.live)
                          // can echo what a child typed: the device voice
                          // reads that one, never the natural-voice service.
                          natural: !m.live,
                          arabicNatural: !m.live,
                          text: m.text,
                          size: 18,
                          minTapTarget: SpeakButton.minTarget,
                        ),
                      ]),
                      // An AI-written reply says so, and whose mistake a
                      // mistake is.
                      if (m.live)
                        Padding(
                          padding: const EdgeInsets.only(top: 6),
                          child: Text(
                            kWasiaAiNotice,
                            key: const Key('wasia-ai-notice'),
                            style: AppText.caption.copyWith(
                                fontSize: 12,
                                height: 1.4,
                                color: AppColors.sand.withValues(alpha: 0.75)),
                          ),
                        ),
                      if (m.live && !widget.parent)
                        TextButton(
                          key: const Key('wasia-ai-off'),
                          style: TextButton.styleFrom(
                            padding: EdgeInsets.zero,
                            minimumSize: const Size(48, 48),
                            alignment: Alignment.centerLeft,
                          ),
                          onPressed: () async {
                            if (!await requireParent(context, ref)) return;
                            await WasiaController.setChildLlmAllowed(false);
                            if (!context.mounted) return;
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text(
                                    'AI is off. Wasia answers from the lessons only.'),
                              ),
                            );
                          },
                          child: Text('Turn AI off (parent)',
                              style: AppText.caption.copyWith(
                                  fontSize: 12, color: AppColors.goldLight)),
                        ),
                    ],
                  )
                : Text(m.text,
                    style: AppText.bodyMuted
                        .copyWith(fontSize: 13, height: 1.4)),
          ),
        ),
      // A coaching reply ("what should I do next?") offers the place it names.
      if (s.messages.isNotEmpty &&
          s.messages.last.fromHadi &&
          s.messages.last.routes.isNotEmpty)
        Padding(
          padding: const EdgeInsets.only(bottom: 8),
          child: Align(
            alignment: Alignment.centerLeft,
            child: TextButton.icon(
              key: const Key('wasia-open-route'),
              style: TextButton.styleFrom(minimumSize: const Size(48, 48)),
              onPressed: () => context.push(s.messages.last.routes.first),
              icon: const Icon(Icons.arrow_forward,
                  size: 16, color: AppColors.goldLight),
              label: Text(
                s.messages.last.notes.isNotEmpty
                    ? s.messages.last.notes.first
                    : 'Open',
                style: AppText.body
                    .copyWith(fontSize: 13, color: AppColors.goldLight),
              ),
            ),
          ),
        ),
      if (s.messages.isNotEmpty &&
          s.messages.last.fromHadi &&
          s.messages.last.crisis != null)
        Padding(
          padding: const EdgeInsets.only(bottom: 8),
          child: Align(
            alignment: Alignment.centerLeft,
            // Help lines inside Wasia itself: Sakina is closed to a child.
            child: NeedHelpNowButton(
              key: const Key('wasia-help-lines'),
              kind: s.messages.last.crisis!,
              label: 'Show help lines',
              showSakinaLink: false,
              forChild: true,
            ),
          ),
        ),
      if (s.notice != null)
        Padding(
          padding: const EdgeInsets.only(left: 4, bottom: 6),
          child: Text(s.notice!,
              key: const Key('wasia-notice'),
              style: AppText.bodyMuted.copyWith(fontSize: 13, height: 1.45)),
        ),
      if (s.isLoading && s.messages.isNotEmpty && !s.messages.last.fromHadi)
        Padding(
          padding: const EdgeInsets.only(left: 4, bottom: 6),
          child: Text('Wasia is thinking\u2026',
              style: AppText.bodyMuted
                  .copyWith(fontSize: 12, fontStyle: FontStyle.italic)),
        ),
    ]);
  }
}
