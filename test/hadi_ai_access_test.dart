import 'dart:convert';

import 'package:ar_rayaan/app/core/backend/backend_exception.dart';
import 'package:ar_rayaan/app/core/backend/community_api.dart';
import 'package:ar_rayaan/app/core/backend/hadi_ai_access.dart';
import 'package:ar_rayaan/app/core/backend/models.dart';
import 'package:ar_rayaan/app/core/backend/token_store.dart';
import 'package:ar_rayaan/features/hadi/data/hosted_ai.dart';
import 'package:ar_rayaan/features/hadi/data/http_hosted_ai.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

/// Only the one call [HadiAiAccess] makes; anything else is a test mistake.
class _Api implements CommunityApi {
  _Api(this._tokens, {this.error});
  final TokenStore _tokens;
  final BackendException? error;
  final List<bool> confirms = <bool>[];

  @override
  Future<BackendSession> signInWithFirebaseToken({
    required String idToken,
    bool confirmAdult = false,
    String? deviceLabel,
  }) async {
    confirms.add(confirmAdult);
    final BackendException? e = error;
    if (e != null && !(e.code == 'adult_confirmation_required' && confirmAdult)) {
      throw e;
    }
    await _tokens.write('arb_session_token');
    return BackendSession(
      token: 'arb_session_token',
      expiresAt: DateTime.now().add(const Duration(days: 30)),
      isNewAccount: false,
      user: const BackendUser(id: 'u1', role: 'member'),
    );
  }

  @override
  dynamic noSuchMethod(Invocation i) => throw UnimplementedError('${i.memberName}');
}

void main() {
  group('HadiAiAccess', () {
    test('a session already stored is enough, nothing is called', () async {
      final MemoryTokenStore t = MemoryTokenStore();
      await t.write('x');
      final _Api api = _Api(t);
      final HadiAiAccess a = HadiAiAccess(
          api: api, tokens: t, idToken: () async => throw StateError('no'));
      expect(await a.ensure(), HadiAiAccessResult.ready);
      expect(api.confirms, isEmpty);
    });

    test('nobody signed in with a verified e-mail needs sign-in', () async {
      final MemoryTokenStore t = MemoryTokenStore();
      final HadiAiAccess a =
          HadiAiAccess(api: _Api(t), tokens: t, idToken: () async => null);
      expect(await a.ensure(), HadiAiAccessResult.needsSignIn);
    });

    test('a returning account is signed in without confirming anything',
        () async {
      final MemoryTokenStore t = MemoryTokenStore();
      final _Api api = _Api(t);
      final HadiAiAccess a =
          HadiAiAccess(api: api, tokens: t, idToken: () async => 'idtoken');
      expect(await a.ensure(), HadiAiAccessResult.ready);
      expect(api.confirms, <bool>[false]);
      expect(await t.read(), 'arb_session_token');
    });

    test('a new account is never created without the explicit tick', () async {
      final MemoryTokenStore t = MemoryTokenStore();
      final _Api api = _Api(
          t,
          error: const BackendException(
              'adult_confirmation_required', 'adults only',
              status: 422));
      final HadiAiAccess a =
          HadiAiAccess(api: api, tokens: t, idToken: () async => 'idtoken');
      expect(await a.ensure(), HadiAiAccessResult.needsAdultConfirm);
      expect(await t.read(), isNull);
      expect(await a.ensure(confirmAdult: true), HadiAiAccessResult.ready);
      expect(api.confirms, <bool>[false, true]);
    });

    test('an unverified e-mail needs sign-in; a dead service is unavailable',
        () async {
      final MemoryTokenStore t = MemoryTokenStore();
      expect(
          await HadiAiAccess(
                  api: _Api(t,
                      error: const BackendException('email_not_verified', 'x',
                          status: 422)),
                  tokens: t,
                  idToken: () async => 'i')
              .ensure(),
          HadiAiAccessResult.needsSignIn);
      expect(
          await HadiAiAccess(
                  api: _Api(t, error: const BackendException.network()),
                  tokens: t,
                  idToken: () async => 'i')
              .ensure(),
          HadiAiAccessResult.unavailable);
    });
  });

  test('a 401 from the live service makes the app forget the session',
      () async {
    final MemoryTokenStore t = MemoryTokenStore();
    await t.write('old');
    final HttpHostedAi ai = HttpHostedAi(
      baseUrl: 'https://example.invalid',
      readToken: t.read,
      onUnauthorized: t.clear,
      client: MockClient((http.Request r) async => http.Response(
          jsonEncode(<String, dynamic>{
            'error': <String, dynamic>{'code': 'unauthorized'}
          }),
          401)),
    );
    await expectLater(
        ai.ask(const HostedAiRequest(
            question: 'q', history: [], package: 'free', maxReplyChars: 500)),
        throwsA(anything));
    expect(await t.read(), isNull);
  });
}
