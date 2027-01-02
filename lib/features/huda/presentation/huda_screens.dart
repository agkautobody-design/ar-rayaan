import 'dart:convert';

import 'package:flutter/gestures.dart' show PointerDeviceKind;
import 'package:flutter/material.dart' hide Text;
import '../../../app/theme/widgets/tr_text.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/core/scholar_review.dart';
import '../../../app/router.dart';
import '../../../app/theme/app_colors.dart';
import '../../../app/theme/app_typography.dart';
import '../../../app/theme/widgets/glass_card.dart';
import '../../../app/theme/widgets/screen_header.dart';
import '../../../app/core/content/content_sync.dart';
import '../../../app/core/storage/safe_prefs.dart';
import '../../downloads/presentation/pack_save_row.dart';
import '../../share/application/share_service.dart';
import '../../share/presentation/share_actions.dart';
import '../domain/guide_glossary.dart';

/// One thing a person says or recites in a guide. The Arabic is copied by
/// tool/guide_recitations.py from the cited primary text (a hadith in the
/// hadith corpus or an ayah of quran.json), never typed by hand. A
/// recitation whose wording could not be verified has [status] `unverified`
/// and no Arabic.
class GuideRecitation {
  final String when;
  final String status;
  final String? arabic;
  final String? translit;
  final String meaning;
  final List<String> sources;
  final String? note;
  final bool needsScholarReview;

  const GuideRecitation({
    required this.when,
    required this.status,
    required this.meaning,
    required this.sources,
    this.arabic,
    this.translit,
    this.note,
    this.needsScholarReview = false,
  });

  bool get isVerified => status == 'verified';

  factory GuideRecitation.fromJson(Map<String, dynamic> j) => GuideRecitation(
        when: j['when'] as String,
        status: j['status'] as String? ?? 'unverified',
        arabic: j['arabic'] as String?,
        translit: j['translit'] as String?,
        meaning: j['meaning'] as String? ?? '',
        sources: ((j['sources'] as List<dynamic>?) ?? const <dynamic>[]).cast<String>(),
        note: j['note'] as String?,
        needsScholarReview: j['needsScholarReview'] as bool? ?? false,
      );
}

/// A photo that shows one step of a guide (assets/guides/art/<file>).
class GuideArt {
  /// Index into [Guide.steps] the photo sits under.
  final int step;
  final String file;

  /// Short words under the photo; also read aloud by screen readers.
  final String caption;

  /// Two or three words under the small photo ("Man, takbir"). Empty: the
  /// caption is shown instead.
  final String label;

  const GuideArt({
    required this.step,
    required this.file,
    required this.caption,
    this.label = '',
  });

  factory GuideArt.fromJson(Map<String, dynamic> j) => GuideArt(
        step: j['step'] as int,
        file: j['file'] as String,
        caption: j['caption'] as String,
        label: j['label'] as String? ?? '',
      );

  String get asset => 'assets/guides/art/$file';
}

class Guide {
  final String id;
  final String category;
  final String title;
  final String subtitle;
  final List<String> steps;
  final List<String> sources;
  final String? madhhabNote;

  /// Show the Qiyam/Ruku/Sujud/Julus strip (only guides of the prayer's
  /// own movements set this in guides.json).
  final bool showPositions;

  /// Optional "GO DEEPER" block: keys why / evidence / commonMistakes.
  /// Comes from the guide's own JSON — nothing is hard-coded per title.
  final Map<String, String>? goDeeper;

  /// What the person says or recites in this guide (may be empty).
  final List<GuideRecitation> recitations;

  /// Photos that show the steps (may be empty).
  final List<GuideArt> art;

  const Guide({
    required this.id,
    required this.category,
    required this.title,
    required this.subtitle,
    required this.steps,
    required this.sources,
    this.madhhabNote,
    this.showPositions = false,
    this.goDeeper,
    this.recitations = const <GuideRecitation>[],
    this.art = const <GuideArt>[],
  });

