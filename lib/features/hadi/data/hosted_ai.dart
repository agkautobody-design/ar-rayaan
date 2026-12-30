import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/core/packages/hadi_package.dart';
import '../../../app/core/packages/usage_meter.dart';
import '../application/hadi_provider.dart';
import 'groq_hadi_provider.dart' show HadiProviderException;
import 'user_knows.dart';
import 'comparative_religion.dart';
import 'hosted_cache.dart';

/// Set to true once the person allows Hādi's live answers, which send their
/// question to an outside AI service. Unset or false: nothing is sent.
const String kHadiAiConsentPref = 'ar.hadi.aiConsent.v1';

/// The hosted-AI seam for Hādi: answers out-of-library questions for people
/// on a package that allows it.
///
/// SECURITY CONTRACT (read before writing a real backend):
///  * The app holds NO provider key and NO secret. A real backend is a thin
///    HTTPS client to the owner's own server (a "proxy"). The proxy holds the
///    provider key, authenticates the user, applies the guardrail prompt,
///    and ENFORCES the package cap per user, per day and per month.
///  * The meter in the app (usage_meter.dart) is a display and a courtesy.
///    A client-side cap can be bypassed by clearing storage or patching the
///    app, so it must never be the only cap.
///  * When the proxy says the cap is reached it answers with
///    [HostedAiCapReached]; the app then falls back to the built-in library.
///
/// No real endpoint exists yet. [UnavailableHostedAi] is the default, so a
/// build without a backend behaves exactly as before.
abstract interface class HostedAi {
  /// False when no backend is configured; Hādi then never offers hosted AI.
  bool get isAvailable;

  /// Answer [request]. Throws [HostedAiCapReached] when the server's cap for
  /// this user is spent, or [HadiProviderException] for any other failure.
  Future<HostedAiReply> ask(HostedAiRequest request);
}

class HostedAiRequest {
  const HostedAiRequest({
    required this.question,
    required this.history,
    required this.package,
    required this.maxReplyChars,
    this.maxOutputTokens = kHostedMaxOutputTokens,
    this.preferSmallModel = kHostedSmallModelFirst,
    this.memory = const HostedMemory(),
    this.mode = HostedMode.islam,
    this.ageBand = '9-12',
  });

  /// The question with the app's grounding context already attached.
  final String question;
  final List<HadiMessage> history;

  /// Package id ('free' | 'plus' | 'family') so the server can apply its cap.
  /// The server must verify entitlement itself, never trust this field.
  final String package;

  /// A hint for the server; the app also shortens a longer reply.
  final int maxReplyChars;

  /// Hard cap on the reply the model may write (cost control).
  final int maxOutputTokens;

  /// Small-model-first policy: the server should try its small, cheap model
  /// and only escalate when it must. The app never names a model.
  final bool preferSmallModel;

  /// What Hādi has come to know about this person, as ids from fixed lists
  /// only (never words the person wrote). Empty when they switched noticing
  /// off, are in Private mode, or this is a child session.
  final HostedMemory memory;

  /// Which rules the service answers under.
  final HostedMode mode;

  /// The parent-set age band of the child (`5-8`, `9-12`, `13-17`). Used only
  /// in `student` mode; it is the only thing about the child that is sent.
  final String ageBand;
}

/// The two sets of rules a live answer can run under. `islam` answers from
/// the grounding passages only. `comparative` may also describe other
/// religions from general knowledge, in their own terms, and says whose view
/// each statement is; what Islam teaches still comes from the passages only.
/// `student` is Wasia, the Academy teacher, answering a child from one lesson
/// in words fitted to the child's age band.
enum HostedMode { islam, comparative, student, general }

/// The long-term memory sent with a hosted question so the answer is pitched
/// at this person and does not repeat what was already covered. Subject keys,
/// role keys and answer ids: nothing a person typed, nothing from a support,
/// health, safety or crisis exchange (UserKnows never learns those).
class HostedMemory {
  const HostedMemory({
    this.roles = const <String>[],
    this.topics = const <String>[],
    this.covered = const <String>[],
  });

  final List<String> roles;
  final List<String> topics;
  final List<String> covered;

  bool get isEmpty => roles.isEmpty && topics.isEmpty && covered.isEmpty;

  /// The strongest subjects and the most recent answers of [k].
  factory HostedMemory.from(UserKnows k) {
    final List<MapEntry<String, KnownTopic>> t = k.topics.entries.toList()
      ..sort((MapEntry<String, KnownTopic> a, MapEntry<String, KnownTopic> b) =>
          b.value.count.compareTo(a.value.count));
    final List<MapEntry<String, KnownTopic>> c = k.covered.entries.toList()
      ..sort((MapEntry<String, KnownTopic> a, MapEntry<String, KnownTopic> b) =>
          b.value.last.compareTo(a.value.last));
    return HostedMemory(
      roles: (k.roles.toList()..sort()).take(3).toList(),
      topics: t.map((MapEntry<String, KnownTopic> e) => e.key).take(6).toList(),
      covered: c.map((MapEntry<String, KnownTopic> e) => e.key).take(12).toList(),
    );
  }

