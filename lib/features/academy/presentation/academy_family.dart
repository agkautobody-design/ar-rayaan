import 'dart:async';

import 'package:flutter/material.dart' hide Text;
import '../../../app/theme/widgets/tr_text.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../app/core/notifications/prayer_notification_scheduler.dart';
import '../../../app/core/parent_pin.dart';
import '../../../app/core/providers.dart';
import '../../../app/router.dart';
import '../../../app/theme/app_colors.dart';
import '../../../app/theme/app_typography.dart';
import '../../../app/theme/widgets/focus_ring.dart';
import '../../../app/theme/widgets/glass_card.dart';
import '../../../app/theme/widgets/needs_internet_view.dart';
import '../../../app/theme/widgets/not_found_view.dart';
import '../../../app/theme/widgets/screen_header.dart';
import '../../kids/presentation/kids_corner_screen.dart';
import '../../quran/application/quran_providers.dart';
import '../../quran/domain/quran_models.dart';
import '../application/academy_reminder_providers.dart';
import '../application/child_progress_writer.dart';
import '../application/family_service.dart';
import '../application/wasia_controller.dart';
import '../domain/academy_reminders.dart';
import '../domain/children_privacy.dart';
import '../domain/learner_path.dart';
import '../domain/letters_meta.dart';
import 'widgets/active_child_banner.dart';
import 'widgets/age_band_chooser.dart';
import 'widgets/family_cloud_card.dart';
import 'widgets/parent_gate.dart';
import 'widgets/wasia_thread.dart';
import 'wasia_lessons.dart';
import '../../../app/theme/widgets/focus_safe_semantics.dart';

/// The Family Wing — parents add children, watch their growth, and speak
/// with Wasia about each child's learning.
class FamilyScreen extends ConsumerWidget {
  const FamilyScreen({super.key});

