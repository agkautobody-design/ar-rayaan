import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../features/academy/application/cloud_handles.dart';
import '../../features/hadi/data/hosted_ai.dart';
import '../../features/hadi/data/http_hosted_ai.dart';
import 'backend/backend_config.dart';
import 'backend/hadi_ai_access.dart';
import 'backend/http_community_api.dart';
import 'backend/prefs_token_store.dart';
import 'providers.dart';

/// The person's own Firebase identity, only if it has a verified e-mail.
Future<String?> _firebaseIdToken() async {
  final User? u = CloudHandles.current().auth?.currentUser;
  if (u == null || u.isAnonymous) return null;
  await u.reload();
  final User? fresh = CloudHandles.current().auth?.currentUser;
  if (fresh == null || !fresh.emailVerified) return null;
  return fresh.getIdToken();
}

/// Session handling for live answers. Null in a build with no live service.
final Provider<HadiAiAccess?> hadiAiAccessProvider = Provider<HadiAiAccess?>((
  Ref ref,
) {
  final String base = BackendConfig.aiBaseUrl;
  if (base.isEmpty) return null;
  final PrefsTokenStore tokens =
      PrefsTokenStore(ref.watch(sharedPreferencesProvider));
  final HttpCommunityApi api = HttpCommunityApi(baseUrl: base, tokens: tokens);
  ref.onDispose(api.close);
  return HadiAiAccess(api: api, tokens: tokens, idToken: _firebaseIdToken);
});

/// Connects Hādi's live-answer seam to the owner's service, only in a build
/// compiled for it (`HADI_AI_URL`, or `COMMUNITY_BACKEND=http` with
/// `COMMUNITY_API_URL`). It lives here, outside the Hādi feature, so Hādi
/// code never reaches the community service. In every other build this list
/// is empty and nothing changes. The server answers 503 until the owner has
/// put a provider key on it, and the app then keeps using the built-in
/// library.
List<Override> hadiAiOverrides() {
  if (BackendConfig.aiBaseUrl.isEmpty) return const <Override>[];
  return <Override>[
    hostedAiProvider.overrideWith((Ref ref) {
      final PrefsTokenStore tokens =
          PrefsTokenStore(ref.watch(sharedPreferencesProvider));
      final HadiAiAccess? access = ref.watch(hadiAiAccessProvider);
      final HttpHostedAi api = HttpHostedAi(
        baseUrl: BackendConfig.aiBaseUrl,
        readToken: () async {
          final String? t = await tokens.read();
          if (t != null) return t;
          // A returning person whose session ran out is signed in again
          // quietly. A first-time person is never signed up here.
          if (access != null &&
              await access.ensure() == HadiAiAccessResult.ready) {
            return tokens.read();
          }
          return null;
        },
        onUnauthorized: tokens.clear,
      );
      ref.onDispose(api.close);
      return api;
    }),
  ];
}
