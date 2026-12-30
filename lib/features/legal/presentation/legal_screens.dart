import 'package:flutter/material.dart' hide Text;
import '../../../app/theme/widgets/tr_text.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/theme/app_colors.dart';
import '../../../app/theme/app_typography.dart';
import '../../../app/theme/widgets/gold_button.dart';
import '../../academy/domain/children_privacy.dart';
import '../../auth/application/auth_providers.dart';
import '../legal_routes.dart';

/// Shown at the top of both documents.
const String kLegalDraftNotice = 'Last updated: December 30, 2026.';

/// What the contact address says until the owner publishes a real one
/// (docs/OWNER_ACTIONS.md, item 6). Never invent an address here.
const String kLegalContactPending =
    'support@rhwktech.com';

class LegalSection {
  const LegalSection(this.heading, this.body);
  final String heading;
  final String body;
}

/// Who the app belongs to, as the owner stated it (Oct 2026). Only the name
/// of the business and of the owner: no address, number or company status is
/// given because none has been published. Never add one here.
const String kLegalWhoWeAre =
    'Ar-Rayaan is an app of RHW Tech Inc. (RHW Technologies), in Ontario, '
    'Canada. The owner is Abdul G Khokhar. Where these pages say “we” or '
    '“us”, they mean RHW Tech Inc.';

const List<LegalSection> kTermsSections = <LegalSection>[
  LegalSection('Who we are', kLegalWhoWeAre),
  LegalSection(
    'What Ar-Rayaan is',
    'Ar-Rayaan is a study and reflection companion: Qur\'an, hadith, '
        'supplications, prayer-time tools, learning material and stories. '
        'It is not a religious authority.',
  ),
  LegalSection(
    'Not a source of fatwa',
    'Nothing in the app, including answers from Hadi, the Majlis or any '
        'calculator, is a fatwa or a ruling for your situation. For rulings '
        'on worship, family, finance, health or any personal matter, ask a '
        'qualified scholar. Calculated prayer times and Zakat amounts are '
        'aids; check them against your local mosque or scholar.',
  ),
  LegalSection(
    'Not medical, mental-health or emergency help',
    'The app is not a medical or counselling service. If you or someone '
        'else is in danger, contact your local emergency number or a crisis '
        'line straight away. Sakina lists help lines by country, but the app '
        'cannot call for help on your behalf.',
  ),
  LegalSection(
    'Who may use the app',
    'Ar-Rayaan is for people aged 13 or over (or the age of digital '
        'consent where you live) who create an account themselves. Younger '
        'children use the app only through a parent or guardian, who sets '
        'up a child\u2019s learning profile in the Family Wing; a child never '
        'needs an account.',
  ),
  LegalSection(
    'Google services at start-up',
    'When this version of the app is connected to our Firebase project '
        '(Google), the Firebase software starts every time the app opens, '
        'before you sign in or send anything. We do not send your reading, '
        'progress or messages at that point, but Google can see your IP '
        'address if the software contacts its servers. Firebase is used for '
        'accounts, Hadi answer reports, online game tables (open to '
        'everyone, children included, with no name or chat), the Majlis community '
        'forum, community-map submissions and beta feedback reports.',
  ),
  LegalSection(
    'Your account',
    'You are responsible for what you do with your account and for keeping '
        'your password private. You can delete your account at any time '
        'from the Delete account screen. An account only identifies you '
        'when you sign in: your progress, bookmarks and settings are kept on '
        'your device and are not backed up to the account (the one exception '
        'is what Hādi notices about you, described below), so clearing the '
        'app\u2019s data removes them.',
  ),
  LegalSection(
    'The Majlis (community)',
    'The Majlis is the community forum: the open Courtyard and one room '
        'per community (your country plus the city or area you choose). '
        'Posts in it are public and shown with the display name you '
        'choose. They are not reviewed before they appear. Do not post '
        'anything unlawful, abusive, hateful, deceptive, or that shares '
        'private information about other people, and do not claim to be '
        'Ar-Rayaan, its staff or a scholar. Posts can be reported and may '
        'be removed. You can delete your own posts, and your own thread '
        'while you are its only poster; moderators can remove anything. '
        'The Ask a Scholar and Ask a Professional rooms are answered by '
        'volunteers the founder has verified (shown with a badge). Their '
        'answers are general guidance given freely: not a fatwa, and not '
        'medical, legal, financial or psychological advice for your case. '
        'In an emergency, contact your local emergency services. You are '
        'responsible for what you post.',
  ),
  LegalSection(
    'Content and accuracy',
    'We work to keep Qur\'an, hadith and other religious content accurate '
        'and to cite sources, but errors can occur. If you find one, please '
        'tell us so it can be corrected.',
  ),
  LegalSection(
    'No warranties',
    'Except as the law requires otherwise, Ar-Rayaan is provided as is and as available. We make no warranty that it will be accurate, uninterrupted, secure or fit for a particular purpose.',
  ),
  LegalSection(
    'Limit of our liability',
    'To the extent the law allows, RHW Tech Inc. and its directors, officers, employees and contractors are not liable for indirect, incidental, special or consequential loss, or for lost profits, revenue or data. Our total liability for any claim about Ar-Rayaan is limited to the greater of what you paid us in the 12 months before the claim and CA\$100.',
  ),
  LegalSection(
    'Your responsibility',
    'If you break these terms or misuse Ar-Rayaan and someone makes a claim against us because of it, you agree to cover our reasonable losses and costs from that claim, to the extent the law allows.',
  ),
  LegalSection(
    'Your legal rights',
    'Nothing in these terms removes or limits a right or remedy that the law does not allow to be removed or limited, including your rights under consumer protection law, or liability for death, personal injury or deliberate or grossly careless conduct where the law does not allow it to be excluded.',
  ),
  LegalSection(
    'Governing law',
    'These terms are governed by the laws of Ontario and the federal laws of Canada that apply there. Disputes go to the courts of Ontario, unless the law where you live gives you the right to use your local courts or laws.',
  ),
  LegalSection(
    'Changes and contact',
    'These terms may change; the version shown here is the one that '
        'applies. Contact address: $kLegalContactPending.',
  ),
];