  Future<void> _addChild(BuildContext context, WidgetRef ref) async {
    if (!await requireParent(context, ref)) return;
    if (!context.mounted) return;
    final FamilyService fam = ref.read(familyServiceProvider);
    if (!await fam.hasConsent()) {
      final bool agreed = await showChildrenConsent(context);
      if (!agreed) return;
      await fam.recordConsent();
    }
    if (!context.mounted) return;
    final name = TextEditingController();
    String? problem;
    String band = FamilyService.defaultAgeBand;
    // Two children with the same name, in any age band, cannot be told apart
    // in "Who is it for?" and on the cards, so the second one is not added.
    final List<Map<String, dynamic>> existing = await fam.children();
    if (!context.mounted) return;
    String? duplicateOf(String typed) {
      final String t = typed.trim();
      final String key = (t.length > 30 ? t.substring(0, 30) : t).toLowerCase();
      for (final Map<String, dynamic> c in existing) {
        if ('${c['name']}'.trim().toLowerCase() == key) return '${c['name']}';
      }
      return null;
    }

    String dupMessage(String other) =>
        'You already have a child called $other. Please use a different '
        'name or nickname, for example add an initial.';
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (BuildContext ctx, StateSetter setInner) => AlertDialog(
          semanticLabel: 'Add a child',
          backgroundColor: const Color(0xFF0A0F18),
          title: Text('Add a child', style: AppText.titleMedium),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Semantics(label: 'First name or nickname', child: TextField(
                key: const Key('add-child-name'),
                controller: name,
                // The name box has the cursor on open, so typing is not lost.
                autofocus: true,
                maxLength: 30,
                style: AppText.body,
                decoration: InputDecoration(
                  hintText: 'First name or nickname',
                  errorText: problem,
                ),
                onChanged: (_) {
                  if (problem != null) setInner(() => problem = null);
                },
                onSubmitted: (_) {
                  final String? dup = duplicateOf(name.text);
                  if (name.text.trim().isEmpty) {
                    setInner(() => problem = 'Type a first name or a nickname.');
                  } else if (dup != null) {
                    setInner(() => problem = dupMessage(dup));
                  } else {
                    Navigator.pop(ctx, true);
                  }
                },
              )),
              Text(
                'A nickname is enough. It stays on this device only.',
                style: AppText.caption,
              ),
              const SizedBox(height: 12),
              Text('Wasia\u2019s words', style: AppText.eyebrow.copyWith(fontSize: 12)),
              const SizedBox(height: 4),
              Wrap(spacing: 8, children: <Widget>[
                for (final String b in FamilyService.ageBands)
                  ChoiceChip(
                    key: Key('add-child-band-$b'),
                    label: Text(b),
                    selected: band == b,
                    onSelected: (_) => setInner(() => band = b),
                  ),
              ]),
              Text(
                'Pick the band that fits. It is not an age. It only chooses the '
                'words Wasia uses, and you can change it later.',
                style: AppText.caption.copyWith(fontSize: 12),
              ),
            ],
          ),
          actions: [
            TextButton(
                onPressed: () => Navigator.pop(ctx, false),
                child: const Text('Cancel')),
            TextButton(
                onPressed: () {
                  // An empty name keeps the box open and says why, instead
                  // of closing it and making the parent start again.
                  if (name.text.trim().isEmpty) {
                    setInner(() => problem = 'Type a first name or a nickname.');
                    return;
                  }
                  final String? dup = duplicateOf(name.text);
                  if (dup != null) {
                    setInner(() => problem = dupMessage(dup));
                    return;
                  }
                  Navigator.pop(ctx, true);
                },
                child: const Text('Add',
                    style: TextStyle(color: AppColors.goldLight))),
          ],
        ),
      ),
    );
    if (ok == true && name.text.trim().isNotEmpty) {
      final String newId = await fam.addChild(name.text);
      await fam.setAgeBand(newId, band);
      ref.invalidate(childrenProvider);
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Watching the gate rebuilds this screen when a parent unlocks it.
    ref.watch(parentGateProvider);
    if (!ref.read(parentGateProvider.notifier).isOpen()) {
      return const FamilyLockedView();
    }
    final children = ref.watch(childrenProvider);
    return ParentGateGuard(child: Scaffold(
      backgroundColor: Colors.transparent,
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 0, 20, 32),
        children: [
          const ScreenHeader(title: 'The Family Wing', close: true),
          const ParentGateStatus(),
          Padding(
            padding: const EdgeInsets.only(left: 4, bottom: 6),
            child: Text('PARENTS \u00b7 WATCH THEM GROW', style: AppText.eyebrow),
          ),
          Padding(
            padding: const EdgeInsets.only(left: 4, bottom: 14),
            child: Text(
              'Add your children, follow their lessons and exams, and ask Wasia '
              'how to help them. Names always stay '
              'on this device. Progress stays too, unless you sign in and choose '
              'to send it to your own account. Nothing goes to any AI service, '
              'and you can delete a child at any time.',
              style: AppText.bodyMuted,
            ),
          ),
          const _PinSwitch(),
          const _HowItWorksCard(),
          const FamilyCloudCard(),
          Padding(
            padding: const EdgeInsets.only(bottom: 14),
            child: Row(
              children: <Widget>[
                Expanded(
                  child: OutlinedButton.icon(
                    key: const Key('family-lock'),
                    style: OutlinedButton.styleFrom(
                      minimumSize: const Size(0, 48),
                      foregroundColor: AppColors.goldLight,
                      side: BorderSide(
                        color: AppColors.gold.withValues(alpha: 0.5),
                      ),
                    ),
                    onPressed: () =>
                        ref.read(parentGateProvider.notifier).lock(),
                    icon: const Icon(Icons.lock_outline, size: 18),
                    label: const Text('Lock'),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  flex: 2,
                  child: OutlinedButton.icon(
                    key: const Key('child-mode-start'),
                    style: OutlinedButton.styleFrom(
                      minimumSize: const Size(0, 48),
                      foregroundColor: AppColors.goldLight,
                      side: BorderSide(
                        color: AppColors.gold.withValues(alpha: 0.5),
                      ),
                    ),
                    onPressed: () => unawaited(startChildMode(context, ref)),
                    icon: const Icon(Icons.child_care_outlined, size: 18),
                    label: const Text('Hand over to a child'),
                  ),
                ),
              ],
            ),
          ),
          // An ordinary button in the page, not a floating one: a floating
          // button sat on top of the Reminders text while scrolling.
          Padding(
            padding: const EdgeInsets.only(bottom: 14),
            child: SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                key: const Key('add-child'),
                style: FilledButton.styleFrom(
                  backgroundColor: AppColors.gold,
                  foregroundColor: const Color(0xFF0A0F18),
                  minimumSize: const Size(0, 52),
                ),
                onPressed: () => _addChild(context, ref),
                icon: const Icon(Icons.child_care_outlined, size: 20),
                label: const Text('Add child'),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(bottom: 14),
            child: GlassCard(
              key: const Key('family-listening-card'),
              onTap: () => context.push(AppRoutes.parentListening),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              child: Row(children: <Widget>[
                const Icon(Icons.favorite_border, color: AppColors.goldLight),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: <Widget>[
                    Text('How to listen to a child who is hurting',
                        style: AppText.titleMedium.copyWith(fontSize: 15)),
                    const SizedBox(height: 2),
                    Text('Bullying, school worries or something at home: what to say, what not to say, and when to get help.',
                        style: AppText.bodyMuted.copyWith(fontSize: 12)),
                  ]),
                ),
              ]),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(bottom: 14),
            child: GlassCard(
              key: const Key('family-teachers-card'),
              onTap: () => context.push(AppRoutes.teacherGuidance),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              child: Row(children: <Widget>[
                const Icon(Icons.school_outlined, color: AppColors.goldLight),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: <Widget>[
                    Text('For teachers and mentors',
                        style: AppText.titleMedium.copyWith(fontSize: 15)),
                    const SizedBox(height: 2),
                    Text('For a madrasa teacher, tutor or mentor: what to do when a student seems to be struggling or tells you something worrying.',
                        style: AppText.bodyMuted.copyWith(fontSize: 12)),
                  ]),
                ),
              ]),
            ),
          ),
          children.when(
            loading: () => const Padding(
              padding: EdgeInsets.all(40),
              child: Center(
                  child: CircularProgressIndicator(color: AppColors.gold)),
            ),
            error: (e, _) => GlassCard(
                child: Text('Could not load children.', style: AppText.bodyMuted)),
            data: (list) => Column(children: [
              if (list.isEmpty)
                GlassCard(
                  child: Text(
                    'No children added yet. Tap \u201cAdd child\u201d — then their '
                    'lessons, quiz answers, and exam scores will appear here, '
                    'and Wasia will help you coach them.',
                    style: AppText.bodyMuted,
                  ),
                ),
              for (final c in list) _ChildCard(child: c),
              const _ChildPrivacyCard(),
              const _ReminderCard(),
            ]),
          ),
        ],
      ),
    ));
  }
}