  Map<String, Object> toJson() => <String, Object>{
        'roles': roles,
        'topics': topics,
        'covered': covered,
      };
}

class HostedAiReply {
  const HostedAiReply(this.text, {this.removed = 0, this.checked = false});
  final String text;

  /// Sentences the service's second check took out because it could not
  /// support them.
  final int removed;

  /// False when the second check could not run on this reply.
  final bool checked;
}

/// The server refused because this user's cap is spent.
class HostedAiCapReached extends HadiProviderException {
  const HostedAiCapReached([
    super.message = 'The AI allowance for now is used up.',
  ]);
}

/// Default: no backend. Hosted AI is not offered anywhere in the app.
class UnavailableHostedAi implements HostedAi {
  const UnavailableHostedAi();

  @override
  bool get isAvailable => false;

  @override
  Future<HostedAiReply> ask(HostedAiRequest request) {
    throw const HadiProviderException(
      'Hosted AI is not available in this version.',
    );
  }
}

/// No backend by default. A build compiled for the owner's service replaces
/// this with [HttpHostedAi] from outside the Hādi feature (see
/// app/core/hadi_ai_wiring.dart), so Hādi code never reaches the community
/// service. The server answers 503 until the owner has put a provider key on
/// it, in which case the app simply keeps using the built-in library.
final Provider<HostedAi> hostedAiProvider =
    Provider<HostedAi>((ref) => const UnavailableHostedAi());

/// The label every hosted answer carries, in the reply itself so it survives
/// saving and restoring the conversation.
const String kHostedAiLabel =
    'AI-generated, may be wrong. Check with a scholar.';

/// Extra rules sent with every hosted question, on top of Hādi's own prompt.
const String kHostedAiScopeRules =
    'This answer comes from a hosted model, outside the app\'s checked '
    'library. Give general information only. Do not issue a fatwa or rule on '
    'the user\'s own case. Do not give medical or legal advice: send them to '
    'a doctor, a lawyer or a qualified scholar. If the user may be in danger '
    'or distress, do not answer from knowledge: tell them to contact their '
    'local emergency number or a crisis line.\n';

/// Shortens [text] to at most [max] characters at a sentence end where one
/// exists, otherwise at a word. Never cuts a [[src:]] token in half.
String limitReply(String text, int max) {
  if (max <= 0 || text.length <= max) return text;
  String cut = text.substring(0, max);
  // Do not leave half an ID token.
  final int open = cut.lastIndexOf('[[');
  if (open != -1 && cut.indexOf(']]', open) == -1) cut = cut.substring(0, open);
  int end = -1;
  for (final String m in <String>['. ', '! ', '? ', '.\n']) {
    final int i = cut.lastIndexOf(m);
    if (i > end) end = i;
  }
  if (end > max ~/ 3) return cut.substring(0, end + 1).trimRight();
  final int sp = cut.lastIndexOf(' ');
  return '${(sp > 0 ? cut.substring(0, sp) : cut).trimRight()}...';
}

/// Cost controls for the hosted path.
const int kHostedMaxOutputTokens = 350;
const int kHostedMaxHistory = 4;
const int kHostedMaxQuestionChars = 500;
const int kHostedMaxPassages = 2;

/// Small-model-first policy flag (sent to the server as a hint).
const bool kHostedSmallModelFirst = true;

/// Hosted AI is for Islam-related questions only. Anything with no Islamic
/// or app word in it is out of scope and never costs a call (the library's
/// polite refusal is shown instead).
bool isHostedScope(String question) =>
    isComparativeReligion(question) || _islamicScope.hasMatch(question);

/// Like [isHostedScope], but a follow-up with no faith word of its own
/// ("why are their beliefs different?") counts when the person's last few
/// messages were about the subject. Only what the person typed is read.
bool isHostedScopeInThread(String question, List<HadiMessage> history) {
  if (isHostedScope(question)) return true;
  int seen = 0;
  for (int i = history.length - 1; i >= 0 && seen < 3; i--) {
    if (history[i].fromHadi) continue;
    seen++;
    if (isHostedScope(history[i].text)) return true;
  }
  return false;
}

/// The rules a hosted answer runs under: comparative when the thread is about
/// other faiths, Islamic grounding when it is about Islam, and the general
/// (everyday-life) rules for anything else. Safety paths and rulings never
/// get here (see the gate in the controller).
HostedMode hostedModeFor(String question, List<HadiMessage> history) =>
    isComparativeInThread(question, history)
        ? HostedMode.comparative
        : isHostedScopeInThread(question, history)
            ? HostedMode.islam
            : HostedMode.general;

