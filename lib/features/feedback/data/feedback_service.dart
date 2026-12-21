import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../../../app/core/last_screen.dart';
import '../domain/feedback_kinds.dart';

/// A feedback message the policy refused before it left the device.
/// [message] is safe to show to the person.
class FeedbackRejected implements Exception {
  const FeedbackRejected(this.message);
  final String message;
  @override
  String toString() => message;
}

/// Beta feedback: "something is broken / missing / confusing".
///
/// Unlike community places, feedback may come from someone who never made
/// an account, so the anonymous Firebase sign-in is enough here — a message
/// goes only to the founders' queue, never anywhere public, so the abuse
/// surface is junk documents, which cost a read the founder can ignore.
/// The rules bound every field and stamp the server time.
class FeedbackService {
  FeedbackService({FirebaseFirestore? firestore, FirebaseAuth? auth})
      : _db = firestore ?? FirebaseFirestore.instance,
        _auth = auth ?? FirebaseAuth.instance;

  final FirebaseFirestore _db;
  final FirebaseAuth _auth;

  /// Shown next to feedback so the founders know which build misbehaved.
  /// Bump with pubspec.yaml `version:`.
  static const String appVersion = '0.8.0+8';

  static const int messageMin = 10;
  static const int messageMax = 2000;
  static const int emailMax = 120;
  static const int maxErrors = 20;

  /// Null when the message may be sent, otherwise a message to show.
  static String? validate(String message, String? email) {
    final String t = message.trim();
    if (t.length < messageMin) {
      return 'A few words more, please — what happened, or what is missing?';
    }
    if (t.length > messageMax) {
      return 'Messages can be at most $messageMax characters.';
    }
    final String e = (email ?? '').trim();
    if (e.isNotEmpty && (e.length > emailMax || !e.contains('@'))) {
      return 'That email address does not look right — or leave it empty.';
    }
    return null;
  }

  Future<String> _uid() async {
    User? user = _auth.currentUser;
    user ??= (await _auth.signInAnonymously()).user;
    return user!.uid;
  }

  /// Sends feedback to the founders' queue. [errors] are the app's recent
  /// error notes (type and message only, never user data) when the person
  /// chose to attach them.
  /// Newest feedback — founders only (the rules say so).
  static const int feedbackLimit = 50;

  Stream<QuerySnapshot<Map<String, dynamic>>> feedback() => _db
      .collection('app_feedback')
      .orderBy('createdAt', descending: true)
      .limit(feedbackLimit)
      .snapshots();

  Future<void> send({
    required String message,
    String? email,
    required List<String> errors,
    required String platform,
    FeedbackKind kind = FeedbackKind.idea,
  }) async {
    final String? problem = validate(message, email);
    if (problem != null) throw FeedbackRejected(problem);
    final String uid = await _uid();
    final List<String> safeErrors = errors
        .map((e) => e.length > 300 ? e.substring(0, 300) : e)
        .take(maxErrors)
        .toList();
    final String e = (email ?? '').trim();
    final Map<String, dynamic> doc = <String, dynamic>{
      'body': message.trim(),
      if (e.isNotEmpty) 'email': e,
      'errors': safeErrors,
      'platform': platform,
      'appVersion': appVersion,
      'kind': kind.id,
      if (LastScreen.value != null) 'screen': LastScreen.value,
      'uid': uid,
      'createdAt': FieldValue.serverTimestamp(),
    };
    await _addWithFallback(doc, () {
      // Rules published before the "kind" field existed refuse it: send the
      // type inside the text instead so the message is never lost.
      return <String, dynamic>{
        ...doc,
        'body': '[${kind.label}] ${message.trim()}'
            '${LastScreen.value == null ? '' : ' (on ${LastScreen.value})'}',
      }
        ..remove('kind')
        ..remove('screen');
    });
  }

  Future<void> _addWithFallback(
    Map<String, dynamic> doc,
    Map<String, dynamic> Function() legacy,
  ) async {
    try {
      await _db.collection('app_feedback').add(doc);
    } on FirebaseException catch (ex) {
      if (ex.code != 'permission-denied') rethrow;
      await _db.collection('app_feedback').add(legacy());
    }
  }