class _ChildCard extends ConsumerWidget {
  final Map<String, dynamic> child;
  const _ChildCard({required this.child});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final progress = ref.watch(progressProvider(child['id'] as String));
    final name = child['name'] as String;
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: GlassCard(
        strong: true,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(
                  backgroundColor: AppColors.gold.withValues(alpha: 0.15),
                  child: Text(name.isNotEmpty ? name[0] : '?',
                      style: const TextStyle(color: AppColors.goldLight)),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(name,
                      style: AppText.titleMedium.copyWith(fontSize: 16)),
                ),
                TextButton(
                  onPressed: () async {
                    await ref
                        .read(familyServiceProvider)
                        .setActiveChild(child['id'] as String);
                    if (context.mounted) context.go('/academy/letters');
                  },
                  child: const Text('Switch to learning',
                      style: TextStyle(color: AppColors.goldLight, fontSize: 12)),
                ),
                IconButton(
                  tooltip: 'Delete $name',
                  icon: const Icon(Icons.delete_outline,
                      size: 20, color: AppColors.goldLight),
                  onPressed: () => _confirmDelete(context, ref, name),
                ),
              ],
            ),
            const SizedBox(height: 8),
            progress.when(
              loading: () => const SizedBox.shrink(),
              error: (e, _) => const SizedBox.shrink(),
              data: (p) {
                final lessons = (p['lessons'] as Map).length;
                final exams = (p['exams'] as Map).values
                    .map((e) => Map<String, dynamic>.from(e as Map))
                    .toList();
                // Best single exam as a true percentage (score / total).
                int bestPct = 0;
                for (final e in exams) {
                  final int sc = (e['score'] as num? ?? 0).toInt();
                  final int tot = (e['total'] as num? ?? 0).toInt();
                  if (tot > 0) {
                    final int pct = (sc * 100 / tot).round();
                    if (pct > bestPct) bestPct = pct;
                  }
                }
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '$lessons / $kLettersLessonCount letters lessons \u00b7 ${exams.length} exam(s) '
                      '${exams.isNotEmpty ? '\u00b7 best $bestPct%' : ''}',
                      style: AppText.bodyMuted,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      childSummaryLine(
                        lettersDone: lessons,
                        lettersTotal: kLettersLessonCount,
                        exams: exams.length,
                      ),
                      key: Key('child-summary-${child['id']}'),
                      style: AppText.body.copyWith(fontSize: 13),
                    ),
                    const SizedBox(height: 6),
                    Text('Level: ${childLevelName(lettersDone: lessons, lettersTotal: kLettersLessonCount, exams: exams.length)}',
                        key: Key('child-level-${child['id']}'),
                        style: AppText.body.copyWith(fontSize: 13, fontWeight: FontWeight.w600)),
                    const _LastReadLine(),
                    _DoTogether(childId: child['id'] as String),
                    if (exams.isNotEmpty) ...[
                      const SizedBox(height: 6),
                      for (final e in (p['exams'] as Map).entries)
                        Builder(builder: (_) {
                          final v = Map<String, dynamic>.from(e.value as Map);
                          return Text(
                            '\u2022 ${v['score']}/${v['total']} \u00b7 ${_examTitle(e.key as String)}',
                            style: AppText.bodyMuted.copyWith(fontSize: 12),
                          );
                        }),
                    ],
                  ],
                );
              },
            ),
            const SizedBox(height: 8),
            AgeBandChooser(childId: child['id'] as String, childName: name),
            _ParentWasiaBox(childName: name),
          ],
        ),
      ),
    );
  }

  String _examTitle(String id) => id.replaceAll('-exam', '').toUpperCase();

  Future<void> _confirmDelete(
      BuildContext context, WidgetRef ref, String name) async {
    if (!await requireParent(context, ref)) return;
    if (!context.mounted) return;
    final bool? yes = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        semanticLabel: 'Delete $name?',
        backgroundColor: const Color(0xFF0A0F18),
        title: Text('Delete $name?', style: AppText.titleMedium),
        content: Text(
          'This removes $name and all of their progress from this device '
          'now. It cannot be undone.',
          style: AppText.bodyMuted,
        ),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(ctx, false),
              child: const Text('Keep')),
          TextButton(
              onPressed: () => Navigator.pop(ctx, true),
              child: const Text('Delete',
                  style: TextStyle(color: AppColors.goldLight))),
        ],
      ),
    );
    if (yes == true) {
      await ref
          .read(familyServiceProvider)
          .deleteChild(child['id'] as String);
      ref.invalidate(childrenProvider);
    }
  }
}

/// Parents speak with Wasia here. She is never given the child's name or
/// progress (see `children_privacy.dart`); a parent's own question may go to
/// the AI service only while the parent check is open.
/// One short, screen-free thing to do together, picked for the child's age
/// band and rotated by week. No score, no deadline.
class _DoTogether extends ConsumerWidget {
  const _DoTogether({required this.childId});
  final String childId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return FutureBuilder<String>(
      future: ref.read(familyServiceProvider).ageBand(childId),
      builder: (BuildContext context, AsyncSnapshot<String> snap) {
        final String band = snap.data ?? FamilyService.defaultAgeBand;
        final int week =
            DateTime.now().difference(DateTime(2026)).inDays ~/ 7;
        final FamilyActivity a = familyActivity(band, week: week);
        return Padding(
          padding: const EdgeInsets.only(top: 8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text('DO IT TOGETHER',
                  style: AppText.eyebrow.copyWith(fontSize: 12)),
              const SizedBox(height: 2),
              Text(a.title,
                  style: AppText.body
                      .copyWith(fontSize: 13, fontWeight: FontWeight.w700)),
              Text(a.body,
                  key: Key('do-together-$childId'),
                  style: AppText.bodyMuted.copyWith(fontSize: 12)),
            ],
          ),
        );
      },
    );
  }
}

class _ParentWasiaBox extends ConsumerStatefulWidget {
  final String childName;
  const _ParentWasiaBox({required this.childName});