  factory Guide.fromJson(Map<String, dynamic> j) => Guide(
        id: j['id'] as String,
        category: j['category'] as String,
        title: j['title'] as String,
        subtitle: j['subtitle'] as String,
        steps: (j['steps'] as List<dynamic>).cast<String>(),
        sources: (j['sources'] as List<dynamic>).cast<String>(),
        madhhabNote: j['madhhabNote'] as String?,
        showPositions: j['showPositions'] as bool? ?? false,
        goDeeper: (j['goDeeper'] as Map<String, dynamic>?)
            ?.map((String k, dynamic v) => MapEntry<String, String>(k, '$v')),
        recitations: ((j['recitations'] as List<dynamic>?) ?? const <dynamic>[])
            .map((dynamic e) => GuideRecitation.fromJson(e as Map<String, dynamic>))
            .toList(),
        art: ((j['art'] as List<dynamic>?) ?? const <dynamic>[])
            .map((dynamic e) => GuideArt.fromJson(e as Map<String, dynamic>))
            .toList(),
      );
}

/// The heading a guide is filed under. The shipped pack files the Nikah and
/// the New Baby guides under "The Last Day" (a data label shared with the
/// funeral guides), which read as a wrong title on those two pages. Relabel
/// them here without touching the checksummed pack.
String guideCategoryLabel(String id, String category) =>
    (id == 'huda-nikah' || id == 'huda-baby') ? 'Family & Life Events' : category;

final guidesProvider = FutureProvider<List<Guide>>((ref) {
  // A remote pack that does not parse falls back to the bundled one.
  return ContentSync.loadParsed<List<Guide>>('guides/guides.json', (raw) {
    final list = json.decode(raw) as List<dynamic>;
    return list.map((e) => Guide.fromJson(e as Map<String, dynamic>)).toList();
  });
});

class HudaScreen extends ConsumerWidget {
  const HudaScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final guides = ref.watch(guidesProvider);
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: guides.when(
        loading: () => const Center(
          child: CircularProgressIndicator(color: AppColors.gold),
        ),
        error: (e, _) => Center(
          child: Text('Could not load the guides.', style: AppText.bodyMuted),
        ),
        data: (all) {
          final cats = <String>[];
          for (final g in all) {
            final String c = guideCategoryLabel(g.id, g.category);
            if (!cats.contains(c)) cats.add(c);
          }
          return ListView(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 32),
            children: [
              const ScreenHeader(title: 'Huda', close: true),
              const ScholarReviewNote(
                reviewKey: 'huda',
                padding: EdgeInsets.only(left: 4, bottom: 8),
              ),
              Padding(
                padding: const EdgeInsets.only(left: 4, bottom: 4),
                child: Text('GUIDES IN THE PROPHET\u2019S WAY', style: AppText.eyebrow),
              ),
              // Browser only: save the guides for offline use.
              const PackSaveRow(packIds: <String>['text-guides']),
              for (final cat in cats) ...[
                Padding(
                  padding: const EdgeInsets.fromLTRB(4, 18, 4, 8),
                  child: Text(cat.toUpperCase(), style: AppText.eyebrow),
                ),
                for (final g in all.where((x) => guideCategoryLabel(x.id, x.category) == cat))
                  Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: GlassCard(
                      blur: false,
                      onTap: () =>
                          context.go(
                        '${AppRoutes.hudaGuide}?id=${Uri.encodeQueryComponent(g.id)}',
                        extra: g,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(g.title, style: AppText.titleMedium),
                          const SizedBox(height: 3),
                          Text(g.subtitle, style: AppText.bodyMuted),
                        ],
                      ),
                    ),
                  ),
              ],
            ],
          );
        },
      ),
    );
  }
}

