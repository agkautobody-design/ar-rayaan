import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart' show defaultTargetPlatform, kIsWeb;
import 'package:flutter/material.dart' hide Text;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:in_app_review/in_app_review.dart';

import '../../../app/theme/app_colors.dart';
import '../../../app/theme/app_typography.dart';
import '../../../app/theme/widgets/glass_card.dart';
import '../../../app/theme/widgets/gold_button.dart';
import '../../../app/theme/widgets/screen_header.dart';
import '../../../app/theme/widgets/tr_text.dart';
import '../../../app/widgets/app_rating_service.dart';
import '../../auth/application/auth_providers.dart';
import '../../places/application/places_providers.dart';
import '../application/feedback_providers.dart';
import '../data/feedback_service.dart';
import '../domain/feedback_kinds.dart';
import 'my_feedback_screen.dart';

/// "Help improve": one door for rating the app, suggesting something,
/// reporting a mistake in the content, and backing ideas other people sent.
/// Everything here goes to the founders, never to a public feed.
class HelpImproveScreen extends ConsumerWidget {
  const HelpImproveScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final bool enabled = ref.watch(feedbackEnabledProvider);
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 640),
          child: Column(children: [
            const ScreenHeader(title: 'Help improve', close: true),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
                children: [
                  Text(
                    'Ar-Rayaan is built with the people who use it. Tell the '
                    'founders what works, what does not, and what you wish '
                    'it did. Nothing you send is shown publicly.',
                    style: AppText.bodyMuted.copyWith(height: 1.45),
                  ),
                  const SizedBox(height: 14),
                  if (!enabled)
                    GlassCard(
                      child: Text(
                        'This needs the app\u2019s cloud, which this build '
                        'does not carry.',
                        style: AppText.bodyMuted.copyWith(height: 1.45),
                      ),
                    )
                  else ...[
                    if (ref.watch(feedbackServiceProvider) != null)
                      BuiltForYouCard(
                          svc: ref.watch(feedbackServiceProvider)!),
                    _Door(
                      key: const Key('help-rate'),
                      icon: Icons.star_outline,
                      title: 'Rate Ar-Rayaan',
                      subtitle: 'Stars, and a sentence if you like.',
                      onTap: () => context.push('/help-improve/rate'),
                    ),
                    _Door(
                      key: const Key('help-suggest'),
                      icon: Icons.lightbulb_outline,
                      title: 'Suggest or report',
                      subtitle: 'An idea, something broken, something '
                          'confusing, or something you like.',
                      onTap: () => context.push('/feedback'),
                    ),
                    _Door(
                      key: const Key('help-content'),
                      icon: Icons.menu_book_outlined,
                      title: 'Report a mistake in the content',
                      subtitle: 'A wrong word, verse, hadith or translation.',
                      onTap: () => context.push('/feedback?kind=content'),
                    ),
                    _Door(
                      key: const Key('help-ideas'),
                      icon: Icons.thumb_up_alt_outlined,
                      title: 'Ideas people are asking for',
                      subtitle: 'Back what you want too, and see what is '
                          'planned or done.',
                      onTap: () => context.push('/help-improve/ideas'),
                    ),
                    _Door(
                      key: const Key('help-mine'),
                      icon: Icons.inbox_outlined,
                      title: 'What I sent',
                      subtitle: 'See what you sent and what became of it.',
                      onTap: () => context.push('/help-improve/mine'),
                    ),
                  ],
                ],
              ),
            ),
          ]),
        ),
      ),
    );
  }
}

class _Door extends StatelessWidget {
  const _Door({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: GlassCard(
        onTap: onTap,
        semanticsLabel: '$title. $subtitle',
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        child: Row(children: [
          Icon(icon, size: 20, color: AppColors.gold),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: AppText.body.copyWith(fontSize: 14)),
                Text(subtitle,
                    style: AppText.bodyMuted.copyWith(fontSize: 12)),
              ],
            ),
          ),
          Icon(Icons.chevron_right,
              size: 16, color: AppColors.gold.withValues(alpha: 0.5)),
        ]),
      ),
    );
  }
}