  @override
  ConsumerState<_ParentWasiaBox> createState() => _ParentWasiaBoxState();
}

class _ParentWasiaBoxState extends ConsumerState<_ParentWasiaBox> {
  final _input = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final busy = ref.watch(wasiaParentControllerProvider).isLoading;
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      // Wasia is never told which child: the box is for general guidance, so
      // its label does not name the child either.
      Text('ASK WASIA HOW TO HELP',
          style: AppText.eyebrow.copyWith(fontSize: 12)),
      const SizedBox(height: 6),
      Row(children: [
        Expanded(
          child: Semantics(label: 'How can we practise the letters at home?', child: TextField(
            controller: _input,
            style: AppText.body.copyWith(fontSize: 13),
            decoration: const InputDecoration(
                hintText: 'How can we practise the letters at home?',
                helperText: 'Wasia is not given your child\u2019s name or '
                    'progress, so she answers in general. Please do not '
                    'type the name.',
                helperMaxLines: 3),
          )),
        ),
        const SizedBox(width: 8),
        CircleAvatar(
          backgroundColor: AppColors.gold,
          radius: 20,
          child: IconButton(tooltip: 'Send to Wasia',
            icon: busy
                ? const SizedBox(width: 14, height: 14,
                    child: CircularProgressIndicator(strokeWidth: 2,
                        color: Color(0xFF0A0F18)))
                : const Icon(Icons.send, size: 16, color: Color(0xFF0A0F18)),
            onPressed: busy
                ? null
                : () async {
                    final q = _input.text.trim();
                    if (q.isEmpty) return;
                    final bool verified =
                        ref.read(parentGateProvider.notifier).isOpen();
                    await ref.read(wasiaParentControllerProvider.notifier).ask(q,
                        persona: WasiaPersona.parent,
                        parentVerified: verified);
                    // Keep the words when Wasia could not answer, so a retry
                    // is one tap; otherwise start the next question clean.
                    if (!mounted) return;
                    if (ref.read(wasiaParentControllerProvider).notice == null) {
                      _input.clear();
                    }
                  },
          ),
        ),
      ]),
      const SizedBox(height: 8),
      const WasiaThread(parent: true),
      const SizedBox(height: 4),
      TextButton.icon(
        key: const Key('parent-listening-link'),
        style: TextButton.styleFrom(minimumSize: const Size(48, 48)),
        onPressed: () => context.push(AppRoutes.parentListening),
        icon: const Icon(Icons.favorite_border, size: 18, color: AppColors.goldLight),
        label: Text('How to listen to a child who is hurting',
            style: AppText.body.copyWith(fontSize: 13, color: AppColors.goldLight)),
      ),
    ]);
  }
}

/// The exam hall: unit exams, calm and unhurried, recorded to the child.
class ExamScreen extends ConsumerStatefulWidget {
  final String examId;
  const ExamScreen({super.key, required this.examId});

  @override
  ConsumerState<ExamScreen> createState() => _ExamScreenState();
}

class _ExamScreenState extends ConsumerState<ExamScreen> {
  int _i = 0;
  int _score = 0;
  int? _picked;
  bool _done = false;
  // Whether this result was stored for an active child. Without one the
  // exam still runs, but the result screen must not claim it was recorded.
  bool _recorded = false;

  /// With no child active (an adult learner), the best score is kept on this
  /// device only, under the exam's id. Nothing leaves the phone.
  void _keepOnDevice(String examId, int score, int total) {
    try {
      final SharedPreferences p = ref.read(sharedPreferencesProvider);
      final String key = 'ar.academy.exam.best.$examId';
      final String? old = p.getString(key);
      final int? oldScore = old == null ? null : int.tryParse(old.split('/').first);
      if (oldScore == null || score > oldScore) {
        p.setString(key, '$score/$total');
      }
    } catch (_) {}
  }