/// Route-level wrapper for /huda/guide. It resolves the guide from its id
/// (the `?id=` query parameter) via [guidesProvider], so the page survives
/// a browser reload or a deep link — navigation `extra` is only a fast
/// path and is lost on reload.
class GuideRouteScreen extends ConsumerWidget {
  const GuideRouteScreen({super.key, this.guideId, this.guide});

  final String? guideId;
  final Guide? guide;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final Guide? given = guide;
    if (given != null) return GuideScreen(guide: given);
    final AsyncValue<List<Guide>> guides = ref.watch(guidesProvider);
    return guides.when(
      loading: () => const Scaffold(
        backgroundColor: Colors.transparent,
        body: Center(child: CircularProgressIndicator(color: AppColors.gold)),
      ),
      error: (Object e, StackTrace _) => Scaffold(
        backgroundColor: Colors.transparent,
        body: Center(
          child: Text('Could not load this guide.', style: AppText.bodyMuted),
        ),
      ),
      data: (List<Guide> all) {
        for (final Guide g in all) {
          if (g.id == guideId) return GuideScreen(guide: g);
        }
        return Scaffold(
          backgroundColor: Colors.transparent,
          body: ListView(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 32),
            children: <Widget>[
              const ScreenHeader(title: 'Huda', close: true),
              Text('That guide could not be found.', style: AppText.bodyMuted),
              const SizedBox(height: 12),
              TextButton(
                onPressed: () => context.go(AppRoutes.huda),
                child: const Text('Back to all guides'),
              ),
            ],
          ),
        );
      },
    );
  }
}

class GuideScreen extends StatelessWidget {
  final Guide guide;
  const GuideScreen({super.key, required this.guide});

