/// The children's privacy text: ONE source for the consent step in the Family
/// Wing and for the "Children" section of the Privacy Policy.
///
/// Platform/legal: `kChildrenPrivacySection` is the text to place in the
/// Privacy Policy screen (it is deliberately written so it can be pasted
/// as-is). It states only what the app does today; if the behaviour changes
/// (for example parent accounts and cloud sync), change this text in the same
/// commit. It is a draft for legal review, not legal advice.
library;

/// Bump when the text changes in a way a parent must agree to again.
const int kChildrenPrivacyVersion = 9;

const String kChildrenPrivacyTitle = 'Children and the Family Wing';

/// Short version shown in the consent step.
const List<String> kChildrenPrivacyBullets = <String>[
  'The Family Wing is for parents and guardians. A parent adds a child; a child never needs an account.',
  'We store a first name or nickname you choose, an age band you choose (5-8, 9-12 or 13-17, so Wasia uses suitable words), and the child’s lesson and exam progress. Nothing else: no exact age, photo, voice, contact details or location.',
  'By default all of it stays on this device. Only if you sign in with your own account and switch on “Send my children’s progress to my account” does a summary (no name) go to your account, so you can see it from your phone. You can switch it off at any time and the copy is deleted. It is never sent to any AI service. Wasia is never given a child’s name or progress.',
  'Questions a child asks Wasia are answered from the app’s own lessons. The AI is on for a new profile unless you untick it in this step, and it is a separate choice from creating a profile: Wasia still teaches from the app’s lessons either way. When it is on, the question the child types goes to Ar-Rayaan’s own service and from there to an AI provider (Anthropic) that writes the answer. Sent: the question, the text of the lesson the child is reading (the app’s own wording, which says nothing about the child), a few earlier questions from the same talk, and the age band. Anything that looks like an e-mail address, phone number, web address or street address is removed first. Never sent: the child’s name, progress or profile. Our service does not keep the questions or the answers. Every reply is checked against the lesson, and says it was written with AI and that any mistake is ours. You can turn it off at any time, from the Family Wing or from the link under any AI reply.',
  'What you type as a parent into “Ask Wasia” in the Family Wing is your own question. If an AI key or subscription is set up, it may be sent to the AI service while the parent check is open, with no child’s name or progress.',
  'You can delete one child, or everything, at any time from the Family Wing. Deleting removes the name and all progress from this device straight away.',
  'Online game tables (Ludo, Shatranj and the races, by a six-letter code) are open to children as well as grown-ups, so a child can play a friend or family member. A table shows only “Player 1” and “Player 2”: no name, e-mail or profile is sent, and there is no chat. It is deleted when a player leaves and cannot be opened after six hours. Anyone who has the code can join, so share it only with someone you know.',
  'There is no advertising, no tracking and no analytics about children in the app.',
];