/// Stars and an optional sentence. Four or five stars then open the store's
/// own rating prompt; fewer stars stay private with the founders, who read
/// every one.
class RateAppScreen extends ConsumerStatefulWidget {
  const RateAppScreen({super.key});

  @override
  ConsumerState<RateAppScreen> createState() => _RateAppScreenState();
}

class _RateAppScreenState extends ConsumerState<RateAppScreen> {
  final TextEditingController _comment = TextEditingController();
  int _stars = 0;
  bool _sending = false;
  bool _done = false;

  @override
  void dispose() {
    _comment.dispose();
    super.dispose();
  }

  Future<void> _send() async {
    final FeedbackService? svc = ref.read(feedbackServiceProvider);
    if (svc == null || _sending) return;
    final ScaffoldMessengerState messenger = ScaffoldMessenger.of(context);
    if (_stars == 0) {
      messenger.showSnackBar(
          const SnackBar(content: Text('Choose 1 to 5 stars first.')));
      return;
    }
    setState(() => _sending = true);
    try {
      await svc.rate(
        stars: _stars,
        comment: _comment.text,
        platform: kIsWeb ? 'web' : defaultTargetPlatform.name,
      );
      await AppRatingService.markRated();
      if (_stars >= 4 && !kIsWeb) {
        try {
          final InAppReview review = InAppReview.instance;
          if (await review.isAvailable()) await review.requestReview();
        } catch (_) {
          // The store prompt is a courtesy; the rating is already saved.
        }
      }
      if (mounted) setState(() => _done = true);
    } on FeedbackRejected catch (e) {
      messenger.showSnackBar(SnackBar(content: Text(e.message)));
    } catch (_) {
      messenger.showSnackBar(const SnackBar(
          content: Text('Could not send it. Check your connection and try '
              'again.')));
    } finally {
      if (mounted) setState(() => _sending = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 640),
          child: Column(children: [
            const ScreenHeader(title: 'Rate Ar-Rayaan', close: true),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
                children: [
                  if (_done)
                    GlassCard(
                      key: const Key('rate-thanks'),
                      child: Text(
                        'Thank you. The founders read every rating.',
                        style: AppText.body.copyWith(height: 1.45),
                      ),
                    )
                  else ...[
                    Text(
                      'How is Ar-Rayaan for you so far?',
                      style: AppText.body.copyWith(height: 1.45),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        for (int i = 1; i <= 5; i++)
                          IconButton(
                            key: Key('rate-star-$i'),
                            tooltip: '$i ${i == 1 ? 'star' : 'stars'}',
                            iconSize: 38,
                            color: AppColors.gold,
                            icon: Icon(
                                i <= _stars ? Icons.star : Icons.star_border),
                            onPressed: () => setState(() => _stars = i),
                          ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    GlassCard(
                      child: TextField(
                        key: const Key('rate-comment'),
                        controller: _comment,
                        style: AppText.body,
                        maxLines: 4,
                        maxLength: FeedbackService.messageMax,
                        decoration: InputDecoration(
                          hintText: FeedbackKind.rating.hint,
                          counterText: '',
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    GoldButton(
                      key: const Key('rate-send'),
                      label: _sending ? 'Sending\u2026' : 'Send my rating',
                      onPressed: _sending ? null : _send,
                    ),
                  ],
                ],
              ),
            ),
          ]),
        ),
      ),
    );
  }
}

/// Ideas the founders published. Anyone can back one ("I want this too");
/// founders also see controls to move an idea along or remove it.
class IdeasScreen extends ConsumerWidget {
  const IdeasScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final FeedbackService? svc = ref.watch(feedbackServiceProvider);
    final String? uid = ref.watch(authStateProvider).value?.uid;
    final bool founder = ref.watch(isFounderProvider).valueOrNull ?? false;
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 640),
          child: Column(children: [
            const ScreenHeader(title: 'Ideas people want', close: true),
            Expanded(
              child: svc == null
                  ? ListView(
                      padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
                      children: [
                        GlassCard(
                          child: Text(
                            'This needs the app\u2019s cloud, which this '
                            'build does not carry.',
                            style: AppText.bodyMuted.copyWith(height: 1.45),
                          ),
                        ),
                      ],
                    )
                  : _IdeasBody(svc: svc, uid: uid, founder: founder),
            ),
          ]),
        ),
      ),
    );
  }
}