  /// "Words in this guide": plain, literal glosses for the terms the guide
  /// uses (see guide_glossary.dart). Empty when the guide uses none.
  List<Widget> _glossaryBlock() {
    final List<GlossaryEntry> words = glossaryFor(<String>[
      guide.title,
      guide.subtitle,
      ...guide.steps,
      if (guide.madhhabNote != null) guide.madhhabNote!,
      ...?guide.goDeeper?.values,
    ].join('\n'));
    if (words.isEmpty) return const <Widget>[];
    return <Widget>[
      const SizedBox(height: 12),
      GlassCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text('WORDS IN THIS GUIDE', style: AppText.eyebrow),
            const SizedBox(height: 6),
            for (final GlossaryEntry w in words)
              Padding(
                padding: const EdgeInsets.only(bottom: 3),
                child: Text(
                  '${w.term} — ${w.gloss}',
                  style: AppText.bodyMuted.copyWith(fontSize: 13, height: 1.4),
                ),
              ),
          ],
        ),
      ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 0, 20, 32),
        children: [
          ScreenHeader(
            title: guideCategoryLabel(guide.id, guide.category),
            close: true,
          ),
          const SizedBox(height: 6),
          Text(
            guide.title,
            style: const TextStyle(
              fontFamily: 'PlayfairDisplay',
              fontSize: 24,
              fontWeight: FontWeight.w600,
              color: AppColors.goldLight,
            ),
          ),
          const SizedBox(height: 4),
          Text(guide.subtitle, style: AppText.bodyMuted),
          const SizedBox(height: 8),
          ScholarReviewNote(reviewKey: 'huda.guide.${guide.id}'),
          Align(
            alignment: AlignmentDirectional.centerEnd,
            // The guide's own title, steps and sources, with the review label.
            child: ShareButton(
              doc: ShareDoc.guide(
                title: guide.title,
                subtitle: guide.subtitle,
                steps: guide.steps,
                sources: guide.sources,
                reviewKey: 'huda.guide.${guide.id}',
              ),
              subject: 'this guide',
            ),
          ),
          ..._glossaryBlock(),
          if (guide.showPositions) ...[
            const SizedBox(height: 14),
            Container(
              padding: const EdgeInsets.symmetric(vertical: 10),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: AppColors.gold.withValues(alpha: 0.3)),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: const [
                  Expanded(child: _Pos(label: 'Qiyam', detail: 'standing')),
                  Expanded(child: _Pos(label: 'Ruku', detail: 'bowing')),
                  Expanded(child: _Pos(label: 'Sujud', detail: 'prostration')),
                  Expanded(child: _Pos(label: 'Julus', detail: 'sitting')),
                ],
              ),
            ),
          ],
          if (guide.goDeeper != null && guide.goDeeper!.isNotEmpty) ...[
            const SizedBox(height: 10),
            GlassCard(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text('GO DEEPER', style: AppText.eyebrow),
                const SizedBox(height: 6),
                Text(
                  <String>[
                    if (guide.goDeeper!['why'] != null)
                      'WHY: ${guide.goDeeper!['why']}',
                    if (guide.goDeeper!['evidence'] != null)
                      'EVIDENCE: ${guide.goDeeper!['evidence']}',
                    if (guide.goDeeper!['commonMistakes'] != null)
                      'COMMON MISTAKES: ${guide.goDeeper!['commonMistakes']}',
                  ].join('\n'),
                  style: AppText.bodyMuted.copyWith(height: 1.6, fontSize: 12),
                ),
              ]),
            ),
          ],
          if (guide.art.any((GuideArt g) => _artAudienceOf(g).isNotEmpty)) ...[
            const SizedBox(height: 14),
            const _AudienceSwitch(),
          ],
          const SizedBox(height: 18),
          for (var i = 0; i < guide.steps.length; i++) ...[
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 22,
                  height: 22,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: AppColors.gold.withValues(alpha: 0.5),
                    ),
                  ),
                  child: Text(
                    '${i + 1}',
                    style: TextStyle(
                      fontSize: 12,
                      color: AppColors.goldLight,
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.only(top: 1),
                    child: Text(
                      guide.steps[i],
                      style: AppText.body.copyWith(height: 1.55, fontSize: 13.5),
                    ),
                  ),
                ),
              ],
            ),
            if (guide.art.any((GuideArt g) => g.step == i))
              ValueListenableBuilder<String>(
                valueListenable: _artAudience,
                builder: (BuildContext c, String who, Widget? _) {
                  final List<GuideArt> shown = guide.art
                      .where((GuideArt g) =>
                          g.step == i &&
                          (_artAudienceOf(g).isEmpty ||
                              _artAudienceOf(g) == who))
                      .toList();
                  return shown.isEmpty
                      ? const SizedBox.shrink()
                      : _ArtStrip(art: shown);
                },
              ),
            if (i < guide.steps.length - 1)
              Padding(
                padding: const EdgeInsets.only(left: 10, top: 4, bottom: 8),
                child: Container(
                  width: 1,
                  height: 10,
                  color: AppColors.gold.withValues(alpha: 0.25),
                ),
              )
            else
              const SizedBox(height: 16),
          ],
          if (guide.recitations.isNotEmpty) ...[
            _RecitationsCard(items: guide.recitations),
            const SizedBox(height: 12),
          ],
          if (guide.madhhabNote != null) ...[
            GlassCard(
              strong: true,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('MADHHAB NOTE', style: AppText.eyebrow),
                  const SizedBox(height: 6),
                  ScholarReviewNote(
                    reviewKey: 'huda.madhhab.${guide.id}',
                    padding: const EdgeInsets.only(bottom: 6),
                  ),
                  Text(
                    guide.madhhabNote!,
                    style: AppText.bodyMuted.copyWith(height: 1.5),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
          ],
          GlassCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('SOURCES', style: AppText.eyebrow),
                const SizedBox(height: 6),
                for (final s in guide.sources)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 3),
                    child: Text(s, style: AppText.bodyMuted),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// "WHAT YOU SAY": the Arabic, a transliteration and the meaning of each
/// thing recited in the guide, with its source. The Arabic is shown only
/// when it was verified against the cited text.
class _RecitationsCard extends StatelessWidget {
  final List<GuideRecitation> items;
  const _RecitationsCard({required this.items});

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      strong: true,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text('WHAT YOU SAY', style: AppText.eyebrow),
          const SizedBox(height: 4),
          const ScholarReviewNote(
            reviewKey: 'huda.guide',
            padding: EdgeInsets.only(bottom: 4),
          ),
          Text(
            'The Arabic is copied from the cited source. The transliteration and '
            'meaning are learning aids and have not yet been reviewed by a scholar.',
            style: AppText.bodyMuted.copyWith(fontSize: 12, height: 1.4),
          ),
          for (final GuideRecitation r in items) ...<Widget>[
            const SizedBox(height: 14),
            Text(r.when, style: AppText.bodyMuted.copyWith(fontSize: 12.5)),
            const SizedBox(height: 6),
            if (r.isVerified && r.arabic != null)
              SizedBox(
                width: double.infinity,
                child: Text(
                  r.arabic!,
                  textAlign: TextAlign.right,
                  textDirection: TextDirection.rtl,
                  style: AppText.arabicLarge.copyWith(fontSize: 22, height: 2.0),
                ),
              ),
            if (r.isVerified && r.translit != null) ...<Widget>[
              const SizedBox(height: 6),
              Text(
                r.translit!,
                style: AppText.body.copyWith(
                  fontSize: 13,
                  height: 1.5,
                  fontStyle: FontStyle.italic,
                ),
              ),
            ],
            const SizedBox(height: 4),
            Text(r.meaning, style: AppText.body.copyWith(fontSize: 13, height: 1.5)),
            if (!r.isVerified) ...<Widget>[
              const SizedBox(height: 4),
              Text(
                'Not verified: ${r.note ?? 'the wording was not checked against a source.'}',
                style: AppText.bodyMuted.copyWith(fontSize: 12, height: 1.4),
              ),
            ] else if (r.note != null) ...<Widget>[
              const SizedBox(height: 4),
              Text(r.note!, style: AppText.bodyMuted.copyWith(fontSize: 12, height: 1.4)),
            ],
            if (r.sources.isNotEmpty) ...<Widget>[
              const SizedBox(height: 4),
              Text(
                'Source: ${r.sources.join('; ')}',
                style: AppText.bodyMuted.copyWith(fontSize: 12, height: 1.4),
              ),
            ],
          ],
        ],
      ),
    );
  }
}