  @override
  Widget build(BuildContext context) {
    final data = ref.watch(lettersCurriculumProvider);
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: data.when(
        loading: () => const Center(
            child: CircularProgressIndicator(color: AppColors.gold)),
        error: (e, _) => Column(children: [
          const ScreenHeader(title: 'Exam', close: true),
          Expanded(
            child: NeedsInternetView(
              what: 'The exam',
              onRetry: () => ref.invalidate(lettersCurriculumProvider),
            ),
          ),
        ]),
        data: (d) {
          final exam = (d['exams'] as List<dynamic>)
              .map((e) => Map<String, dynamic>.from(e as Map))
              .firstWhere((e) => e['id'] == widget.examId,
                  orElse: () => const {});
          if (exam.isEmpty) {
            return const NotFoundView(
              message: 'That exam is not here.',
              title: 'Exam',
            );
          }
          final qs = (exam['questions'] as List<dynamic>)
              .map((e) => Map<String, dynamic>.from(e as Map))
              .toList();
          if (_done) {
            final pass = _score >= (exam['pass'] as num? ?? 7).toInt();
            return _result(pass, _score, qs.length);
          }
          final q = qs[_i];
          final options = (q['options'] as List<dynamic>).cast<String>();
          return ListView(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 32),
            children: [
              ScreenHeader(title: exam['title'] as String? ?? 'Exam', close: true),
              const ActiveChildBanner(),
              Text('QUESTION ${_i + 1} OF ${qs.length}',
                  style: AppText.eyebrow),
              const SizedBox(height: 12),
              GlassCard(
                child: Text(q['q'] as String,
                    style: AppText.body.copyWith(fontSize: 16, height: 1.5)),
              ),
              const SizedBox(height: 14),
              for (var o = 0; o < options.length; o++)
                Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: GlassCard(
                    semanticsLabel: 'Answer ${o + 1}: ${options[o]}',
                    onTap: _picked == null ? () => setState(() => _picked = o) : null,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 6),
                      child: Text(options[o],
                          textAlign: TextAlign.center,
                          // Arabic options in Amiri; English ones in the body face.
                          style: quizOptionStyle(options[o])),
                    ),
                  ),
                ),
              if (_picked != null)
                Padding(
                  padding: const EdgeInsets.only(top: 4),
                  child: Text(
                    (_picked == (q['answer'] as num).toInt()
                        ? 'Correct, ma sha Allah! '
                        : 'Not quite — ') + (q['why'] as String? ?? ''),
                    style: AppText.bodyMuted.copyWith(fontSize: 14, height: 1.5),
                  ),
                ),
              const SizedBox(height: 12),
              if (_picked != null)
                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton.icon(
                    onPressed: () async {
                      final wasCorrect =
                          _picked == (q['answer'] as num).toInt();
                      if (wasCorrect) _score++;
                      if (_i + 1 >= qs.length) {
                        unawaited(ref.read(childProgressWriterProvider).record(
                          id: widget.examId,
                          title: exam['title'] as String? ?? 'Exam',
                          kind: ChildProgressKind.exam,
                          score: percentScore(_score, qs.length),
                        ));
                        final child =
                            await ref.read(familyServiceProvider).activeChildId();
                        if (child != null) {
                          await ref.read(familyServiceProvider).recordExam(
                                child, widget.examId,
                                score: _score, total: qs.length,
                              );
                          ref.invalidate(progressProvider);
                        } else {
                          _keepOnDevice(widget.examId, _score, qs.length);
                        }
                        // Left the exam while the family record was saving.
                        if (!mounted) return;
                        setState(() {
                          _recorded = child != null;
                          _done = true;
                        });
                      } else {
                        setState(() {
                          _picked = null;
                          _i++;
                        });
                      }
                    },
                    iconAlignment: IconAlignment.end,
                    icon: const Icon(Icons.arrow_forward_ios,
                        size: 13, color: AppColors.gold),
                    label: Text(
                        _i + 1 >= qs.length ? 'See result' : 'Next',
                        style: AppText.bodyMuted),
                  ),
                ),
            ],
          );
        },
      ),
    );
  }

  Widget _result(bool pass, int score, int total) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(26),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('EXAM COMPLETE', style: AppText.eyebrow),
            const SizedBox(height: 10),
            Text('$score / $total',
                style: const TextStyle(fontFamily: 'PlayfairDisplay', fontSize: 46,
                    color: AppColors.goldLight)),
            const SizedBox(height: 8),
            Text(
              (pass
                      ? 'Passed, alhamdulillah! '
                      : 'Not yet — no sadness. Wasia says: rest, review the letters, and retake it when you are ready. Growth is patient. ') +
                  (_recorded
                      ? (pass
                          ? 'Wasia has recorded this in your child\u2019s growth (the best attempt is kept).'
                          : 'Your best attempt so far is kept in your child\u2019s growth.')
                      : 'It is saved on this device (your best attempt is kept), so you can come back to it. No child profile is needed.'),
              textAlign: TextAlign.center,
              style: AppText.bodyMuted.copyWith(height: 1.55),
            ),
            const SizedBox(height: 18),
            if (!pass)
              TextButton(
                onPressed: () => setState(() {
                  _i = 0;
                  _score = 0;
                  _picked = null;
                  _done = false;
                  _recorded = false;
                }),
                child: const Text('Retake the exam',
                    style: TextStyle(color: AppColors.goldLight)),
              ),
            TextButton(
              onPressed: () => context.go('/academy/letters'),
              child: const Text('Back to the School',
                  style: TextStyle(color: AppColors.goldLight)),
            ),
          ],
        ),
      ),
    );
  }
}


/// What a parent sees until the parent check is passed: no child names, no
/// progress.
class FamilyLockedView extends ConsumerWidget {
  const FamilyLockedView({super.key});

  /// True once a parent has chosen a PIN on this device.
  static bool _pinIsSet(WidgetRef ref) {
    try {
      return ParentPin(ref.read(sharedPreferencesProvider)).isSet;
    } catch (_) {
      return true;
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 0, 20, 32),
        children: [
          const ScreenHeader(title: 'The Family Wing', close: true),
          GlassCard(
            strong: true,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('FOR PARENTS AND GUARDIANS', style: AppText.eyebrow),
                const SizedBox(height: 8),
                if (ref.watch(parentGateTimedOutProvider)) ...<Widget>[
                  Text(
                    'It locked again after a few quiet minutes.',
                    key: const Key('family-locked-timeout'),
                    style: AppText.body.copyWith(color: AppColors.goldLight),
                  ),
                  const SizedBox(height: 6),
                ],
                Text(
                  'This area holds your children\u2019s profiles and progress. '
                  '${_pinIsSet(ref) ? 'Please enter your parent PIN to continue.' : 'Only a grown-up should open it. You can turn on a PIN inside.'}',
                  style: AppText.bodyMuted.copyWith(height: 1.5),
                ),
                const SizedBox(height: 10),
                // What is behind the question, so a visitor can tell whether
                // this is the place they came for.
                Text(
                  'Inside: add a child (a first name or nickname), follow '
                  'their Arabic-letter lessons and exams, set reminders, and '
                  'choose whether an AI service may be used for them. It is '
                  'not about marriage or family life in general. Names stay on '
                  'this device.',
                  key: const Key('family-locked-about'),
                  style: AppText.bodyMuted.copyWith(height: 1.5),
                ),
                const SizedBox(height: 14),
                FilledButton(
                  onPressed: () => requireParent(context, ref),
                  child: const Text('I am a parent or guardian'),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          // Not a parent, or looking for marriage, family life, community or
          // care for an elder: these are the doors for that.
          Padding(
            padding: const EdgeInsets.only(left: 4, bottom: 8),
            child: Text('NOT A PARENT? FAMILY AND COMMUNITY', style: AppText.eyebrow),
          ),
          GlassCard(
            child: Column(children: <Widget>[
              _FamilyDoor(
                key: const Key('family-door-life'),
                icon: Icons.handshake_outlined,
                label: 'Marriage & Family Life',
                onTap: () => context.open('/academy/family-life'),
              ),
              _FamilyDoor(
                key: const Key('family-door-community'),
                icon: Icons.people_outline,
                label: 'Community',
                onTap: () => context.go(AppRoutes.community),
              ),
              _FamilyDoor(
                key: const Key('family-door-elder'),
                icon: Icons.favorite_outline,
                label: 'Elder Care',
                onTap: () => context.open('/elder-care'),
              ),
            ]),
          ),
        ],
      ),
    );
  }
}