class _IdeasBody extends StatelessWidget {
  const _IdeasBody({
    required this.svc,
    required this.uid,
    required this.founder,
  });

  final FeedbackService svc;
  final String? uid;
  final bool founder;

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
      stream: svc.ideas(),
      builder: (context, ideasSnap) {
        final List<QueryDocumentSnapshot<Map<String, dynamic>>> ideas =
            ideasSnap.data?.docs ?? const [];
        return StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
          stream: svc.votes(),
          builder: (context, votesSnap) {
            final Map<String, int> counts = <String, int>{};
            final Set<String> mine = <String>{};
            for (final d in votesSnap.data?.docs ?? const []) {
              final String? id = d.data()['ideaId'] as String?;
              if (id == null) continue;
              counts[id] = (counts[id] ?? 0) + 1;
              if (d.data()['uid'] == uid) mine.add(id);
            }
            final List<QueryDocumentSnapshot<Map<String, dynamic>>> sorted =
                List.of(ideas)
                  ..sort((a, b) =>
                      (counts[b.id] ?? 0).compareTo(counts[a.id] ?? 0));
            return ListView(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
              children: [
                Text(
                  'These are ideas the founders are weighing. Back the ones '
                  'you want too \u2014 it helps decide what comes next.',
                  style: AppText.bodyMuted.copyWith(height: 1.45),
                ),
                const SizedBox(height: 12),
                if (ideasSnap.connectionState == ConnectionState.waiting)
                  const Center(child: CircularProgressIndicator())
                else if (sorted.isEmpty)
                  GlassCard(
                    key: const Key('ideas-empty'),
                    child: Text(
                      'No ideas are listed yet. Send yours with \u201cSuggest '
                      'or report\u201d.',
                      style: AppText.bodyMuted.copyWith(height: 1.45),
                    ),
                  ),
                for (final d in sorted)
                  _IdeaCard(
                    svc: svc,
                    id: d.id,
                    data: d.data(),
                    votes: counts[d.id] ?? 0,
                    wanted: mine.contains(d.id),
                    founder: founder,
                  ),
              ],
            );
          },
        );
      },
    );
  }
}

class _IdeaCard extends StatelessWidget {
  const _IdeaCard({
    required this.svc,
    required this.id,
    required this.data,
    required this.votes,
    required this.wanted,
    required this.founder,
  });

  final FeedbackService svc;
  final String id;
  final Map<String, dynamic> data;
  final int votes;
  final bool wanted;
  final bool founder;

  @override
  Widget build(BuildContext context) {
    final String status = (data['status'] as String?) ?? 'review';
    final String body = (data['body'] as String?) ?? '';
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: GlassCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text((data['title'] as String?) ?? '', style: AppText.body),
            if (body.isNotEmpty) ...[
              const SizedBox(height: 4),
              Text(body, style: AppText.bodyMuted.copyWith(fontSize: 13)),
            ],
            const SizedBox(height: 8),
            Row(children: [
              OutlinedButton.icon(
                key: Key('idea-vote-$id'),
                icon: Icon(
                    wanted ? Icons.thumb_up : Icons.thumb_up_alt_outlined,
                    size: 16),
                label: Text(wanted
                    ? 'You want this \u00b7 $votes'
                    : 'I want this too \u00b7 $votes'),
                onPressed: () => svc.setVote(id, wanted: !wanted),
              ),
              const Spacer(),
              Text(ideaStatusLabel(status),
                  key: Key('idea-status-$id'),
                  style: AppText.bodyMuted.copyWith(fontSize: 12)),
            ]),
            if (founder)
              Padding(
                padding: const EdgeInsets.only(top: 6),
                child: Wrap(spacing: 8, children: [
                  for (final String s in kIdeaStatuses)
                    ChoiceChip(
                      label: Text(ideaStatusLabel(s)),
                      selected: status == s,
                      onSelected: (_) => svc.setIdeaStatus(id, s),
                    ),
                  TextButton(
                    onPressed: () => svc.deleteIdea(id),
                    child: const Text('Remove'),
                  ),
                ]),
              ),
          ],
        ),
      ),
    );
  }
}
