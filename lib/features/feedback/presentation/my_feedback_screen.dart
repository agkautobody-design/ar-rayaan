import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart' hide Text;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../app/theme/app_colors.dart';
import '../../../app/theme/app_typography.dart';
import '../../../app/theme/widgets/glass_card.dart';
import '../../../app/theme/widgets/screen_header.dart';
import '../../../app/theme/widgets/tr_text.dart';
import '../../auth/application/auth_providers.dart';
import '../application/feedback_providers.dart';
import '../data/feedback_service.dart';
import '../domain/built_for_you.dart';
import '../domain/feedback_kinds.dart';

/// "What I sent": everything this person has sent the founders and where each
/// one stands, so they can see it was read and what became of it.
class MyFeedbackScreen extends ConsumerStatefulWidget {
  const MyFeedbackScreen({super.key});

  @override
  ConsumerState<MyFeedbackScreen> createState() => _MyFeedbackScreenState();
}

class _MyFeedbackScreenState extends ConsumerState<MyFeedbackScreen> {
  Future<List<MyFeedback>>? _future;

  @override
  Widget build(BuildContext context) {
    final FeedbackService? svc = ref.watch(feedbackServiceProvider);
    if (svc != null) _future ??= svc.mine();
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 640),
          child: Column(children: [
            const ScreenHeader(title: 'What I sent', close: true),
            Expanded(
              child: svc == null
                  ? const _Note('This needs the app\u2019s cloud, which this '
                      'build does not carry.')
                  : FutureBuilder<List<MyFeedback>>(
                      future: _future,
                      builder: (context, snap) {
                        if (snap.connectionState != ConnectionState.done) {
                          return const Center(
                              child: CircularProgressIndicator());
                        }
                        if (snap.hasError) {
                          return const _Note(
                              'Could not load what you sent. Try again in a '
                              'moment.');
                        }
                        final List<MyFeedback> list =
                            snap.data ?? const <MyFeedback>[];
                        if (list.isEmpty) {
                          return const _Note(
                              'You have not sent anything yet. Use \u201cSuggest '
                              'or report\u201d and it will appear here, with '
                              'what the founders did about it.');
                        }
                        return ListView(
                          key: const Key('my-feedback-list'),
                          padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
                          children: <Widget>[
                            for (final MyFeedback f in list) _Row(f),
                          ],
                        );
                      },
                    ),
            ),
          ]),
        ),
      ),
    );
  }
}

class _Note extends StatelessWidget {
  const _Note(this.text);
  final String text;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
      children: <Widget>[
        GlassCard(
          child: Text(text, style: AppText.bodyMuted.copyWith(height: 1.45)),
        ),
      ],
    );
  }
}

class _Row extends StatelessWidget {
  const _Row(this.f);
  final MyFeedback f;

  @override
  Widget build(BuildContext context) {
    final String title = f.stars == null
        ? f.kind.label
        : 'Rating: ${f.stars} of 5';
    final String body = f.body.length > 140
        ? '${f.body.substring(0, 140)}\u2026'
        : f.body;
    final bool done = f.status == 'done';
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: GlassCard(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Row(children: <Widget>[
              Expanded(child: Text(title, style: AppText.titleMedium)),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
                decoration: BoxDecoration(
                  color: done ? AppColors.gold.withValues(alpha: 0.2) : null,
                  border: Border.all(
                      color: AppColors.gold
                          .withValues(alpha: done ? 0.9 : 0.4)),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(feedbackStatusLabel(f.status),
                    style: AppText.caption),
              ),
            ]),
            const SizedBox(height: 6),
            Text(body, style: AppText.bodyMuted.copyWith(height: 1.4)),
          ],
        ),
      ),
    );
  }
}

/// "You asked, we built": shown on Help improve to anyone who backed an idea
/// that is now done. It goes away once they tap "Thank you".
class BuiltForYouCard extends ConsumerStatefulWidget {
  const BuiltForYouCard({super.key, required this.svc});
  final FeedbackService svc;

  @override
  ConsumerState<BuiltForYouCard> createState() => _BuiltForYouCardState();
}

class _BuiltForYouCardState extends ConsumerState<BuiltForYouCard> {
  static const String _seenKey = 'help_seen_done_ideas';
  Set<String> _seen = <String>{};
  bool _loaded = false;

  @override
  void initState() {
    super.initState();
    SharedPreferences.getInstance().then((SharedPreferences p) {
      if (!mounted) return;
      setState(() {
        _seen = (p.getStringList(_seenKey) ?? const <String>[]).toSet();
        _loaded = true;
      });
    });
  }

  Future<void> _dismiss(List<String> ids) async {
    final SharedPreferences p = await SharedPreferences.getInstance();
    final Set<String> next = <String>{..._seen, ...ids};
    await p.setStringList(_seenKey, next.toList());
    if (mounted) setState(() => _seen = next);
  }

  @override
  Widget build(BuildContext context) {
    final String? uid = ref.watch(authStateProvider).value?.uid;
    if (!_loaded || uid == null) return const SizedBox.shrink();
    return StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
      stream: widget.svc.ideas(),
      builder: (context, ideasSnap) {
        return StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
          stream: widget.svc.votes(),
          builder: (context, votesSnap) {
            final Map<String, String> status = <String, String>{};
            final Map<String, String> titles = <String, String>{};
            final List<QueryDocumentSnapshot<Map<String, dynamic>>> ideaDocs =
                ideasSnap.data?.docs ??
                    const <QueryDocumentSnapshot<Map<String, dynamic>>>[];
            final List<QueryDocumentSnapshot<Map<String, dynamic>>> voteDocs =
                votesSnap.data?.docs ??
                    const <QueryDocumentSnapshot<Map<String, dynamic>>>[];
            for (final QueryDocumentSnapshot<Map<String, dynamic>> d
                in ideaDocs) {
              status[d.id] = (d.data()['status'] as String?) ?? 'review';
              titles[d.id] = (d.data()['title'] as String?) ?? '';
            }
            final Set<String> mine = <String>{
              for (final QueryDocumentSnapshot<Map<String, dynamic>> d
                  in voteDocs)
                if (d.data()['uid'] == uid && d.data()['ideaId'] is String)
                  d.data()['ideaId'] as String,
            };
            final List<String> ids = builtForYou(
              ideaStatusById: status,
              myVotes: mine,
              alreadySeen: _seen,
            );
            if (ids.isEmpty) return const SizedBox.shrink();
            return Padding(
              padding: const EdgeInsets.only(bottom: 14),
              child: GlassCard(
                key: const Key('built-for-you'),
                strong: true,
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    const Text('You asked, we built', style: AppText.titleMedium),
                    const SizedBox(height: 6),
                    for (final String id in ids)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 4),
                        child: Text('\u2713  ${titles[id]}', style: AppText.body),
                      ),
                    const SizedBox(height: 6),
                    TextButton(
                      key: const Key('built-for-you-thanks'),
                      onPressed: () => _dismiss(ids),
                      child: const Text('Thank you'),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }
}