/// One row of the doors under the parent check.
class _FamilyDoor extends StatelessWidget {
  const _FamilyDoor({
    required this.icon,
    required this.label,
    required this.onTap,
    super.key,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return FocusSafeSemantics(
      button: true,
      label: label,
      excludeSemantics: true,
      onTap: onTap,
      child: FocusableTap(
        onTap: onTap,
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 48),
          child: Row(children: <Widget>[
            Icon(icon, color: AppColors.gold, size: 22),
            const SizedBox(width: 12),
            Expanded(child: Text(label, style: AppText.body)),
            Icon(Icons.chevron_right,
                size: 18, color: AppColors.gold.withValues(alpha: 0.6)),
          ]),
        ),
      ),
    );
  }
}

/// The consent step shown before the first child is added. True = agreed.
Future<bool> showChildrenConsent(BuildContext context) async {
  final bool? ok = await showDialog<bool>(
    context: context,
    builder: (BuildContext ctx) => const _ConsentDialog(),
  );
  return ok ?? false;
}

class _ConsentDialog extends StatefulWidget {
  const _ConsentDialog();

  @override
  State<_ConsentDialog> createState() => _ConsentDialogState();
}

class _ConsentDialogState extends State<_ConsentDialog> {
  bool _agree = false;
  bool _ai = true;
  bool _showHint = false;
  final ScrollController _scroll = ScrollController();

  @override
  void dispose() {
    _scroll.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      semanticLabel: 'I am this child\u2019s parent or guardian, and I agree.',
      backgroundColor: const Color(0xFF0A0F18),
      title: Text(kChildrenPrivacyTitle, style: AppText.titleMedium),
      // The long text scrolls; the tick box and the reason Continue is not
      // ready stay pinned below it, so they can never be clipped away.
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Scroll to read all of it.',
            key: const Key('consent-scroll-cue'),
            style: AppText.caption.copyWith(fontSize: 12),
          ),
          const SizedBox(height: 4),
          Flexible(
            child: Scrollbar(
              controller: _scroll,
              thumbVisibility: true,
              child: SingleChildScrollView(
              controller: _scroll,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  for (final String b in kChildrenPrivacyBullets)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: Text(
                        '\u2022 $b',
                        style: AppText.bodyMuted.copyWith(height: 1.45),
                      ),
                    ),
                  // A separate choice, not part of the agreement above. It starts
                  // ticked, with what is sent shown right under it; unticking
                  // it keeps Wasia teaching from the lessons.
                  CheckboxListTile(
                    key: const Key('consent-ai-choice'),
                    contentPadding: EdgeInsets.zero,
                    controlAffinity: ListTileControlAffinity.leading,
                    value: _ai,
                    onChanged: (bool? v) => setState(() => _ai = v ?? false),
                    title: Text(
                      'Wasia uses AI to answer my child\u2019s questions about a '
                      'lesson (untick to use lessons only).',
                      style: AppText.body,
                    ),
                    subtitle: Text(
                      'Only the question, the lesson text and the age band are sent; '
                      'details like e-mail or phone are removed. No name, no '
                      'progress. You can switch it off at any time.',
                      style: AppText.caption,
                    ),
                  ),
                ],
              ),
            ),
            ),
          ),
          CheckboxListTile(
            key: const Key('consent-agree'),
            contentPadding: EdgeInsets.zero,
            controlAffinity: ListTileControlAffinity.leading,
            value: _agree,
            onChanged: (bool? v) => setState(() {
              _agree = v ?? false;
              if (_agree) _showHint = false;
            }),
            title: Text(
              'I am this child\u2019s parent or guardian, and I agree.',
              style: AppText.body,
            ),
          ),
          if (_showHint && !_agree)
            Text(
              'Tick the box above to continue.',
              key: const Key('consent-hint'),
              style: AppText.bodyMuted.copyWith(color: AppColors.goldLight),
            ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context, false),
          child: const Text('Not now'),
        ),
        // Always tappable: when the box is not ticked it says why instead of
        // sitting greyed out and silent.
        TextButton(
          onPressed: _agree
              ? () async {
                  await WasiaController.setChildLlmAllowed(_ai);
                  if (context.mounted) Navigator.pop(context, true);
                }
              : () => setState(() => _showHint = true),
          child: Text(
            'Continue',
            style: TextStyle(
              color: _agree ? AppColors.goldLight : AppColors.textMuted,
            ),
          ),
        ),
      ],
    );
  }
}