  /// 1 to 5 stars, with an optional sentence. Goes to the founders only.
  Future<void> rate({
    required int stars,
    String? comment,
    String? email,
    required String platform,
  }) async {
    if (stars < 1 || stars > 5) {
      throw const FeedbackRejected('Choose 1 to 5 stars.');
    }
    final String c = (comment ?? '').trim();
    if (c.length > messageMax) {
      throw const FeedbackRejected('Messages can be at most 2000 characters.');
    }
    final String e = (email ?? '').trim();
    if (e.isNotEmpty && (e.length > emailMax || !e.contains('@'))) {
      throw const FeedbackRejected(
          'That email address does not look right \u2014 or leave it empty.');
    }
    final String uid = await _uid();
    final Map<String, dynamic> doc = <String, dynamic>{
      'body': c.isEmpty ? '(rating only)' : c,
      if (e.isNotEmpty) 'email': e,
      'errors': const <String>[],
      'platform': platform,
      'appVersion': appVersion,
      'kind': FeedbackKind.rating.id,
      'stars': stars,
      if (LastScreen.value != null) 'screen': LastScreen.value,
      'uid': uid,
      'createdAt': FieldValue.serverTimestamp(),
    };
    await _addWithFallback(doc, () {
      return <String, dynamic>{
        ...doc,
        'body': '[Rating: $stars of 5 stars] ${c.isEmpty ? '' : c}'.trim(),
      }
        ..remove('kind')
        ..remove('stars')
        ..remove('screen');
    });
  }

  /// What this person has sent, newest first, with where each one stands.
  /// Sorted here, not in the query, so no extra index has to exist.
  Future<List<MyFeedback>> mine() async {
    final String uid = await _uid();
    final QuerySnapshot<Map<String, dynamic>> snap = await _db
        .collection('app_feedback')
        .where('uid', isEqualTo: uid)
        .limit(50)
        .get();
    final List<MyFeedback> out = <MyFeedback>[
      for (final QueryDocumentSnapshot<Map<String, dynamic>> d in snap.docs)
        MyFeedback(
          id: d.id,
          kind: FeedbackKindInfo.fromId(d.data()['kind'] as String?) ??
              FeedbackKind.idea,
          body: (d.data()['body'] as String?) ?? '',
          status: (d.data()['status'] as String?) ?? 'new',
          stars: d.data()['stars'] as int?,
          at: (d.data()['createdAt'] as Timestamp?)?.toDate(),
        ),
    ];
    out.sort((MyFeedback a, MyFeedback b) =>
        (b.at ?? DateTime(2000)).compareTo(a.at ?? DateTime(2000)));
    return out;
  }

  // ---- ideas people can back ------------------------------------------------

  /// Ideas the founders chose to publish, newest first. Everyone can read.
  Stream<QuerySnapshot<Map<String, dynamic>>> ideas() => _db
      .collection('ideas')
      .orderBy('createdAt', descending: true)
      .limit(100)
      .snapshots();

  /// Every vote (idea id and voter) so the screen can count and mark mine.
  Stream<QuerySnapshot<Map<String, dynamic>>> votes() =>
      _db.collection('idea_votes').limit(5000).snapshots();

  /// Adds or removes the signed-in person's "I want this too".
  Future<void> setVote(String ideaId, {required bool wanted}) async {
    final String uid = await _uid();
    final DocumentReference<Map<String, dynamic>> ref =
        _db.collection('idea_votes').doc('${ideaId}__$uid');
    if (wanted) {
      await ref.set(<String, dynamic>{
        'ideaId': ideaId,
        'uid': uid,
        'createdAt': FieldValue.serverTimestamp(),
      });
    } else {
      await ref.delete();
    }
  }

  // ---- founders only (the rules refuse anyone else) -------------------------

  Future<void> setFeedbackStatus(String id, String status) => _db
      .collection('app_feedback')
      .doc(id)
      .update(<String, dynamic>{'status': status});

  /// Publishes an idea to the list everyone sees.
  Future<void> publishIdea({
    required String title,
    String body = '',
    String? fromFeedback,
  }) {
    final String t = title.trim();
    if (t.length < 3 || t.length > 80) {
      throw const FeedbackRejected('A title of 3 to 80 characters, please.');
    }
    return _db.collection('ideas').add(<String, dynamic>{
      'title': t,
      'body': body.trim().length > 400
          ? body.trim().substring(0, 400)
          : body.trim(),
      'status': 'review',
      if (fromFeedback != null) 'fromFeedback': fromFeedback,
      'createdAt': FieldValue.serverTimestamp(),
    });
  }

  Future<void> setIdeaStatus(String id, String status) => _db
      .collection('ideas')
      .doc(id)
      .update(<String, dynamic>{'status': status});

  Future<void> deleteIdea(String id) => _db.collection('ideas').doc(id).delete();
}

/// One message the person sent, as they see it in "What I sent".
class MyFeedback {
  const MyFeedback({
    required this.id,
    required this.kind,
    required this.body,
    required this.status,
    this.stars,
    this.at,
  });

  final String id;
  final FeedbackKind kind;
  final String body;
  final String status;
  final int? stars;
  final DateTime? at;
}