const List<LegalSection> kPrivacySections = <LegalSection>[
  LegalSection('Who we are', kLegalWhoWeAre),
  LegalSection(
    'What stays on your device',
    'Your settings, bookmarks, progress, reflections and any AI key you '
        'enter are stored on your device. Hadi conversations are not saved: '
        'they are kept in memory while you chat and are gone when you close '
        'the app or start a new conversation. You can clear the rest by '
        'clearing the app\'s data or by removing the key in Hadi settings.',
  ),
  LegalSection(
    'Hadi and AI providers',
    'Hadi can answer from an offline library that never leaves your device. '
        'If you add your own key for an AI provider (for example Groq, '
        'OpenRouter or xAI), your key and the messages in your conversation '
        'are sent to that provider to produce an answer, under their terms '
        'and privacy policy. Messages that look like a personal crisis are '
        'answered on the device and are not sent to any provider or saved.',
  ),
  LegalSection(
    'Live AI answers',
    'Only if you allow it: when the built-in library has no answer, your '
        'question, the recent conversation and a short summary of what Hādi has '
        'noticed about you go through Ar-Rayaan\'s service to Anthropic, which '
        'writes the reply. We require it to protect the information and use it '
        'only to answer. You can turn this off in Settings.',
  ),
  LegalSection(
    'Your account',
    'If you create an account we use Firebase Authentication (Google) to '
        'store your name, email address and sign-in method. Deleting your '
        'account removes the sign-in record and the account data we keep '
        'about you. The account does not back up your progress or '
        'bookmarks: those stay on your device.',
  ),
  LegalSection(
    'Reports about a Hadi answer',
    'If you choose \u201cReport this answer\u201d, the text of that answer '
        '(shortened to 1,200 characters), the reason you pick, the passages '
        'it showed, whether it came from the offline library or an AI '
        'provider, and your question only if you tick \u201cInclude my '
        'question\u201d, are sent to our Firebase Firestore database '
        '(Google), using an anonymous sign-in number that is not linked to '
        'your name or email. We use reports only to correct Hadi. If you '
        'are offline the report is kept on your device and sent the next '
        'time the app opens with a connection; reports are never sent '
        'unless you press Send.',
  ),
  LegalSection(
    'Anonymous usage statistics (optional)',
    'This is off unless you switch it on in Settings. When on, Google '
        'Analytics for Firebase records which screens and features are used '
        '(for example that a lesson was opened), with no name, email address '
        'or the text you read or write. Switching it off stops new records. '
        'Nothing is recorded before you switch it on.',
  ),
  LegalSection(
    'Help Hādi learn (optional)',
    'This is off unless you switch it on in Settings. When on, the words of '
        'a question Hādi could not answer (shortened to 300 characters) are '
        'sent to our Firebase Firestore database (Google) using an anonymous '
        'sign-in number that is not linked to your name or email, so the '
        'library can cover that question in a later update. No answer, '
        'history or account detail is sent. Text about a crisis, support, '
        'health, a person under 18, links, e-mail addresses or long numbers '
        'is never sent. Only the founders can read these. Switching it off '
        'stops sending and clears anything waiting on your device.',
  ),
  LegalSection(
    'What Hādi notices about you',
    'This is on unless you switch it off in Settings, under Support & '
        'wellbeing. Hādi notes which subjects you ask about (for example '
        'prayer, fasting or the Qur\u2019an) and a few plain things you say '
        'about yourself (that you have children, are studying, or are new to '
        'Islam), so his suggestions fit you. It never keeps your questions, '
        'and never anything about health, safety, support, a crisis, or a '
        'person under 18. It learns nothing in Private mode, in Child mode, '
        'in Kids Corner or while a child profile is active. It stays on your '
        'device. If you are signed in with an account and leave '
        '\u201cKeep it in my account\u201d on, a copy is also kept in your own '
        'account in Firebase Firestore (Google), readable only by you, so '
        'your other devices know you too. It is never shared with other '
        'people and never joins what Hādi learns for everyone. You can see '
        'every line, delete one, or delete everything (this device and the '
        'account copy) in Settings or by saying \u201cdelete everything\u201d '
        'to Hādi. Subjects you stop asking about are forgotten after 90 '
        'days, and deleting your account deletes the copy.',
  ),
  LegalSection(
    'The Majlis',
    'What you post in the Majlis (title, text, display name and an '
        'identifier for your account, plus the community room you chose) '
        'is stored in Firebase Firestore and is public. Places and events '
        'you add to the community map are public too. You can delete your '
        'own Majlis posts yourself; deleting your account does not '
        'automatically remove posts already published — contact us to ask '
        'for one to be removed. The verified-helper badges (which account '
        'holds a scholar, doctor, counsellor or professional badge) are '
        'public so the app can show them next to answers.',
  ),
  LegalSection(
    'Location and other services',
    'Prayer times, Qibla and the mosque finder use the location you give '
        'or allow. The app contacts third-party services to work: prayer '
        'time and map services, audio servers for recitation, and GitHub to '
        'download updated content (this reveals your IP address to that '
        'service). When you play a YouTube or Spotify track in the Player, '
        'that service\u2019s player loads inside the app, receives your IP '
        'address, may set cookies and may show its own advertising; it '
        'loads only when you press play. '
        'The fonts for English, Arabic and Bangla are part of the app. '
        'Only for a rare character none of them contains (an emoji, or a '
        'script such as Chinese), your browser may fetch a fallback font '
        'from Google (fonts.gstatic.com), which reveals your IP address to '
        'Google. Each has its own privacy policy.\n\n'
        'Zakat calculator: only when you tap Use live prices, the app asks '
        'gold-api.com for the gold and silver price, and a currency-data '
        'service (served by jsDelivr or Cloudflare Pages) for the exchange '
        'rate into your currency. They can see your IP address; they are '
        'sent nothing about your balances. Your currency is guessed on the '
        'device from your saved prayer-times city or your phone\u2019s '
        'region, and the guess is never sent anywhere.',
  ),
  LegalSection(
    'Natural voices',
    'Where the app offers natural voices for H\u0101di and Wasia (a switch '
        'in Settings, Language and Voice, which is off until you turn it on), '
        'the words to be read aloud are sent to Ar-Rayaan\u2019s own voice '
        'service and from there to a speech provider (ElevenLabs), which '
        'returns the audio. Only the text being read to you is sent: no name, '
        'account, location or progress. Nothing in Arabic or from the '
        'Qur\u2019an is sent (the phone\u2019s own voice reads it). Wasia\u2019s '
        'fixed answers from the app\u2019s own library may be read this way, '
        'but a reply written live by AI, which could repeat what a child '
        'typed, is never sent. Our service keeps the '
        'text in memory for a short time to avoid asking twice, and does not '
        'store it. The provider receives the request from our service, not '
        'from your device. Turn the switch off and only the phone\u2019s own '
        'voices are used.',
  ),
  LegalSection(
    'Sharing',
    'You can share a verse, hadith, du\u2019a, story, lesson text, guide, '
        'calendar occasion or a mosque or restaurant listing. You always see '
        'exactly what will be sent first, and nothing is sent until you '
        'choose an app to send it with. A share contains only that public '
        'content and a link to the app: never your name, your location, '
        'your notes, your progress, your saved items or anything from a '
        'conversation, and nothing about children. The link is the same for '
        'everyone and carries no code, so we receive nothing about who you '
        'send it to. Once a share leaves the app, the app you send it with '
        'handles it under its own policy.',
  ),
  LegalSection(
    'Crash reports and notifications',
    'When the app is connected to our Firebase project (Google), Firebase Crashlytics sends crash details, device type and app version so we can fix faults. It is switched off in Kids Corner and Child mode. If you allow notifications, Firebase Cloud Messaging gives your device a token used to deliver them.',
  ),
  LegalSection(
    'Speaking to Hādi',
    'If you use the microphone, your phone or browser turns speech into text. Its maker (for example Apple or Google) may process the audio under its own policy. We do not keep the audio.',
  ),
  LegalSection(
    'Who else receives information',
    'Google (Firebase), our hosting providers, and the services named in this policy receive only what is described here. We require them to protect it at least as well as this policy does.',
  ),
  LegalSection(
    'How long we keep it',
    'Account information is kept until you delete your account. Majlis posts stay until you delete them or ask us to. Copies in backups are removed as those backups expire.',
  ),
  LegalSection(
    'Deleting your account',
    'Open the Delete account screen in the app, or in the web version at the same address as this page. Delete your Majlis posts first, or email support@rhwktech.com and we will remove them and any other data linked to you.',
  ),
  LegalSection(
    'We do not sell your data',
    'We do not sell personal data or show advertising based on it.',
  ),
  LegalSection(
    'Your choices',
    'You can delete your account from the Delete account screen, clear '
        'local data from your device settings, and ask us about any data '
        'we hold about you. Contact address: $kLegalContactPending.',
  ),
  LegalSection(
    'Privacy Officer',
    'Abdul G Khokhar, Owner of RHW Tech Inc., is our Privacy Officer and is responsible for how personal information is handled. Contact: support@rhwktech.com, subject Privacy.',
  ),
  LegalSection(
    'Why we use information',
    'We use information only to run the features you ask for, keep accounts and the community safe, fix faults and improve the app.',
  ),
  LegalSection(
    'Where information is processed',
    'Our service providers may process information in Canada, the United States or other countries, where local laws apply, including access by courts and authorities.',
  ),
  LegalSection(
    'Security',
    'Connections are encrypted and access to account data is limited. No system is perfectly secure.',
  ),
  LegalSection(
    'Access, correction and consent',
    'You may ask what personal information we hold about you and how it has been used and shared, ask us to correct it, get a copy, delete it, or withdraw your consent. We may need to confirm who you are first. We aim to answer within 30 days, and we will tell you if the law does not let us do what you ask.',
  ),
  LegalSection(
    'Complaints',
    'Tell our Privacy Officer first and we will look into it. You can also complain to the Office of the Privacy Commissioner of Canada (priv.gc.ca). In Quebec you can complain to the Commission d’accès à l’information, and elsewhere to your local privacy regulator.',
  ),
  LegalSection(
    'If something goes wrong',
    'If a security incident puts your information at real risk of serious harm, we will notify you and the regulators as the law requires, and we keep a record of incidents.',
  ),
  LegalSection(
    'Changes to this policy',
    'If this policy changes, we update it here with a new date. If a change is significant, we tell you in the app and ask for consent where the law requires it.',
  ),
  LegalSection(kChildrenPrivacyTitle, kChildrenPrivacyBody),
  LegalSection(
    'Kids Corner',
    'Kids Corner is a page of big buttons for a child to use with a grown-up '
        'beside them. It asks for no name and no account. While it is open '
        'the Settings button and the Ask Hadi button are not shown, and '
        'leaving it, opening the games, or leaving the Child track of the '
        'Academy asks for the parent PIN. The PIN is 4 to 6 digits that a '
        'parent chooses the first time it is asked for. Only a scrambled '
        '(salted SHA-256) form of it is kept, on this device; it is never '
        'sent anywhere. Five wrong tries lock it for five minutes, and once '
        'entered it stays open for two minutes.\n\n'
        'Child mode, which a parent can turn on from Kids Corner or the '
        'Family Wing, goes further: the rest of the app (menus, Settings, '
        'Ask Hadi, marriage and family life, finance, community, the Qur\u2019an '
        'and hadith readers, games and the other Academy schools) cannot be '
        'opened, and every other address leads back to Kids Corner. Only the '
        'Arabic letters and the stories school remain. The PIN turns it off. '
        'The PIN is a barrier for a child, not a vault against a determined '
        'adult with the device: clearing the browser\u2019s site data for '
        'Ar-Rayaan removes it, along with everything else stored on the device.',
  ),
];