/// Privacy controls at the foot of the Family Wing: the AI switch for
/// children, the full text, and delete-everything.
class _ChildPrivacyCard extends ConsumerStatefulWidget {
  const _ChildPrivacyCard();

  @override
  ConsumerState<_ChildPrivacyCard> createState() => _ChildPrivacyCardState();
}

class _ChildPrivacyCardState extends ConsumerState<_ChildPrivacyCard> {
  bool _ai = false;
  bool _asked = true;

  @override
  void initState() {
    super.initState();
    unawaited(WasiaController.childLlmAsked().then((bool v) {
      if (mounted) setState(() => _asked = v);
    }));
    unawaited(WasiaController.childLlmAllowed().then((bool v) {
      if (mounted) setState(() => _ai = v);
    }));
  }

  Future<void> _setAi(bool v) async {
    if (!await requireParent(context, ref)) return;
    await WasiaController.setChildLlmAllowed(v);
    if (mounted) {
      setState(() {
        _ai = v;
        _asked = true;
      });
    }
  }

  Future<void> _deleteAll() async {
    if (!await requireParent(context, ref)) return;
    if (!mounted) return;
    final bool? yes = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        semanticLabel: 'Delete all children?',
        backgroundColor: const Color(0xFF0A0F18),
        title: Text('Delete all children?', style: AppText.titleMedium),
        content: Text(
          'This removes every child and all progress from this device now, '
          'and withdraws your consent. It cannot be undone.',
          style: AppText.bodyMuted,
        ),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(ctx, false),
              child: const Text('Keep')),
          TextButton(
              onPressed: () => Navigator.pop(ctx, true),
              child: const Text('Delete everything',
                  style: TextStyle(color: AppColors.goldLight))),
        ],
      ),
    );
    if (yes == true) {
      await ref.read(familyServiceProvider).deleteAllChildren();
      ref.invalidate(childrenProvider);
    }
  }

  void _showPolicy() {
    showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        semanticLabel: kChildrenPrivacyTitle,
        backgroundColor: const Color(0xFF0A0F18),
        title: Text(kChildrenPrivacyTitle, style: AppText.titleMedium),
        content: SingleChildScrollView(
          child: Text(kChildrenPrivacySection.trim(),
              style: AppText.bodyMuted.copyWith(height: 1.5)),
        ),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: const Text('Close')),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('PRIVACY AND CONTROLS', style: AppText.eyebrow),
          // Families set up before the AI choice existed: asked once.
          if (!_asked) ...[
            const SizedBox(height: 8),
            Text(
              'Wasia can now use AI to answer your child\u2019s questions about '
              'a lesson. Only the question, the lesson text and the age band '
              'are sent \u2014 never a name or progress \u2014 and every '
              'reply is checked. Until you choose, Wasia uses the lessons '
              'only.',
              key: const Key('wasia-ai-once'),
              style: AppText.bodyMuted.copyWith(height: 1.45),
            ),
            Wrap(
              spacing: 8,
              children: [
                TextButton(
                  key: const Key('wasia-ai-once-on'),
                  onPressed: () => _setAi(true),
                  child: const Text('Keep AI on',
                      style: TextStyle(color: AppColors.goldLight)),
                ),
                TextButton(
                  key: const Key('wasia-ai-once-off'),
                  onPressed: () => _setAi(false),
                  child: const Text('Lessons only'),
                ),
              ],
            ),
          ],
          SwitchListTile(
            contentPadding: EdgeInsets.zero,
            value: _ai,
            onChanged: _setAi,
            title: Text('Ask the AI service for my child',
                style: AppText.body),
            subtitle: Text(
              'Off: Wasia answers a child only from the app\u2019s own lessons. '
              'On: the question the child types goes to our service and to '
              'Anthropic, an AI company, with the text of the lesson they are reading \u2014 '
              'never their name or progress. Replies are checked and say they '
              'were written with AI. You can switch this off at any time.',
              style: AppText.caption,
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Flexible(
                child: TextButton(
                  onPressed: _showPolicy,
                  child: const Text('Read the children\u2019s privacy text',
                      style:
                          TextStyle(color: AppColors.goldLight, fontSize: 12)),
                ),
              ),
              TextButton(
                onPressed: _deleteAll,
                child: const Text('Delete all',
                    style: TextStyle(color: AppColors.goldLight, fontSize: 12)),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

/// Parent-controlled, local-only Academy reminders. Both switches are off by
/// default; turning one on (and changing the time) needs the parent gate.
class _ReminderCard extends ConsumerWidget {
  const _ReminderCard();

  Future<void> _toggle(
    BuildContext context,
    WidgetRef ref,
    Future<bool> Function(bool) set,
    bool on,
  ) async {
    if (!await requireParent(context, ref)) return;
    final bool shown = await set(on);
    if (!context.mounted || !on || shown) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text(
          'Notifications are not available here, so this reminder cannot '
          'show yet.',
        ),
      ),
    );
  }

  Future<void> _pickTime(
    BuildContext context,
    WidgetRef ref,
    AcademyReminderSettings s,
  ) async {
    if (!await requireParent(context, ref)) return;
    if (!context.mounted) return;
    final TimeOfDay? t = await showTimePicker(
      context: context,
      initialTime: TimeOfDay(hour: s.hour, minute: s.minute),
    );
    if (t == null) return;
    await ref
        .read(academyReminderProvider.notifier)
        .setTime(t.hour, t.minute);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final AcademyReminderSettings s = ref.watch(academyReminderProvider);
    final PrayerNotificationScheduler sched = ref.watch(
      prayerNotificationSchedulerProvider,
    );
    final AcademyReminderController c = ref.read(
      academyReminderProvider.notifier,
    );
    final String time = MaterialLocalizations.of(context).formatTimeOfDay(
      TimeOfDay(hour: s.hour, minute: s.minute),
    );
    return GlassCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('REMINDERS', style: AppText.eyebrow),
          const SizedBox(height: 4),
          Text(
            'Off by default. One quiet notification a day at most, on this '
            'device only: nothing is sent anywhere, and it never mentions a '
            'child or counts anything.',
            style: AppText.caption,
          ),
          SwitchListTile(
            key: const ValueKey<String>('remind-lesson'),
            contentPadding: EdgeInsets.zero,
            value: s.lesson,
            onChanged: (bool v) => _toggle(context, ref, c.setLesson, v),
            title: Text('Daily lesson', style: AppText.body),
          ),
          SwitchListTile(
            key: const ValueKey<String>('remind-reviews'),
            contentPadding: EdgeInsets.zero,
            value: s.reviews,
            onChanged: (bool v) => _toggle(context, ref, c.setReviews, v),
            title: Text('Lessons ready to revisit', style: AppText.body),
            subtitle: Text(
              'Only on days when something is waiting.',
              style: AppText.caption,
            ),
          ),
          if (s.any)
            ListTile(
              key: const ValueKey<String>('remind-time'),
              contentPadding: EdgeInsets.zero,
              minVerticalPadding: 12,
              title: Text('Time: $time', style: AppText.body),
              trailing: const Icon(Icons.schedule, size: 20),
              onTap: () => _pickTime(context, ref, s),
            ),
          if (!sched.supported)
            Padding(
              padding: const EdgeInsets.only(top: 4),
              child: Text(
                'Notifications are not available on this device, so '
                'reminders cannot show here.',
                style: AppText.caption,
              ),
            ),
        ],
      ),
    );
  }
}


