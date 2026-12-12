import 'backend_exception.dart';
import 'community_api.dart';
import 'token_store.dart';

/// What happened when the app tried to get a session for live answers.
enum HadiAiAccessResult {
  /// A session is stored; live answers can be asked.
  ready,

  /// Nobody is signed in with a verified e-mail address.
  needsSignIn,

  /// First time: an adult must confirm and accept the Terms and Privacy text.
  needsAdultConfirm,

  /// The service could not be reached or refused for another reason.
  unavailable,
}

/// Gets and keeps the session that live Hādi and Wasia answers need. It signs
/// in with the person's own Firebase account (verified e-mail only). It never
/// accepts the Terms for anyone: the first time needs an explicit tick
/// ([ensure] with `confirmAdult: true`, from the setup dialog).
class HadiAiAccess {
  HadiAiAccess({
    required CommunityApi api,
    required TokenStore tokens,
    required Future<String?> Function() idToken,
  })  : _api = api,
        _tokens = tokens,
        _idToken = idToken;

  final CommunityApi _api;
  final TokenStore _tokens;
  final Future<String?> Function() _idToken;

  Future<bool> hasSession() async => (await _tokens.read()) != null;

  Future<HadiAiAccessResult> ensure({bool confirmAdult = false}) async {
    if (await hasSession()) return HadiAiAccessResult.ready;
    final String? id;
    try {
      id = await _idToken();
    } catch (_) {
      return HadiAiAccessResult.needsSignIn;
    }
    if (id == null) return HadiAiAccessResult.needsSignIn;
    try {
      await _api.signInWithFirebaseToken(
        idToken: id,
        confirmAdult: confirmAdult,
        deviceLabel: 'Ar-Rayaan',
      );
      return HadiAiAccessResult.ready;
    } on BackendException catch (e) {
      switch (e.code) {
        case 'adult_confirmation_required':
        case 'consent_outdated':
          return HadiAiAccessResult.needsAdultConfirm;
        case 'email_not_verified':
        case 'unauthorized':
          return HadiAiAccessResult.needsSignIn;
        default:
          return HadiAiAccessResult.unavailable;
      }
    } catch (_) {
      return HadiAiAccessResult.unavailable;
    }
  }

  /// Forget a session the server no longer accepts.
  Future<void> forget() => _tokens.clear();
}
