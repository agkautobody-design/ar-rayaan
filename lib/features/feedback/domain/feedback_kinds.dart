/// What a person is sending to the founders. The id is what is stored.
enum FeedbackKind { idea, broken, confusing, content, praise, rating }

extension FeedbackKindInfo on FeedbackKind {
  String get id => name;

  String get label {
    switch (this) {
      case FeedbackKind.idea:
        return 'An idea';
      case FeedbackKind.broken:
        return 'Something broken';
      case FeedbackKind.confusing:
        return 'Confusing';
      case FeedbackKind.content:
        return 'A mistake in the content';
      case FeedbackKind.praise:
        return 'Something you like';
      case FeedbackKind.rating:
        return 'Rating';
    }
  }

  String get hint {
    switch (this) {
      case FeedbackKind.idea:
        return 'What should Ar-Rayaan do that it does not yet?';
      case FeedbackKind.broken:
        return 'What happened, and on which screen?';
      case FeedbackKind.confusing:
        return 'What was hard to find or understand?';
      case FeedbackKind.content:
        return 'Which lesson, verse, hadith or translation, and what is '
            'wrong? A source helps.';
      case FeedbackKind.praise:
        return 'What helped you?';
      case FeedbackKind.rating:
        return 'Anything you want to add? (optional)';
    }
  }

  static FeedbackKind? fromId(String? id) {
    for (final FeedbackKind k in FeedbackKind.values) {
      if (k.name == id) return k;
    }
    return null;
  }
}

/// How the founders triage a message. Stored on the feedback document; only
/// founders can change it.
const List<String> kFeedbackStatuses = <String>[
  'new',
  'seen',
  'planned',
  'done',
  'declined',
];

/// Where a published idea stands, shown to everyone.
const List<String> kIdeaStatuses = <String>['review', 'planned', 'done'];

String ideaStatusLabel(String s) {
  switch (s) {
    case 'planned':
      return 'Planned';
    case 'done':
      return 'Done';
    default:
      return 'Under review';
  }
}

String feedbackStatusLabel(String s) {
  switch (s) {
    case 'seen':
      return 'Seen';
    case 'planned':
      return 'Planned';
    case 'done':
      return 'Done';
    case 'declined':
      return 'Won\u2019t do';
    default:
      return 'New';
  }
}