class _LegalPage extends StatelessWidget {
  const _LegalPage({required this.title, required this.sections});

  final String title;
  final List<LegalSection> sections;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.night,
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 640),
            child: ListView(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 32),
              children: [
                Row(
                  children: [
                    IconButton(tooltip: 'Back',
                      onPressed: () => context.canPop()
                          ? context.pop()
                          : context.go('/home'),
                      icon: const Icon(Icons.arrow_back, size: 20),
                      color: AppColors.sand.withValues(alpha: 0.8),
                    ),
                    Expanded(
                      child: Text(
                        title,
                        style: AppText.titleMedium,
                        textAlign: TextAlign.center,
                      ),
                    ),
                    const SizedBox(width: 48),
                  ],
                ),
                const SizedBox(height: 12),
                Container(
                  key: const Key('legal-draft-notice'),
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: AppColors.gold.withValues(alpha: 0.10),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: AppColors.gold.withValues(alpha: 0.4),
                    ),
                  ),
                  child: Text(
                    kLegalDraftNotice,
                    style: AppText.caption.copyWith(
                      color: AppColors.goldLight,
                      height: 1.4,
                    ),
                  ),
                ),
                for (final s in sections) ...[
                  const SizedBox(height: 18),
                  Text(
                    s.heading,
                    style: AppText.body.copyWith(
                      fontWeight: FontWeight.w600,
                      color: AppColors.goldLight,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    s.body,
                    style: AppText.body.copyWith(
                      height: 1.5,
                      color: Colors.white.withValues(alpha: 0.8),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class TermsScreen extends StatelessWidget {
  const TermsScreen({super.key});

  @override
  Widget build(BuildContext context) =>
      const _LegalPage(title: 'Terms of Service', sections: kTermsSections);
}

class PrivacyScreen extends StatelessWidget {
  const PrivacyScreen({super.key});

  @override
  Widget build(BuildContext context) =>
      const _LegalPage(title: 'Privacy Policy', sections: kPrivacySections);
}

/// Permanent account deletion with re-authentication.
class DeleteAccountScreen extends ConsumerStatefulWidget {
  const DeleteAccountScreen({super.key});

  @override
  ConsumerState<DeleteAccountScreen> createState() =>
      _DeleteAccountScreenState();
}

class _DeleteAccountScreenState extends ConsumerState<DeleteAccountScreen> {
  final TextEditingController _password = TextEditingController();
  bool _busy = false;
  bool _confirmed = false;
  String? _error;

  @override
  void dispose() {
    _password.dispose();
    super.dispose();
  }

  Future<void> _delete() async {
    setState(() {
      _busy = true;
      _error = null;
    });
    final String? problem = await ref
        .read(authControllerProvider.notifier)
        .deleteAccount(password: _password.text);
    if (!mounted) return;
    if (problem != null) {
      setState(() {
        _busy = false;
        _error = problem;
      });
      return;
    }
    context.go('/auth/login');
  }

  @override
  Widget build(BuildContext context) {
    final user = ref.watch(authStateProvider).valueOrNull;
    return Scaffold(
      backgroundColor: AppColors.night,
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 520),
            child: ListView(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 32),
              children: [
                Row(
                  children: [
                    IconButton(tooltip: 'Back',
                      onPressed: () => context.canPop()
                          ? context.pop()
                          : context.go('/home'),
                      icon: const Icon(Icons.arrow_back, size: 20),
                      color: AppColors.sand.withValues(alpha: 0.8),
                    ),
                    Expanded(
                      child: Text(
                        'Delete account',
                        style: AppText.titleMedium,
                        textAlign: TextAlign.center,
                      ),
                    ),
                    const SizedBox(width: 48),
                  ],
                ),
                const SizedBox(height: 16),
                if (user == null)
                  Text(
                    'You are not signed in, so there is no account to delete. '
                    'Data kept only on this device can be cleared from your '
                    'device settings. If you have an account and cannot sign '
                    'in, email support@rhwktech.com from that account\'s '
                    'address and ask us to delete it.',
                    key: const Key('delete-signed-out'),
                    style: AppText.body.copyWith(height: 1.5),
                  )
                else ...[
                  Text(
                    user.email.isEmpty
                        ? 'This permanently deletes your account.'
                        : 'This permanently deletes the account ${user.email}.',
                    style: AppText.body.copyWith(height: 1.5),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    'What happens: your sign-in and the account data we keep '
                    'about you are removed and cannot be recovered. Posts you '
                    'already made in the Majlis are public and are not removed '
                    'automatically — you can remove them yourself from the '
                    'Majlis first, or email support@rhwktech.com to have one removed. '
                    'Bookmarks and progress stored only on this device stay '
                    'until you clear the app\'s data.',
                    style: AppText.caption.copyWith(
                      height: 1.5,
                      color: Colors.white.withValues(alpha: 0.7),
                    ),
                  ),
                  const SizedBox(height: 16),
                  if (user.usesPassword)
                    Semantics(label: 'Enter your password to confirm', child: TextField(
                      key: const Key('delete-password'),
                      controller: _password,
                      obscureText: true,
                      style: AppText.body,
                      decoration: const InputDecoration(
                        hintText: 'Enter your password to confirm',
                      ),
                    ))
                  else
                    Text(
                      'You signed in with Google or Apple, so you will be '
                      'asked to sign in with it again to confirm.',
                      style: AppText.caption,
                    ),
                  const SizedBox(height: 8),
                  CheckboxListTile(
                    key: const Key('delete-confirm'),
                    value: _confirmed,
                    onChanged: (v) => setState(() => _confirmed = v ?? false),
                    controlAffinity: ListTileControlAffinity.leading,
                    contentPadding: EdgeInsets.zero,
                    title: Text(
                      'I understand this cannot be undone.',
                      style: AppText.caption,
                    ),
                  ),
                  if (_error != null)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: Text(
                        _error!,
                        key: const Key('delete-error'),
                        style: AppText.caption.copyWith(
                          color: const Color(0xFFF3A9A9),
                        ),
                      ),
                    ),
                  GoldButton(
                    key: const Key('delete-submit'),
                    label: _busy ? 'Deleting…' : 'Delete my account',
                    onPressed: (_busy || !_confirmed) ? null : _delete,
                  ),
                ],
                const SizedBox(height: 20),
                Wrap(
                  alignment: WrapAlignment.center,
                  children: [
                    TextButton(
                      onPressed: () => context.push(LegalRoutes.privacy),
                      child: const Text('Privacy Policy'),
                    ),
                    TextButton(
                      onPressed: () => context.push(LegalRoutes.terms),
                      child: const Text('Terms of Service'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