/// The Privacy Policy section (plain text, paragraphs separated by a blank
/// line).
const String kChildrenPrivacyBody = '''
Ar-Rayaan is a general-audience app. It is not directed to children under 13 (or the age of digital consent where you live), and we do not knowingly collect personal information from a child. The Family Wing lets a parent or guardian set up learning profiles for the children in their care; the parent is the person who uses the app and who gives consent.

What a profile holds. For each child a parent adds, the app keeps on the device: a first name or nickname chosen by the parent (limited to 30 characters), an age band chosen by the parent (5-8, 9-12 or 13-17; it only decides which words Wasia uses and is never sent anywhere), the date the profile was created, and the child’s progress in the School of Letters (lessons finished, exam scores, mastery marks). We do not ask for or store a child’s exact age, date of birth, photo, voice, email address, phone number or location. Wasia sometimes asks a child how they are. The app keeps only the day it last asked and whether the child chose not to be asked again, on the device; the child’s answer is not kept. Wasia keeps no record of what a child says or how a child feels, a child’s conversation is a separate one from every other child’s and from the parent’s, and the parent dashboard never shows a child’s conversations or any safety message.

Where it is kept. By default, child profiles and progress are stored only on the device, in the app’s local storage, and are not sent to us or to any third party. A parent who signs in with their own account can switch on “Send my children’s progress to my account”. A short confirmation says what is sent first. Then, for each child, a random id, the number of lessons finished, exam scores, a level, the date the child last studied, and the surah and ayah last read are stored in Google Firebase under the parent’s account, and can be read only by that account. Never sent: the child’s name, age band, answers, photo, voice, or anything the child typed. A child’s name is never included in any request to an AI service or to Firebase. Switching the setting off deletes the cloud copy, and so does deleting the child or the account. This sync is optional and off until the parent turns it on.

Wasia and AI services. When a child uses Wasia, answers come from the app’s own lesson content. The AI service is off for children by default. The question a child types is sent for an AI answer unless a parent has switched “Ask the AI service for my child” off. For a new profile it is on unless the parent unticks it in the consent step, which shows exactly what is sent; for families set up earlier it stays off until a parent chooses once. This is a separate choice from creating a profile, and switching it off never takes anything away from the child except AI answers. When the child asks from inside a lesson, the question goes to Ar-Rayaan’s own service, which asks an AI provider (Anthropic) to write the answer from that lesson. What is sent: the question, the text of the lesson (the app’s own wording, which says nothing about the child), up to a few earlier questions from the same talk, and the age band, which only decides which words are used. Anything that looks like an e-mail address, phone number, web address or street address is removed from the question first. Nothing else is sent: no name, no lesson or exam progress, no profile data. Our service does not store the questions or the answers, and the AI provider is bound by its terms for organisations serving minors. Every AI reply is checked against the lesson before it is shown and says that it was written with AI and that any mistake is ours. Outside a lesson, or if the service is unavailable, Wasia answers from the app’s own lessons. Where a parent’s own key or subscription is set up, a question may instead go to that provider, again without a child’s name or progress. Parents can turn this off at any time, in the Family Wing or from the link under any AI reply. Parents can turn this off at any time. Wasia is never given a child’s name or progress, in any mode. A parent’s own typed question in the Family Wing may be sent to the AI service while the parent check is open, again without a child’s name or progress.

Consent and parental controls. Before a first profile is created the parent confirms that they are the child’s parent or guardian and agrees to this section. Adding or removing a child, and the AI setting for children, sit behind a parent check. A parent can delete a single child or all children at any time; deletion removes the name and all progress from the device immediately, and withdraws the stored consent.

Retention. Profiles and progress are kept until the parent deletes them or the app is uninstalled, whichever comes first. If the parent has not switched on sending progress to their account, the data is only on the device, we cannot retrieve it for you and do not hold a copy. If it is on, the summary is kept on the parent’s account until the parent switches it off or deletes the child or the account.

Online game tables. Ludo, Shatranj and the game races can be played against a friend or family member on another device through a six-letter code, and this is open to children as well as grown-ups. A table is a short-lived record on Google Firebase that holds the moves of the game and an anonymous sign-in number that Firebase gives the device (it is not linked to a name, e-mail address or profile). It holds no name, no child profile, no progress and no chat: the two seats are shown only as “Player 1” and “Player 2”. A table is deleted when a player leaves it, cannot be opened after six hours, and an automatic clean-up removes expired tables from the server. Anyone who has the six-letter code can join an open table, so share the code only with someone you know.

Advertising and analytics. The app contains no advertising and no analytics or crash-reporting service that receives information about children.

Contact. If you believe a child has given us personal information, or you have questions about this section, contact us using the address in the Terms and Privacy screens and we will help you delete it.
''';

/// Title + body, as shown in the consent step.
const String kChildrenPrivacySection =
    '$kChildrenPrivacyTitle\n\n$kChildrenPrivacyBody';