/// True when the thread so far is about other faiths, so a bare follow-up
/// runs under the comparative rules.
bool isComparativeInThread(String question, List<HadiMessage> history) {
  if (isComparativeReligion(question)) return true;
  if (_islamicScope.hasMatch(question)) return false;
  int seen = 0;
  for (int i = history.length - 1; i >= 0 && seen < 3; i--) {
    if (history[i].fromHadi) continue;
    seen++;
    if (isComparativeReligion(history[i].text)) return true;
  }
  return false;
}

final RegExp _islamicScope = RegExp(
      r'\b(?:allah|islam\w*|muslims?|quran\w*|qur.an|surah|ayah|ayat|verse|'
      r'hadiths?|sunnah|sunan|prophets?|rasul|messenger|muhammad|sahaba|'
      r'companions?|seerah|sirah|caliph\w*|imam|shaykh|sheikh|scholar|fiqh|'
      r'madhhab|dua|duas|dhikr|adhkar|salah|salat|prayers?|pray|wudu|ghusl|'
      r'tayammum|fast|fasting|ramadan|eid|zakat|zakah|sadaqah|hajj|umrah|'
      r'kaaba|makkah|mecca|madinah|medina|masjid|mosque|halal|haram|jannah|'
      r'paradise|hell|jahannam|angels?|jinn|shaytan|satan|iblis|akhirah|'
      r'qiyamah|judgment|tawheed|tawhid|shirk|iman|taqwa|sabr|tawbah|'
      r'repent\w*|nikah|hijab|khutbah|jumu.?ah|jummah|adhan|azan|qibla|'
      r'sujood|ruku|rakah|rakat|tasbeeh|istighfar|barakah|ummah|dawah|'
      r'revert|convert|shahada|shahadah|arabic|adam|ibrahim|abraham|musa|'
      r'moses|isa|jesus|yusuf|joseph|nuh|noah|maryam|mary|dawud|sulaiman)\b',
      caseSensitive: false,
    );

/// True for a question that asks what is permitted, forbidden or required.
/// Those go to a scholar, never to a hosted model, even when the library has
/// no entry (the library says so and points to Our Sources).
bool isRulingShaped(String question) => RegExp(
      r'\b(?:halal|haram|permissible|permitted|allowed|forbidden|prohibited|'
      r'lawful|unlawful|makruh|mustahabb?|wajib|fard|fatwa|fatwah|ruling|'
      r'sin|sinful|obligatory|valid|invalid|can i|may i|should i|must i|'
      r'am i allowed|do i have to)\b',
      caseSensitive: false,
    ).hasMatch(question);

/// Adapts a [HostedAi] backend to the provider contract the controller
/// already uses, so a hosted reply goes through the same checks (reference
/// verifier, ruling filter) as any live reply.
///
/// Cost order: a saved answer for the same question first (no call, nothing
/// counted), then the backend with a short request (last few messages only,
/// hard token cap, small-model-first hint). A failed call gives the count
/// back and saves nothing.
class HostedHadiProvider implements HadiProvider {
  HostedHadiProvider({
    required this.backend,
    required this.meter,
    required this.package,
    required this.limits,
    this.cache,
    this.cacheKey = '',
    this.memory = const HostedMemory(),
    this.mode = HostedMode.islam,
  });

  /// See [HostedAiRequest.memory].
  final HostedMemory memory;

  /// See [HostedAiRequest.mode].
  final HostedMode mode;

  final HostedAi backend;
  final UsageMeter meter;
  final HadiPackage package;
  final HadiPackageLimits limits;
  final HostedAnswerCache? cache;

  /// Normalised question (plus anything that changes the answer, such as the
  /// school of law). Empty means: do not cache this one.
  final String cacheKey;

  /// True when the last [ask] was served from the saved answers.
  bool servedFromCache = false;

  /// What the service's second check did to the last live reply: how many
  /// sentences it removed, and whether it ran at all. Zero and false for an
  /// answer served from the saved ones (it was checked when first made).
  int lastRemoved = 0;
  bool lastChecked = false;

  @override
  Future<String> ask(String question, List<HadiMessage> history) async {
    servedFromCache = false;
    lastRemoved = 0;
    lastChecked = false;
    final String? saved = cache?.get(cacheKey);
    if (saved != null) {
      servedFromCache = true;
      return saved;
    }
    if (!await meter.tryConsume(limits)) {
      throw const HostedAiCapReached();
    }
    try {
      final HostedAiReply r = await backend.ask(
        HostedAiRequest(
          question: question,
          history: history.length > kHostedMaxHistory
              ? history.sublist(history.length - kHostedMaxHistory)
              : history,
          package: package.name,
          maxReplyChars: limits.maxReplyChars,
          memory: memory,
          mode: mode,
        ),
      );
      lastRemoved = r.removed;
      lastChecked = r.checked;
      await cache?.put(cacheKey, r.text);
      return r.text;
    } catch (_) {
      await meter.refund();
      rethrow;
    }
  }
}