class _Pos extends StatelessWidget {
  final String label;
  final String detail;
  const _Pos({required this.label, required this.detail});

  @override
  Widget build(BuildContext context) {
    return Column(children: [
      Container(
        width: 44, height: 44,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(color: AppColors.gold.withValues(alpha: 0.5)),
        ),
        child: Text(label[0],
            style: const TextStyle(color: AppColors.goldLight, fontSize: 18)),
      ),
      const SizedBox(height: 3),
      Text(label,
          textAlign: TextAlign.center,
          style: const TextStyle(fontSize: 12, color: AppColors.sand)),
      Text(detail,
          textAlign: TextAlign.center,
          style: const TextStyle(fontSize: 12, color: AppColors.sand)),
    ]);
  }
}


/// Small photos in one swipeable row under a guide step. Tap one to see it
/// large with its full caption.
class _ArtStrip extends StatelessWidget {
  final List<GuideArt> art;
  const _ArtStrip({required this.art});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 32, top: 10),
      child: SizedBox(
        height: 186,
        child: ScrollConfiguration(
          behavior: ScrollConfiguration.of(context).copyWith(
            dragDevices: <PointerDeviceKind>{
              PointerDeviceKind.touch,
              PointerDeviceKind.mouse,
              PointerDeviceKind.trackpad,
            },
          ),
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: art.length,
            separatorBuilder: (_, __) => const SizedBox(width: 10),
            itemBuilder: (BuildContext c, int n) {
              final GuideArt a = art[n];
              return Semantics(
                button: true,
                label: '${a.caption}. Tap to enlarge.',
                excludeSemantics: true,
                child: InkWell(
                  borderRadius: BorderRadius.circular(12),
                  onTap: () => _showArtLarge(c, a),
                  child: SizedBox(
                    width: 140,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: SizedBox(
                            width: 140,
                            height: 140,
                            child: Image.asset(
                              a.asset,
                              fit: BoxFit.cover,
                              cacheWidth: 420,
                              errorBuilder: (_, __, ___) => const SizedBox.shrink(),
                            ),
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          a.label.isNotEmpty ? a.label : a.caption,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: AppText.bodyMuted.copyWith(fontSize: 11.5),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}

void _showArtLarge(BuildContext context, GuideArt a) {
  showDialog<void>(
    context: context,
    builder: (BuildContext c) => Dialog(
      backgroundColor: Colors.black,
      insetPadding: const EdgeInsets.all(12),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          Flexible(
            child: InteractiveViewer(
              child: Image.asset(a.asset, fit: BoxFit.contain),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
            child: Text(
              a.caption,
              textAlign: TextAlign.center,
              style: AppText.body.copyWith(fontSize: 13.5, height: 1.4),
            ),
          ),
          TextButton(
            onPressed: () => Navigator.of(c).pop(),
            child: const Text('Close'),
          ),
        ],
      ),
    ),
  );
}

/// Which set of prayer photos is showing: 'man' or 'woman'. Remembered.
final ValueNotifier<String> _artAudience = ValueNotifier<String>('man');
const String _artAudienceKey = 'huda.art.audience';

/// 'man' or 'woman' for a photo made for one of them (from its file name),
/// '' for a photo everyone sees.
String _artAudienceOf(GuideArt a) {
  if (a.file.startsWith('prayer-man-')) return 'man';
  if (a.file.startsWith('prayer-woman-')) return 'woman';
  return '';
}

/// Men / Women switch above the steps, so only one set of photos shows.
class _AudienceSwitch extends StatefulWidget {
  const _AudienceSwitch();

  @override
  State<_AudienceSwitch> createState() => _AudienceSwitchState();
}

class _AudienceSwitchState extends State<_AudienceSwitch> {
  @override
  void initState() {
    super.initState();
    SafePrefs.open().then((p) {
      final String? v = p.getString(_artAudienceKey);
      if (v != null && (v == 'man' || v == 'woman')) _artAudience.value = v;
    });
  }

  Future<void> _pick(String who) async {
    _artAudience.value = who;
    try {
      final p = await SafePrefs.open();
      await p.setString(_artAudienceKey, who);
    } catch (_) {}
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<String>(
      valueListenable: _artAudience,
      builder: (BuildContext c, String who, Widget? _) {
        Widget chip(String id, String label) {
          final bool on = who == id;
          return Expanded(
            child: Semantics(
              button: true,
              selected: on,
              label: 'Show photos for $label',
              excludeSemantics: true,
              child: InkWell(
                borderRadius: BorderRadius.circular(10),
                onTap: () => _pick(id),
                child: Container(
                  height: 40,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    color: on ? AppColors.gold.withValues(alpha: 0.18) : null,
                    border: Border.all(
                      color: AppColors.gold.withValues(alpha: on ? 0.8 : 0.3),
                    ),
                  ),
                  child: Text(
                    label,
                    style: TextStyle(
                      fontSize: 14,
                      color: on ? AppColors.goldLight : null,
                    ),
                  ),
                ),
              ),
            ),
          );
        }

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text('PHOTOS FOR', style: AppText.eyebrow),
            const SizedBox(height: 6),
            Row(children: <Widget>[
              chip('man', 'Men'),
              const SizedBox(width: 10),
              chip('woman', 'Women'),
            ]),
          ],
        );
      },
    );
  }
}
