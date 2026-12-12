/// How far a Hādi reply was checked, said plainly under the reply.
///
/// Hādi never calls a reply "verified" or "correct": the checks it can run
/// are mechanical (does this reference exist in the library, does this quote
/// sit inside a passage the app is showing). What they establish is said, and
/// nothing more. Interpretation is not something a program can prove.
enum HadiTrust {
  /// A reply from the app's built-in library, written and checked by hand.
  library,

  /// A live (AI-written) reply. Every Qur'an or hadith reference in it
  /// matched the library, and nothing had to be removed.
  liveChecked,

  /// A live reply from which a reference, quotation or sentence had to be
  /// removed because it could not be checked.
  livePartly,

  /// A live reply that cites no Qur'an or hadith, so there was nothing for
  /// the checks to match. It is the model's general knowledge.
  liveUnchecked,
}

abstract final class HadiAccountability {
  /// Said under every reply, in the same words each time. The wording is for
  /// a qualified scholar to approve (docs/SCHOLAR_REVIEW_REGISTER.md).
  static const String notice =
      'We have tried our best to be accurate. If anything here is wrong, the '
      'mistake is ours, never the Qur’an’s or the Sunnah’s. Please use '
      'Report, and check with a qualified scholar.';

  /// What was and was not checked, for [t]. Null when the reply came from an
  /// older saved thread and its checks are not known.
  static String? line(HadiTrust? t) => switch (t) {
        HadiTrust.library => 'From Hādi’s built-in library.',
        HadiTrust.liveChecked =>
          'Written by AI. Every Qur’an and hadith reference in it matched '
              'Hādi’s library. The explanation itself is not verified.',
        HadiTrust.livePartly =>
          'Written by AI. Something in it could not be checked and was '
              'removed. Treat the rest with care.',
        HadiTrust.liveUnchecked =>
          'Written by AI from general knowledge. It cites no Qur’an or hadith '
              'to check, so it is not verified.',
        null => null,
      };

  /// The trust of a live reply, from what the verifier did to it.
  static HadiTrust forLive({
    required bool changed,
    required List<String> sources,
  }) {
    if (changed) return HadiTrust.livePartly;
    return sources.isEmpty ? HadiTrust.liveUnchecked : HadiTrust.liveChecked;
  }
}