/// Plain answer to "how do I get this to my child's device and see how they
/// are doing?" The honest facts: profiles live on one device.
class _HowItWorksCard extends StatelessWidget {
  const _HowItWorksCard();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: GlassCard(
        key: const Key('family-how-it-works'),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text('HOW THIS WORKS', style: AppText.eyebrow),
            const SizedBox(height: 6),
            Text(
              '1. On your phone and on your child\u2019s device, sign in to the same '
              'Ar-Rayaan account (the card below).\n'
              '2. On your child\u2019s device: add the child, switch on \u201cSend my '
              'children\u2019s progress to my account\u201d, then \u201cSwitch to learning\u201d.\n'
              '3. On your phone, open the Family Wing: you see each child\u2019s level, '
              'lessons, exam scores, where they read to in the Qur\u2019an, and when '
              'they last studied.',
              style: AppText.body.copyWith(fontSize: 13, height: 1.5),
            ),
            const SizedBox(height: 6),
            Text(
              'Without signing in and switching it on, progress stays on the device '
              'the child uses and is not sent anywhere.',
              style: AppText.bodyMuted.copyWith(fontSize: 12, height: 1.5),
            ),
          ],
        ),
      ),
    );
  }
}

/// Where Qur\u2019an reading last stopped on this device.
class _LastReadLine extends ConsumerWidget {
  const _LastReadLine();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ReadingPosition? pos = ref.watch(readingPositionProvider);
    if (pos == null) {
      return Text('Qur\u2019an: nothing read yet on this device.',
          style: AppText.bodyMuted.copyWith(fontSize: 12));
    }
    final List<SurahMeta>? idx = ref.watch(quranIndexProvider).valueOrNull;
    String name = 'Surah ${pos.surah}';
    if (idx != null) {
      for (final SurahMeta m in idx) {
        if (m.number == pos.surah) {
          name = 'Surah ${m.transliteration}';
          break;
        }
      }
    }
    return Row(
      children: <Widget>[
        Expanded(
          child: Text('Qur\u2019an: last read $name, ayah ${pos.ayah} (on this device)',
              key: const Key('child-last-read'),
              style: AppText.bodyMuted.copyWith(fontSize: 12)),
        ),
        TextButton(
          onPressed: () => context.go(AppRoutes.surahAt(pos.surah, pos.ayah)),
          child: const Text('Open', style: TextStyle(color: AppColors.goldLight, fontSize: 12)),
        ),
      ],
    );
  }
}


/// Whether the Family Wing and the grown-up doors ask for a PIN. Off is fine
/// when no child uses the app; a child in Kids Corner or child mode always
/// needs one to leave, so turning it on then is offered, not required.
class _PinSwitch extends ConsumerStatefulWidget {
  const _PinSwitch();

  @override
  ConsumerState<_PinSwitch> createState() => _PinSwitchState();
}

class _PinSwitchState extends ConsumerState<_PinSwitch> {
  @override
  Widget build(BuildContext context) {
    final ParentPin pin = ParentPin(ref.read(sharedPreferencesProvider));
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: SwitchListTile(
        key: const Key('family-pin-switch'),
        contentPadding: EdgeInsets.zero,
        value: pin.isSet,
        title: const Text('Ask for a PIN to open this page'),
        subtitle: Text(
          pin.isSet
              ? 'On. Your children cannot open this page or leave Kids Corner '
                  'without it.'
              : 'Off. Turn it on if your children use this device. Kids Corner '
                  'will still ask you to choose one before it starts.',
          style: AppText.bodyMuted,
        ),
        onChanged: (bool on) async {
          if (on) {
            final bool ok = await showParentGate(context, force: true);
            if (ok) ref.read(parentGateProvider.notifier).unlock();
          } else {
            await pin.clear();
          }
          if (mounted) setState(() {});
        },
      ),
    );
  }
}
