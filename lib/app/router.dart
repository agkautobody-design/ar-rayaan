import 'package:flutter/material.dart';
import '../features/prophets/presentation/prophet_history_page.dart';
import '../features/prophets/presentation/prophets_history_screen.dart';
import 'package:flutter/foundation.dart' show kReleaseMode;
import 'package:go_router/go_router.dart';

import 'core/child_mode.dart';
import '../features/auth/presentation/login_screen.dart';
import '../features/auth/presentation/reset_screen.dart';
import '../features/auth/presentation/signup_screen.dart';
import '../features/auth/presentation/verify_screen.dart';
import '../features/onboarding/presentation/onboarding_screen.dart';
import '../features/search/presentation/search_screen.dart';
import '../features/community/presentation/community_hub_screen.dart';
import '../features/community/presentation/community_screen.dart';
import '../features/community/presentation/forum_screens.dart';
import '../features/community/presentation/friends_screens.dart';
import '../features/community/presentation/meetup_screens.dart';
import '../features/community/presentation/notifications_screens.dart';
import '../features/community/presentation/rules_screen.dart';
import '../features/academy/presentation/academy_home_screen.dart';
import '../features/academy/presentation/course_overview_screen.dart';
import '../features/academy/presentation/lesson_v3_screen.dart';
import '../features/academy/presentation/my_additions_screen.dart';
import '../features/academy/presentation/request_nasheed_screen.dart';
import '../features/academy/presentation/add_poem_screen.dart';
import '../features/academy/presentation/naat_words_screen.dart';
import '../features/academy/presentation/free_downloads_screen.dart';
import '../features/academy/presentation/wasia_lessons.dart';
import '../features/academy/presentation/letters_placement_screen.dart';
import '../features/academy/presentation/road_screen.dart';
import '../features/academy/presentation/juz_amma_screen.dart';
import '../features/academy/presentation/academy_family.dart';
import '../features/academy/presentation/player_screen.dart';
import '../features/academy/presentation/playlists_screen.dart';
import '../features/academy/presentation/word_deck_screen.dart';
import '../features/academy/presentation/tajweed_cards_screen.dart';
import '../features/academy/presentation/hifz_planner_screen.dart';
import '../features/academy/presentation/dua_school_screen.dart';
import '../features/academy/presentation/understanding_school_screen.dart';
import '../features/academy/presentation/arabic_language_school_screen.dart';
import '../features/academy/presentation/aqeedah_school_screen.dart';
import '../features/academy/presentation/hadith_school_screen.dart';
import '../features/academy/presentation/seerah_school_screen.dart';
import '../features/academy/presentation/history_school_screen.dart';
import '../features/academy/presentation/stories_school_screen.dart';
import '../features/academy/presentation/character_school_screen.dart';
import '../features/academy/presentation/family_school_screen.dart';
import '../features/academy/presentation/youth_school_screen.dart';
import '../features/academy/presentation/womens_school_screen.dart';
import '../features/academy/presentation/transactions_school_screen.dart';
import '../features/academy/presentation/end_of_life_school_screen.dart';
import '../features/academy/presentation/dawah_school_screen.dart';
import '../features/academy/presentation/health_school_screen.dart';
import '../features/body_mind_soul/presentation/bms_ask_screen.dart';
import '../features/body_mind_soul/presentation/bms_course_screen.dart';
import '../features/body_mind_soul/presentation/bms_habits_screen.dart';
import '../features/body_mind_soul/presentation/bms_hub_screen.dart';
import '../features/body_mind_soul/presentation/bms_khutbah_screens.dart';
import '../features/body_mind_soul/presentation/bms_kids_screen.dart';
import '../features/body_mind_soul/presentation/bms_list_screen.dart';
import '../features/body_mind_soul/presentation/bms_myth_screen.dart';
import '../features/body_mind_soul/presentation/bms_review_screen.dart';
import '../features/body_mind_soul/presentation/bms_timeline_screen.dart';
import '../features/body_mind_soul/presentation/bms_topic_screen.dart';
import '../features/academy/presentation/hisn_al_muslim_screen.dart';
import '../features/academy/presentation/hajj_umrah_pack_screen.dart';
import '../features/academy/presentation/ramadan_mode_screen.dart';
import '../features/academy/presentation/qa_bank_screen.dart';
import '../features/academy/presentation/audio_packs_screen.dart';
import '../features/academy/presentation/dhikr_session_screen.dart';
import '../features/doctor/presentation/founder_console_screen.dart';
import '../features/academy/presentation/madinah_reader_view.dart';
import '../features/academy/presentation/review_session_screen.dart';
import '../features/dev_tools/presentation/theme_demo_screen.dart';
import '../features/explore/presentation/explore_screen.dart';
import '../features/hadi/presentation/hadi_screen.dart';
import '../features/legal/legal_routes.dart';
import '../features/home/presentation/home_screen.dart';
import '../features/journey/presentation/journey_screen.dart';
import '../features/kids/presentation/kids_corner_screen.dart';
import '../features/kids/presentation/kids_lists_screens.dart';
import '../features/kids/presentation/kids_path_screen.dart';
import '../features/kids/presentation/kids_pages.dart';
import '../features/support/presentation/teacher_guidance_screen.dart';
import '../features/noor/presentation/reflections_screen.dart';
import '../features/menu/presentation/menu_screen.dart';
import '../features/noor/presentation/noor_screen.dart';
import '../features/prayer/presentation/prayer_times_screen.dart';
import '../features/profile/presentation/profile_screen.dart';
import '../features/adhkar/presentation/adhkar_screen.dart';
import '../features/tasbeeh/presentation/tasbeeh_screen.dart';
import '../features/calendar/presentation/calendar_screen.dart';
import '../features/hadith/presentation/hadith_screen.dart';
import '../features/prayer/presentation/after_prayer_screen.dart';
import '../features/qibla/presentation/qibla_screen.dart';
import '../features/sakina/presentation/marriage_screen.dart';
import '../features/sakina/presentation/sakina_screen.dart';
import '../features/support/domain/quick_exit_signal.dart';
import '../features/support/presentation/parent_listening_screen.dart';
import '../features/support/presentation/need_help_screen.dart';
import '../features/support/presentation/support_pathway_screens.dart';
import '../features/support/presentation/support_wellbeing_screen.dart';
import '../features/sakina/presentation/wellbeing_tools.dart';
import '../features/settings/presentation/settings_screen.dart';
import '../features/share/domain/handout.dart';
import '../features/share/presentation/handout_screen.dart';
import '../features/share/presentation/share_app_screen.dart';
import '../features/places/presentation/add_place_screen.dart';
import '../features/places/presentation/places_moderation_screen.dart';
import '../features/feedback/domain/feedback_kinds.dart';
import '../features/feedback/presentation/feedback_screen.dart';
import '../features/feedback/presentation/help_improve_screens.dart';
import '../features/share/presentation/share_screen.dart';
import '../features/tracking/presentation/tracking_screen.dart';
import '../features/sources/presentation/content_policy_screen.dart';
import '../features/sources/presentation/review_status_screen.dart';
import '../features/sources/presentation/sources_screen.dart';
import '../features/stories/presentation/stories_screen.dart';
import '../features/library/presentation/library_screen.dart';
import '../features/library/presentation/library_reader_screen.dart';
import '../features/stories/presentation/new_muslim_path_screen.dart';
import '../features/family/presentation/family_tree_map_screen.dart';
import '../features/family/presentation/family_tree_screen.dart';
import '../features/family/presentation/family_management_screen.dart';
import '../features/family/presentation/invite_parent_screen.dart';
import '../features/family/presentation/invite_teacher_screen.dart';
import '../features/family/presentation/teacher_review_screen.dart';
import '../features/wasia/presentation/wasia_parent_chat_screen.dart';
import '../features/huda/presentation/huda_screens.dart';
import '../features/elder/application/elder_mode.dart';
import '../features/elder/presentation/elder_care_screen.dart';
import '../features/elder/presentation/elder_home_screen.dart';
// import '../features/finance/presentation/tayyib_finance_screen.dart'; // HIDDEN: off-brand for spiritual app
// import '../features/finance/presentation/rayaan_stocks_screen.dart'; // HIDDEN: off-brand for spiritual app
// import '../features/finance/presentation/trading_floor_screen.dart'; // HIDDEN: off-brand for spiritual app
import '../features/masjid/presentation/masjid_finder_screen.dart';
import '../features/ramadan/presentation/ramadan_screen.dart';
import '../features/settings/presentation/language_settings.dart';
import '../features/home/presentation/home_quick_screen.dart';
import '../features/games/engine/game_registry.dart'
    show GameEngineKind, gameById;
import '../features/games/engine/quiz_engine.dart' show QuizConfig;
import '../features/games/games_flags.dart';
import '../features/games/presentation/community_stub_screen.dart';
import '../features/games/presentation/game_details_screen.dart';
import '../features/games/presentation/game_history_screen.dart';
import '../features/games/data/game_invite.dart';
import '../features/games/presentation/game_invite_screen.dart';
import '../features/games/presentation/race_table_screen.dart';
import '../features/games/presentation/game_results_screen.dart';
import '../features/games/presentation/game_settings_screen.dart';
import '../features/games/presentation/game_setup_screen.dart';
import '../features/games/presentation/order_play_screen.dart';
import '../features/games/presentation/word_games_screen.dart';
import '../features/games/presentation/memory_game_screen.dart';
import '../features/games/presentation/quiz_play_screen.dart';
import '../features/games/presentation/games_screens.dart';
import '../features/games/presentation/games_extra.dart';
import '../features/games/presentation/names_quiz_screen.dart';
import '../features/games/presentation/family_quiz_screen.dart';
import '../features/games/presentation/flashcards_screen.dart';
import '../features/games/presentation/hajj_map_challenge_screen.dart';
import '../features/games/presentation/good_deeds_screen.dart';
import '../features/games/presentation/seerah_journey_screen.dart';
import '../features/games/presentation/jigsaw_screen.dart';
import '../features/games/presentation/matching_screen.dart';
import '../features/games/presentation/puzzle_games.dart';
import '../features/games/presentation/puzzle_games2.dart';
import '../features/games/presentation/board_games.dart';
import '../features/games/engine/puzzle_engines.dart' show buildShapeQuestions;
import '../features/games/chess/chess_ai.dart' show ChessLevel;
import '../features/family/presentation/child_progress_screen.dart';
import '../features/games/presentation/shatranj_screen.dart';
import '../features/games/presentation/ludo_screen.dart';
import '../features/feelings/presentation/feelings_screens.dart';
import '../features/downloads/presentation/downloads_screen.dart';
import '../features/notes/presentation/tools_screens.dart';
import '../features/majlis/data/majlis_service.dart';
import '../features/majlis/domain/region.dart';
import '../features/majlis/presentation/majlis_screens.dart';
import '../features/academy/presentation/academy_gate_screen.dart';
import '../features/stories/presentation/story_reader_screen.dart';
import '../features/stories/domain/story.dart';
import '../features/zakat/presentation/zakat_screen.dart';
import '../features/quran/presentation/quran_bookmarks_screen.dart';
import '../features/quran/presentation/quran_screen.dart';
import '../features/quran/presentation/surah_reader_screen.dart';
import 'theme/widgets/app_bottom_nav.dart';
import 'theme/widgets/ask_hadi_pill.dart';
import 'theme/widgets/not_found_view.dart';
import 'core/last_screen.dart';
import '../features/feedback/presentation/my_feedback_screen.dart';

/// Application routes (GoRouter) — Master Build Sheet §5.
/// Developer and founder tools are compiled into release builds only when
/// explicitly requested (--dart-define=FOUNDER_TOOLS=true).
const bool kFounderTools =
    !kReleaseMode || bool.fromEnvironment('FOUNDER_TOOLS');

abstract final class AppRoutes {
  static const String splash = '/';
  static const String onboarding = '/onboarding';
  static const String search = '/search';
  static const String home = '/home';
  static const String explore = '/explore';
  static const String hadi = '/hadi';
  /// Hādi's chat with a question already typed (sent on arrival).
  static String hadiAsk(String question) =>
      '/hadi?q=${Uri.encodeQueryComponent(question)}';
  /// The Forty Hadith, opened at hadith [number].
  static String hadithAt(int number) => '/hadith?n=$number';

  /// The Forty Hadith, showing only the hadith the person bookmarked or
  /// wrote a note on.
  static String hadithSaved() => '/hadith?saved=1';
  static const String noor = '/noor';
  /// The person's saved NOOR reflections, newest first.
  static const String noorReflections = '/noor/reflections';
  static const String journey = '/journey';
  static const String community = '/community';
  // Community phase 2 (forums, meet-ups, friends). Reachable only when the
  // build has COMMUNITY_BACKEND on; each screen explains itself otherwise.
  static const String communityHub = '/community/hub';
  static const String communityForums = '/community/forums';
  static const String communityForum = '/community/forum';
  static const String communityThread = '/community/thread';
  static const String communityCompose = '/community/compose';
  static const String communityRules = '/community/rules';
  static const String communityMeetups = '/community/meetups';
  static const String communityMeetup = '/community/meetup';
  static const String communityMeetupNew = '/community/meetups/new';
  static const String communityFriends = '/community/friends';
  static const String communityInvite = '/community/invite';
  static const String communityNotifications = '/community/notifications';
  static const String communityBlocked = '/community/blocked';
  static const String communityNotices = '/community/notices';
  // The Family tab: the real Family Wing, inside the bottom-nav shell.
  static const String family = '/family';
  static const String academy = '/academy';
  static const String academyGate = '/academy/gate';
  static const String player = '/player';
  static const String myAdditions = '/player/my-additions';
  static const String myPlaylists = '/player/playlists';
  static const String requestNasheed = '/player/request';
  static const String naatWords = '/player/words';
  static const String freeDownloads = '/player/downloads';
  static String academyLesson(String c, String u, String l) =>
      '/academy/lesson/$c/$u/$l';

  static const String profile = '/profile';
  static const String menu = '/menu';

  // Auth flow (WP4 — pending Founder approval)
  static const String login = '/auth/login';
  static const String signup = '/auth/signup';
  static const String reset = '/auth/reset';
  static const String verify = '/auth/verify';

  // Feature modules (WP5 — pending Founder approval)
  static const String prayerTimes = '/prayer';
  static const String afterPrayer = '/prayer/after';
  static const String quran = '/quran';
  static const String hadith = '/hadith';
  static const String feelings = '/feelings';
  static const String majlis = '/majlis';
  static const String majlisThread = '/majlis/thread';
  static const String majlisNew = '/majlis/new';
  static const String notes = '/notes';
  static const String downloads = '/downloads';
  static const String games = '/games';
  static const String trivia = '/games/trivia';
  static const String names99 = '/games/names99';
  static const String huda = '/huda';
  static const String hudaGuide = '/huda/guide';
  static const String familyTree = '/family-tree';

  /// The tree opened on one person (`?focus=<node id>`). A missing id opens
  /// the plain tree. The one place this path is built.
  static String familyTreeFocus(String? nodeId) =>
      (nodeId == null || nodeId.isEmpty)
          ? familyTree
          : '$familyTree?focus=${Uri.encodeQueryComponent(nodeId)}';
  static const String prophetsHistory = '/prophets/history';
  static const String familyTreeFull = '/family-tree/full';
  /// The children's corner: Arabic letters, games and the stories school.
  static const String kids = '/kids';
  static const String stories = '/stories';

  /// Books to download, read, keep or delete.
  static const String library = '/library';
  static const String libraryRead = '/library/read';
  static const String storyReader = '/stories/read';
  static const String newMuslimPath = '/new-muslim';
  static const String adhkar = '/adhkar';
  static const String tasbeeh = '/tasbeeh';
  static const String qibla = '/qibla';
  static const String calendar = '/calendar';
  static const String zakat = '/zakat';
  static const String share = '/share';
  /// Send the app link by message or email, or show its QR code.
  static const String shareApp = '/share-app';
  /// Add a mosque, halal-food place or community event to the map.
  static const String placesAdd = '/places/add';
  /// Founder-only moderation for community submissions (sign-in gated).
  static const String placesAdmin = '/places-admin';
  /// Beta feedback to the founders.
  static const String feedback = '/feedback';
  static const String helpImprove = '/help-improve';
  static const String helpImproveRate = '/help-improve/rate';
  static const String helpImproveIdeas = '/help-improve/ideas';
  static const String helpImproveMine = '/help-improve/mine';
  /// My log: private totals and a calendar of what the person logged.
  static const String tracking = '/my-log';
  static const String settings = '/settings';
  static const String sources = '/sources';
  static const String sourcesPolicy = '/sources/policy';
  static const String sourcesReview = '/sources/review';
  static const String quranBookmarks = '/quran/bookmarks';
  static const String sakina = '/sakina';
  /// "I need help": being heard by Hādi first, help lines one tap away.
  static const String needHelp = '/i-need-help';
  /// Body, Mind and Soul: how worship and living by Islam relate to the body,
  /// the mind and the soul (what the faith teaches, what research found).
  static const String bms = '/body-mind-soul';
  static const String bmsTopics = '/body-mind-soul/topics';
  static const String bmsTopic = '/body-mind-soul/topic';
  static const String bmsAsk = '/body-mind-soul/ask';
  static const String bmsCourse = '/body-mind-soul/course';
  static const String bmsMyths = '/body-mind-soul/myths';
  static const String bmsHabits = '/body-mind-soul/habits';
  static const String bmsReview = '/body-mind-soul/review';
  static const String bmsKids = '/body-mind-soul/kids';
  static const String bmsTimeline = '/body-mind-soul/timeline';
  static const String bmsKhutbahs = '/body-mind-soul/khutbahs';
  static const String bmsKhutbah = '/body-mind-soul/khutbah';
  static const String support = '/support';
  static const String supportSettings = '/settings/support';
  static const String parentListening = '/support/listening-to-your-child';
  static const String teacherGuidance = '/support/teachers';
  static const String kidsGrownups = '/kids/grownups';
  static const String kidsAsk = '/kids/ask';
  static const String sakinaSteady = '/sakina/steady';
  static const String sakinaMood = '/sakina/mood';
  static const String sakinaSafety = '/sakina/safety';
  static const String sakinaMarriage = '/sakina/marriage';
  static String surah(int number) => '/quran/$number';
  static String surahAt(int number, int ayah) => '/quran/$number?ayah=$ayah';

  static const String themeDemo = '/dev/theme';

  // ── Family management (multi-parent + teacher)
  static const String familyManagement = '/family/manage';
  static const String inviteParent = '/family/invite-parent';
  static const String inviteTeacher = '/family/invite-teacher';
  static const String teacherReview = '/teacher/review';
}

/// Routes that are tabs of the bottom-navigation shell. Opening one of these
/// with `push` would stack a second copy inside the shell, so they are
/// always reached with `go`.
const Set<String> kShellTabPaths = <String>{
  AppRoutes.home,
  AppRoutes.noor,
  AppRoutes.journey,
  AppRoutes.games,
  AppRoutes.explore,
  AppRoutes.family,
  AppRoutes.community,
  AppRoutes.hadi,
  AppRoutes.profile,
};

/// Where Back / Close goes when there is nothing to pop (a refreshed page, a
/// deep link, a screen reached with `go`). It is the screen the person was
/// most likely working in, so Close on a lesson stays in the learning area
/// instead of dropping a child on the adult Home. Unknown paths go Home.
String parentRouteOf(String path) {
  final String p = path.length > 1 && path.endsWith('/')
      ? path.substring(0, path.length - 1)
      : path;
  if (p.startsWith('/academy/letters/lesson/') ||
      p == '/academy/letters/placement') {
    return '/academy/letters';
  }
  if (p.startsWith('/academy/lesson/')) {
    final List<String> parts = p.split('/');
    // /academy/lesson/<course>/<unit>/<lesson> -> its course page.
    if (parts.length >= 4 && parts[3].isNotEmpty) {
      return '/academy/course/${parts[3]}';
    }
    return AppRoutes.academy;
  }
  if (p.startsWith('${AppRoutes.prophetsHistory}/')) return AppRoutes.prophetsHistory;
  if (p == AppRoutes.bms) return AppRoutes.explore;
  if (p.startsWith('${AppRoutes.bms}/')) return AppRoutes.bms;
  if (p.startsWith('/kids/')) return AppRoutes.kids;
  if (p.startsWith('/academy/')) return AppRoutes.academy;
  if (p.startsWith(AppRoutes.storyReader)) return AppRoutes.stories;
  if (p.startsWith(AppRoutes.libraryRead)) return AppRoutes.library;
  if (p.startsWith('${AppRoutes.huda}/')) return AppRoutes.huda;
  if (p.startsWith('${AppRoutes.feelings}/')) return AppRoutes.feelings;
  if (p.startsWith('${AppRoutes.sakina}/')) return AppRoutes.sakina;
  if (p == AppRoutes.afterPrayer) return AppRoutes.prayerTimes;
  if (p == AppRoutes.parentListening) return AppRoutes.family;
  if (p == AppRoutes.teacherGuidance) return AppRoutes.academy;
  if (p == AppRoutes.kidsGrownups || p == AppRoutes.kidsAsk) return AppRoutes.kids;
  if (p.startsWith('${AppRoutes.support}/')) return AppRoutes.support;
  if (p == AppRoutes.supportSettings) return AppRoutes.settings;
  if (p.startsWith('${AppRoutes.games}/')) return AppRoutes.games;
  if (p.startsWith('${AppRoutes.quran}/')) return AppRoutes.quran;
  if (p == AppRoutes.communityHub) return AppRoutes.community;
  if (p.startsWith('/community/')) return AppRoutes.communityHub;
  return AppRoutes.home;
}

/// True when [route] with this [extra] is already the screen on top, so a
/// second tap (or a double-fired tap) must not stack the same screen twice:
/// the second Close would then need another tap, or land on what is
/// underneath.
extension _OpenGuard on BuildContext {
  bool _alreadyOnTop(String route, String path, Object? extra) {
    try {
      final top = GoRouter.of(this).routerDelegate.currentConfiguration;
      if (top.uri.path != path) return false;
      return extra != null
          ? identical(top.extra, extra)
          : top.uri.toString() == route;
    } catch (_) {
      return false;
    }
  }
}

/// The route [AppNavigation.open] has just started and not yet drawn. A
/// second tap on the same target in the same frame is the same tap: a reply
/// that grows under the finger can deliver it before the first push is on
/// top, and each extra push stacks one more copy that Back then has to peel
/// off one by one. Cleared after the next frame.
String? _opening;

/// Navigation that keeps Back honest.
extension AppNavigation on BuildContext {
  /// Opens [route] ON TOP of the current screen, so Back / Close return to
  /// it (a hub's list, a reader's shelf) instead of jumping to Home. Shell
  /// tabs are reached with `go`, as they replace the stack by design.
  void open(String route, {Object? extra}) {
    final String path = Uri.tryParse(route)?.path ?? route;
    if (_alreadyOnTop(route, path, extra)) return;
    if (_opening == route) return;
    _opening = route;
    WidgetsBinding.instance.addPostFrameCallback((_) => _opening = null);
    WidgetsBinding.instance.scheduleFrame();
    if (kShellTabPaths.contains(path)) {
      go(route, extra: extra);
    } else if (_childSideways(path)) {
      // Child mode: from one child screen to the next replaces the screen
      // instead of stacking it, so Back (and the browser's Back) goes to Kids
      // Corner and does not walk every screen the child opened.
      pushReplacement(route, extra: extra);
    } else {
      push(route, extra: extra);
    }
  }

  bool _childSideways(String path) {
    if (!kChildMode.value || path == kChildHome) return false;
    try {
      final String cur =
          GoRouter.of(this).routerDelegate.currentConfiguration.uri.path;
      return cur != kChildHome && cur != '/' && cur != path;
    } catch (_) {
      return false;
    }
  }
}

/// The community phase 2 screens. No Ask Hādi pill on any of them: community
/// writing is opinion and never reaches Hādi, so the two are kept visibly
/// apart. Each screen is inert unless the build turns the backend on.
List<RouteBase> _communityRoutes() => <RouteBase>[
  GoRoute(
    path: AppRoutes.communityHub,
    pageBuilder: (c, s) => _fade(const CommunityHubScreen(), pill: false),
  ),
  GoRoute(
    path: AppRoutes.communityForums,
    pageBuilder: (c, s) => _fade(const ForumCategoriesScreen(), pill: false),
  ),
  GoRoute(
    path: '${AppRoutes.communityForum}/:slug',
    pageBuilder: (c, s) => _fade(
      ForumThreadListScreen(slug: s.pathParameters['slug']!),
      pill: false,
    ),
  ),
  GoRoute(
    path: '${AppRoutes.communityThread}/:id',
    pageBuilder: (c, s) => _fade(
      ForumThreadScreen(threadId: s.pathParameters['id']!),
      pill: false,
    ),
  ),
  GoRoute(
    path: '${AppRoutes.communityCompose}/:slug',
    pageBuilder: (c, s) => _fade(
      ForumComposeScreen(slug: s.pathParameters['slug']!),
      pill: false,
    ),
  ),
  GoRoute(
    path: AppRoutes.communityRules,
    pageBuilder: (c, s) => _fade(const CommunityRulesScreen(), pill: false),
  ),
  GoRoute(
    path: AppRoutes.communityMeetups,
    pageBuilder: (c, s) => _fade(const MeetupsScreen(), pill: false),
  ),
  GoRoute(
    path: AppRoutes.communityMeetupNew,
    pageBuilder: (c, s) => _fade(const MeetupCreateScreen(), pill: false),
  ),
  GoRoute(
    path: '${AppRoutes.communityMeetup}/:id',
    pageBuilder: (c, s) => _fade(
      MeetupDetailScreen(meetupId: s.pathParameters['id']!),
      pill: false,
    ),
  ),
  GoRoute(
    path: AppRoutes.communityFriends,
    pageBuilder: (c, s) => _fade(const FriendsScreen(), pill: false),
  ),
  GoRoute(
    path: AppRoutes.communityInvite,
    pageBuilder: (c, s) => _fade(const InviteScreen(), pill: false),
  ),
  GoRoute(
    path: AppRoutes.communityNotifications,
    pageBuilder: (c, s) => _fade(const NotificationsScreen(), pill: false),
  ),
  GoRoute(
    path: AppRoutes.communityBlocked,
    pageBuilder: (c, s) => _fade(const BlockedScreen(), pill: false),
  ),
  GoRoute(
    path: AppRoutes.communityNotices,
    pageBuilder: (c, s) => _fade(const NoticesScreen(), pill: false),
  ),
];

/// One page of the soft-fade transition. [pill] adds the "Ask Hādi" pill
/// inside the page (see [AskHadiPillHost]); pass false for the tabs of the
/// bottom-navigation shell, first-run, boards and readers whose content the
/// pill would cover.
CustomTransitionPage<void> _fade(Widget child, {bool pill = true}) {
  // The soft transition: every screen breathes in with a gentle fade and a
  // whisper of rise. Built to dodge the web's stuck-grey-veil freeze the
  // founders hit: NO ScaleTransition (texture compositing was the trigger),
  // NO secondaryAnimation parallax, symmetric reverse, short durations, and
  // an easeOutCubic that settles fast even when the user taps mid-flight.
  return CustomTransitionPage<void>(
    child: pill ? AskHadiPillHost(child: child) : child,
    transitionDuration: const Duration(milliseconds: 280),
    reverseTransitionDuration: const Duration(milliseconds: 220),
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      final curved = CurvedAnimation(
        parent: animation,
        curve: Curves.easeOutCubic,
        reverseCurve: Curves.easeInCubic,
      );
      return FadeTransition(
        opacity: curved,
        child: SlideTransition(
          position:
              Tween<Offset>(begin: const Offset(0, 0.035), end: Offset.zero)
                  .animate(curved),
          child: child,
        ),
      );
    },
  );
}

GoRouter buildRouter({String initialLocation = '/'}) {
  final GoRouter router = GoRouter(
    initialLocation: initialLocation,
    // Child mode: every address that is not for children goes to Kids Corner,
    // including links typed or restored from history. Turning child mode on or
    // off re-checks the current address.
    refreshListenable: kChildMode,
    redirect: (BuildContext context, GoRouterState state) =>
        childModeRedirect(state.uri.path) ??
        quickExitRedirect(state.uri.path, AppRoutes.home) ??
        // Elder Mode keeps its own home: Back, Home or a link to the busy
        // normal Home lands on the Elder home instead.
        (kElderModeOn && state.uri.path == AppRoutes.home
            ? ElderMode.homeRoute
            : null),
    // Any unknown link lands somewhere useful instead of a red error page.
    errorPageBuilder: (context, state) =>
        _fade(const NotFoundScreen(), pill: false),
    routes: [
      ...legalRoutes,
      // Onboarding flow (no bottom nav)
      // '/' is only an entry point: Home lives exactly once, inside the
      // bottom-nav shell at /home (the Home tab), so '/' forwards there.
      GoRoute(
          path: AppRoutes.splash,
          redirect: (context, state) => AppRoutes.home,
        ),
        // First-run gate: onboarding completes and sets ar.onboarded.v1.
        // main() routes here only when the pref is unset.
        GoRoute(
          path: AppRoutes.onboarding,
          // Back (or a stale history entry) must not reopen slides the person
          // already finished or skipped this session; Settings' replay link
          // carries ?replay=1.
          redirect: (context, state) => OnboardingScreen.shouldBounce(
                  completed: OnboardingScreen.completedThisSession,
                  uri: state.uri)
              ? AppRoutes.home
              : null,
          pageBuilder: (context, state) => _fade(const OnboardingScreen(), pill: false),
        ),
        GoRoute(
          path: AppRoutes.search,
          pageBuilder: (context, state) => _fade(const SearchScreen()),
        ),
        GoRoute(
          path: '/ramadan',
          pageBuilder: (context, state) => _fade(const RamadanScreen()),
        ),
        // HIDDEN with the finance screens (off-brand).
        GoRoute(
          path: '/settings/language',
          pageBuilder: (context, state) => _fade(const LanguageSettingsScreen()),
        ),
        GoRoute(
          path: '/masajid',
          pageBuilder: (context, state) => _fade(const MasjidFinderScreen()),
        ),
        // HIDDEN with the finance screens (off-brand).
        GoRoute(
          path: '/home/elder',
          pageBuilder: (context, state) => _fade(const ElderHomeScreen()),
        ),
        GoRoute(
          path: '/elder-care',
          pageBuilder: (context, state) => _fade(const ElderCareScreen()),
        ),
        GoRoute(
          path: '/home/quick',
          pageBuilder: (context, state) => _fade(const HomeQuickScreen()),
        ),
        GoRoute(
          path: '/games/invite',
          pageBuilder: (context, state) => _fade(
            GameInviteScreen(
              key: ValueKey<String>(state.uri.toString()),
              initialGame: GameInvite.gameFor(
                state.uri.queryParameters['game'] ?? '',
              ),
            ),
          ),
        ),
        GoRoute(
          path: '/games/ludo',
          pageBuilder: (context, state) => _fade(
            LudoScreen(
              initialMode:
                  int.tryParse(state.uri.queryParameters['mode'] ?? '') ?? 0,
              players:
                  int.tryParse(state.uri.queryParameters['players'] ?? '') ??
                      2,
              humans:
                  int.tryParse(state.uri.queryParameters['humans'] ?? '') ?? 0,
              inviteRoom: state.uri.queryParameters['room'],
              inviteSide: state.uri.queryParameters['side'],
            ),
            pill: false,
          ),
        ),
        GoRoute(
          path: '/games/shatranj',
          pageBuilder: (context, state) => _fade(
            ShatranjScreen(
              initialMode:
                  int.tryParse(state.uri.queryParameters['mode'] ?? '') ?? 0,
              level: switch (state.uri.queryParameters['d']) {
                'easy' || 'beginner' => ChessLevel.beginner,
                'challenge' || 'advanced' => ChessLevel.advanced,
                _ => ChessLevel.intermediate,
              },
              playAs: state.uri.queryParameters['as'] ?? 'white',
              minutes:
                  int.tryParse(state.uri.queryParameters['t'] ?? '') ?? 0,
              inviteRoom: state.uri.queryParameters['room'],
              inviteSide: state.uri.queryParameters['side'],
            ),
            pill: false,
          ),
        ),
        GoRoute(
          path: '/games/lineage',
          pageBuilder: (context, state) => _fade(LineageChallengeScreen(
            raceCode: state.uri.queryParameters['race'],
            raceSide: state.uri.queryParameters['side'],
            seed: int.tryParse(state.uri.queryParameters['seed'] ?? ''),
          )),
        ),
        GoRoute(
          path: '/games/hijrah',
          pageBuilder: (context, state) => _fade(const HijrahMapScreen()),
        ),
        GoRoute(
          path: AppRoutes.player,
          pageBuilder: (context, state) => _fade(PlayerScreen(
            key: ValueKey<String>('player-${state.uri.queryParameters['q'] ?? ''}'),
            initialQuery: (state.uri.queryParameters['q'] ?? '').replaceAll('-', ' '),
          )),
        ),
        GoRoute(
          path: AppRoutes.academyGate,
          pageBuilder: (context, state) => _fade(const AcademyGateScreen()),
        ),
        GoRoute(
          path: AppRoutes.majlis,
          pageBuilder: (context, state) => _fade(const MajlisScreen()),
        ),
        GoRoute(
          path: '${AppRoutes.majlisThread}/:id',
          pageBuilder: (context, state) => _fade(ThreadScreen(
            threadId: state.pathParameters['id']!,
            title: state.extra as String? ?? '',
            room: roomKeyOrNull(state.uri.queryParameters['room']) ??
                MajlisService.roomId,
          )),
        ),
        GoRoute(
          path: AppRoutes.majlisNew,
          pageBuilder: (context, state) => _fade(NewThreadScreen(
            room: roomKeyOrNull(state.uri.queryParameters['room']) ??
                MajlisService.roomId,
          )),
        ),
        ..._communityRoutes(),
        GoRoute(
          path: AppRoutes.notes,
          pageBuilder: (context, state) => _fade(const NotesScreen()),
        ),
        GoRoute(
          path: AppRoutes.downloads,
          pageBuilder: (context, state) => _fade(const DownloadsScreen()),
        ),
        GoRoute(
          path: AppRoutes.feelings,
          pageBuilder: (context, state) => _fade(const FeelingsScreen()),
        ),
        GoRoute(
          path: '${AppRoutes.feelings}/:id',
          pageBuilder: (context, state) => _fade(
            FeelingScreen(feelingId: state.pathParameters['id']!),
          ),
        ),
        // Stories Trivia now runs on the shared quiz engine, with a source
        // under every answer; the old link keeps working.
        GoRoute(
          path: AppRoutes.trivia,
          redirect: (context, state) => '/games/g/stories',
        ),
        // Ayah Completion is the "Complete the ayah" topic of Qur'an Knowledge.
        GoRoute(
          path: '/games/ayah',
          redirect: (context, state) => '/games/g/qk/setup?topic=ayah',
        ),
        GoRoute(
          path: '/games/history',
          pageBuilder: (context, state) => _fade(const GameHistoryScreen()),
        ),
        GoRoute(
          path: '/games/community',
          // Hidden until accounts and a community service exist.
          redirect: (context, state) =>
              kGamesCommunityEnabled ? null : AppRoutes.games,
          pageBuilder: (context, state) =>
              _fade(const CommunityGamesStubScreen()),
        ),
        GoRoute(
          // A friend's invitation: join the table and play the same game.
          path: '/games/race',
          pageBuilder: (context, state) {
            final String? code =
                GameInvite.cleanCode(state.uri.queryParameters['room']);
            return _fade(
              code == null
                  ? const GameInviteScreen()
                  : RaceTableScreen.guest(
                      key: ValueKey<String>(code), joinCode: code),
              pill: false,
            );
          },
        ),
        GoRoute(
          // Host: open a table for the game in the query and wait.
          path: '/games/race/host',
          pageBuilder: (context, state) {
            final Map<String, String> q =
                Map<String, String>.of(state.uri.queryParameters);
            final String game = q.remove('game') ?? '';
            return _fade(
              gameById(game) == null
                  ? const GameInviteScreen()
                  : RaceTableScreen.host(
                      key: ValueKey<String>(state.uri.toString()),
                      gameId: game,
                      query: q,
                    ),
              pill: false,
            );
          },
        ),
        GoRoute(
          path: '/games/memory',
          pageBuilder: (context, state) => _fade(
            MemoryGameScreen(
              key: ValueKey<String>(state.uri.toString()),
              players:
                  int.tryParse(state.uri.queryParameters['players'] ?? '') ??
                      1,
              pairs:
                  int.tryParse(state.uri.queryParameters['pairs'] ?? '') ?? 8,
              raceCode:
                  GameInvite.cleanCode(state.uri.queryParameters['race']),
              raceSide: state.uri.queryParameters['side'] == 'guest'
                  ? 'guest'
                  : 'host',
              seed: int.tryParse(state.uri.queryParameters['seed'] ?? ''),
            ),
            pill: false,
          ),
        ),
        GoRoute(
          path: '/games/g/:id',
          pageBuilder: (context, state) => _fade(
            GameDetailsScreen(gameId: state.pathParameters['id']!),
          ),
        ),
        GoRoute(
          path: '/games/g/:id/setup',
          pageBuilder: (context, state) => _fade(
            GameSetupScreen(
              gameId: state.pathParameters['id']!,
              initialTopic: state.uri.queryParameters['topic'],
              initialMode: state.uri.queryParameters['mode'],
            ),
          ),
        ),
        GoRoute(
          path: '/games/settings',
          pageBuilder: (context, state) => _fade(const GameSettingsScreen()),
        ),
        GoRoute(
          path: '/games/g/:id/play',
          pageBuilder: (context, state) {
            final String id = state.pathParameters['id']!;
            // A new key per start, so Play again never reuses a finished game.
            final Key key = ValueKey<String>(state.uri.toString());
            final GameEngineKind? kind = gameById(id)?.kind;
            final Map<String, String> q = state.uri.queryParameters;
            final String? raceCode = GameInvite.cleanCode(q['race']);
            final String raceSide = q['side'] == 'guest' ? 'guest' : 'host';
            final int? seed = int.tryParse(q['seed'] ?? '');
            if (kind == GameEngineKind.order) {
              return _fade(
                OrderPlayScreen(
                  key: key,
                  gameId: id,
                  topic: q['topic'],
                  raceCode: raceCode,
                  raceSide: raceSide,
                  seed: seed,
                ),
                pill: false,
              );
            }
            if (kind == GameEngineKind.words) {
              return _fade(
                id == 'scramble'
                    ? ScrambleScreen(
                        key: key,
                        raceCode: raceCode,
                        raceSide: raceSide,
                        seed: seed,
                      )
                    : id == 'arabic-spelling'
                        ? ArabicSpellingScreen(
                            key: key,
                            raceCode: raceCode,
                            raceSide: raceSide,
                            seed: seed,
                          )
                        : WordSearchScreen(
                            key: key,
                            raceCode: raceCode,
                            raceSide: raceSide,
                            seed: seed,
                          ),
                pill: false,
              );
            }
            return _fade(
              QuizPlayScreen(
                key: key,
                gameId: id,
                config: QuizConfig.fromQuery(id, state.uri.queryParameters),
                resume: state.uri.queryParameters['resume'] == '1',
                raceCode: GameInvite.cleanCode(
                    state.uri.queryParameters['race']),
                raceSide: state.uri.queryParameters['side'] == 'guest'
                    ? 'guest'
                    : 'host',
                seed: int.tryParse(state.uri.queryParameters['seed'] ?? ''),
              ),
              pill: false,
            );
          },
        ),
        GoRoute(
          path: '/games/g/:id/results',
          pageBuilder: (context, state) => _fade(
            GameResultScreen(
              gameId: state.pathParameters['id']!,
              resultId: state.uri.queryParameters['rid'],
            ),
          ),
        ),
        GoRoute(
          path: AppRoutes.names99,
          pageBuilder: (context, state) => _fade(const Names99Screen()),
        ),
        GoRoute(
          path: '/games/maze',
          pageBuilder: (context, state) => _fade(MazeScreen(
            key: ValueKey<String>(state.uri.toString()),
            raceCode: state.uri.queryParameters['race'],
            raceSide: state.uri.queryParameters['side'],
            seed: int.tryParse(state.uri.queryParameters['seed'] ?? ''),
          )),
        ),
        GoRoute(
          path: '/games/mathquest',
          pageBuilder: (context, state) => _fade(MathQuestScreen(
            key: ValueKey<String>(state.uri.toString()),
            raceCode: state.uri.queryParameters['race'],
            raceSide: state.uri.queryParameters['side'],
            seed: int.tryParse(state.uri.queryParameters['seed'] ?? ''),
          )),
        ),
        GoRoute(
          path: '/games/pattern',
          pageBuilder: (context, state) => _fade(PatternScreen(
            key: ValueKey<String>(state.uri.toString()),
            raceCode: state.uri.queryParameters['race'],
            raceSide: state.uri.queryParameters['side'],
            seed: int.tryParse(state.uri.queryParameters['seed'] ?? ''),
          )),
        ),
        GoRoute(
          path: '/games/sliding',
          pageBuilder: (context, state) => _fade(SlidingTileScreen(
            key: ValueKey<String>(state.uri.toString()),
            raceCode: state.uri.queryParameters['race'],
            raceSide: state.uri.queryParameters['side'],
            seed: int.tryParse(state.uri.queryParameters['seed'] ?? ''),
          )),
        ),
        GoRoute(
          path: '/games/merge',
          pageBuilder: (context, state) => _fade(NumberMergeScreen(
            key: ValueKey<String>(state.uri.toString()),
            raceCode: state.uri.queryParameters['race'],
            raceSide: state.uri.queryParameters['side'],
            seed: int.tryParse(state.uri.queryParameters['seed'] ?? ''),
          )),
        ),
        GoRoute(
          path: '/games/logicgrid',
          pageBuilder: (context, state) => _fade(LogicGridScreen(
            key: ValueKey<String>(state.uri.toString()),
            raceCode: state.uri.queryParameters['race'],
            raceSide: state.uri.queryParameters['side'],
            seed: int.tryParse(state.uri.queryParameters['seed'] ?? ''),
          )),
        ),
        GoRoute(
          path: '/games/colorsort',
          pageBuilder: (context, state) => _fade(ColourSortScreen(
            key: ValueKey<String>(state.uri.toString()),
            raceCode: state.uri.queryParameters['race'],
            raceSide: state.uri.queryParameters['side'],
            seed: int.tryParse(state.uri.queryParameters['seed'] ?? ''),
          )),
        ),
        GoRoute(
          path: '/games/tower',
          pageBuilder: (context, state) => _fade(TowerScreen(
            key: ValueKey<String>(state.uri.toString()),
            raceCode: state.uri.queryParameters['race'],
            raceSide: state.uri.queryParameters['side'],
            seed: int.tryParse(state.uri.queryParameters['seed'] ?? ''),
          )),
        ),
        GoRoute(
          path: '/games/familyquiz',
          pageBuilder: (context, state) => _fade(FamilyQuizScreen(key: ValueKey<String>(state.uri.toString()))),
        ),
        GoRoute(
          path: '/games/jigsaw',
          pageBuilder: (context, state) => _fade(JigsawScreen(
            key: ValueKey<String>(state.uri.toString()),
            raceCode: state.uri.queryParameters['race'],
            raceSide: state.uri.queryParameters['side'],
            seed: int.tryParse(state.uri.queryParameters['seed'] ?? ''),
          )),
        ),
        GoRoute(
          path: '/games/gooddeeds',
          pageBuilder: (context, state) => _fade(const GoodDeedsScreen()),
        ),
        GoRoute(
          path: '/games/seerahjourney',
          pageBuilder: (context, state) => _fade(const SeerahJourneyScreen()),
        ),
        GoRoute(
          path: '/games/hajjmapchallenge',
          pageBuilder: (context, state) => _fade(HajjMapChallengeScreen(
            key: ValueKey<String>(state.uri.toString()),
            raceCode: state.uri.queryParameters['race'],
            raceSide: state.uri.queryParameters['side'],
            seed: int.tryParse(state.uri.queryParameters['seed'] ?? ''),
          )),
        ),
        GoRoute(
          path: '/games/matching',
          pageBuilder: (context, state) => _fade(MatchingScreen(
            key: ValueKey<String>(state.uri.toString()),
            raceCode: state.uri.queryParameters['race'],
            raceSide: state.uri.queryParameters['side'],
            seed: int.tryParse(state.uri.queryParameters['seed'] ?? ''),
          )),
        ),
        GoRoute(
          path: '/games/flashcards',
          pageBuilder: (context, state) => _fade(FlashcardsScreen(key: ValueKey<String>(state.uri.toString()))),
        ),
        GoRoute(
          path: '/games/memnum',
          pageBuilder: (context, state) => _fade(MemoryNumbersScreen(
            key: ValueKey<String>(state.uri.toString()),
            raceCode: state.uri.queryParameters['race'],
            raceSide: state.uri.queryParameters['side'],
            seed: int.tryParse(state.uri.queryParameters['seed'] ?? ''),
          )),
        ),
        GoRoute(
          path: '/games/cluehunt',
          pageBuilder: (context, state) => _fade(ClueHuntScreen(
            key: ValueKey<String>(state.uri.toString()),
            raceCode: state.uri.queryParameters['race'],
            raceSide: state.uri.queryParameters['side'],
            seed: int.tryParse(state.uri.queryParameters['seed'] ?? ''),
          )),
        ),
        GoRoute(
          path: '/games/sudoku',
          pageBuilder: (context, state) => _fade(SudokuScreen(
            key: ValueKey<String>(state.uri.toString()),
            raceCode: state.uri.queryParameters['race'],
            raceSide: state.uri.queryParameters['side'],
            seed: int.tryParse(state.uri.queryParameters['seed'] ?? ''),
          )),
        ),
        GoRoute(
          path: '/games/connect4',
          pageBuilder: (context, state) => _fade(ConnectFourScreen(
            key: ValueKey<String>(state.uri.toString()),
            inviteRoom: state.uri.queryParameters['room'],
            inviteSide: state.uri.queryParameters['side'],
          )),
        ),
        GoRoute(
          path: '/games/draughts',
          pageBuilder: (context, state) => _fade(DraughtsScreen(
            key: ValueKey<String>(state.uri.toString()),
            inviteRoom: state.uri.queryParameters['room'],
            inviteSide: state.uri.queryParameters['side'],
          )),
        ),
        GoRoute(
          path: '/games/shapes',
          pageBuilder: (context, state) => _fade(MathQuestScreen(
            key: ValueKey<String>(state.uri.toString()),
            title: 'Shape Quest',
            tagline: 'Sides, corners and angles',
            build: buildShapeQuestions,
            raceCode: state.uri.queryParameters['race'],
            raceSide: state.uri.queryParameters['side'],
            seed: int.tryParse(state.uri.queryParameters['seed'] ?? ''),
          )),
        ),
        GoRoute(
          path: '/games/names99/quiz',
          pageBuilder: (context, state) => _fade(NamesQuizScreen(
            raceCode: state.uri.queryParameters['race'],
            raceSide: state.uri.queryParameters['side'],
            seed: int.tryParse(state.uri.queryParameters['seed'] ?? ''),
          )),
        ),
        GoRoute(
          path: AppRoutes.huda,
          pageBuilder: (context, state) => _fade(const HudaScreen()),
        ),
        GoRoute(
          path: AppRoutes.hudaGuide,
          // The guide id travels in `?id=` so a browser refresh or a pasted
          // link still opens it; `extra` is only a fast path.
          pageBuilder: (context, state) => _fade(GuideRouteScreen(
            guideId: state.uri.queryParameters['id'],
            guide: state.extra is Guide ? state.extra! as Guide : null,
          )),
        ),
        GoRoute(
          path: AppRoutes.familyTree,
          pageBuilder: (context, state) => _fade(
              FamilyTreeMapScreen(focus: state.uri.queryParameters['focus'])),
        ),
        GoRoute(
          path: AppRoutes.familyTreeFull,
          pageBuilder: (context, state) =>
              _fade(const FamilyTreeScreen()),
        ),
        GoRoute(
          path: AppRoutes.prophetsHistory,
          pageBuilder: (context, state) =>
              _fade(const ProphetsHistoryScreen()),
        ),
        GoRoute(
          path: '${AppRoutes.prophetsHistory}/:id',
          pageBuilder: (context, state) => _fade(
              ProphetHistoryPage(prophetId: state.pathParameters['id'] ?? '')),
        ),
        GoRoute(
          path: AppRoutes.noorReflections,
          pageBuilder: (context, state) =>
              _fade(const ReflectionsScreen(), pill: false),
        ),
        GoRoute(
          path: AppRoutes.kids,
          pageBuilder: (context, state) =>
              _fade(const KidsCornerScreen(), pill: false),
        ),
        GoRoute(
          path: '/kids/surahs',
          pageBuilder: (context, state) =>
              _fade(const KidsSurahsScreen(), pill: false),
        ),
        GoRoute(
          path: '/kids/path',
          pageBuilder: (context, state) =>
              _fade(const KidsPathScreen(), pill: false),
        ),
        GoRoute(
          path: '/kids/duas',
          pageBuilder: (context, state) =>
              _fade(const KidsDuasScreen(), pill: false),
        ),
        GoRoute(
          path: AppRoutes.kidsGrownups,
          pageBuilder: (context, state) =>
              _fade(const KidsGrownupsScreen(), pill: false),
        ),
        GoRoute(
          path: AppRoutes.kidsAsk,
          pageBuilder: (context, state) =>
              _fade(const KidsAskWasiaScreen(), pill: false),
        ),
        GoRoute(
          path: AppRoutes.stories,
          pageBuilder: (context, state) => _fade(
              StoriesScreen(shelf: state.uri.queryParameters['shelf'])),
        ),
        GoRoute(
          path: '/handout',
          pageBuilder: (context, state) => _fade(
            HandoutScreen(
              data: state.extra is HandoutData
                  ? state.extra as HandoutData
                  : null,
            ),
          ),
        ),
        GoRoute(
          path: AppRoutes.storyReader,
          // The story id travels in `?id=` so Back, a browser refresh or a
          // pasted link still opens the story. Callers pass `extra: story`;
          // the redirect adds the id to the URL (a missing story and a
          // missing id go back to the library).
          redirect: (context, state) {
            if ((state.uri.queryParameters['id'] ?? '').isNotEmpty) return null;
            final Object? extra = state.extra;
            if (extra is Story) {
              final String id = Uri.encodeQueryComponent(extra.id);
              return '${AppRoutes.storyReader}?id=$id';
            }
            return AppRoutes.stories;
          },
          pageBuilder: (context, state) {
            final Object? extra = state.extra;
            return _fade(StoryRouteScreen(
              key: ValueKey<String>(
                  'story-${state.uri.queryParameters['id'] ?? ''}'),
              storyId: state.uri.queryParameters['id'],
              story: extra is Story &&
                      extra.id == state.uri.queryParameters['id']
                  ? extra
                  : null,
            ));
          },
        ),
        GoRoute(
          path: AppRoutes.library,
          pageBuilder: (context, state) => _fade(const LibraryScreen()),
        ),
        GoRoute(
          path: AppRoutes.libraryRead,
          pageBuilder: (context, state) => _fade(LibraryReaderScreen(
            key: ValueKey<String>('lib-${state.uri.queryParameters['id'] ?? ''}'),
            bookId: state.uri.queryParameters['id'],
          )),
        ),
        GoRoute(
          path: AppRoutes.newMuslimPath,
          pageBuilder: (context, state) => _fade(const NewMuslimPathScreen()),
        ),

      // Auth flow (no bottom nav)
      GoRoute(
        path: AppRoutes.login,
        pageBuilder: (c, s) => _fade(const LoginScreen(), pill: false),
      ),
      GoRoute(
        path: AppRoutes.signup,
        pageBuilder: (c, s) => _fade(const SignUpScreen(), pill: false),
      ),
      GoRoute(
        path: AppRoutes.reset,
        pageBuilder: (c, s) => _fade(const ResetScreen(), pill: false),
      ),
      GoRoute(
        path: AppRoutes.verify,
        pageBuilder: (c, s) => _fade(const VerifyScreen(), pill: false),
      ),

      // Feature modules (no bottom nav)
      GoRoute(
        path: AppRoutes.prayerTimes,
        pageBuilder: (c, s) => _fade(const PrayerTimesScreen()),
      ),
      GoRoute(
        path: AppRoutes.afterPrayer,
        pageBuilder: (c, s) => _fade(const AfterPrayerScreen()),
      ),
      GoRoute(
        path: AppRoutes.quran,
        pageBuilder: (c, s) => _fade(const QuranScreen()),
      ),
      GoRoute(
        path: AppRoutes.hadith,
        pageBuilder: (c, s) => _fade(
          HadithScreen(
            initialNumber: int.tryParse(s.uri.queryParameters['n'] ?? ''),
            savedOnly: s.uri.queryParameters['saved'] == '1',
          ),
        ),
      ),
      GoRoute(
        path: AppRoutes.adhkar,
        pageBuilder: (c, s) => _fade(AdhkarScreen(
          key: ValueKey<String>('adhkar-${s.uri.queryParameters['set']}'),
          initialSet: s.uri.queryParameters['set'],
        )),
      ),
      GoRoute(
        path: AppRoutes.tasbeeh,
        pageBuilder: (c, s) => _fade(const TasbeehScreen(), pill: false),
      ),
      GoRoute(
        path: AppRoutes.qibla,
        pageBuilder: (c, s) => _fade(const QiblaScreen()),
      ),
      GoRoute(
        path: AppRoutes.calendar,
        pageBuilder: (c, s) => _fade(const CalendarScreen()),
      ),
      GoRoute(
        path: AppRoutes.zakat,
        pageBuilder: (c, s) => _fade(const ZakatScreen()),
      ),
      GoRoute(
        path: AppRoutes.share,
        pageBuilder: (c, s) => _fade(const ShareScreen()),
      ),
      GoRoute(
        path: AppRoutes.shareApp,
        pageBuilder: (c, s) => _fade(const ShareAppScreen()),
      ),
      GoRoute(
        path: AppRoutes.placesAdd,
        pageBuilder: (c, s) {
          final Object? extra = s.extra;
          final Map<String, Object?> m =
              extra is Map<String, Object?> ? extra : const {};
          return _fade(AddPlaceScreen(
            initialType: (m['type'] as String?) ?? 'mosque',
            lat: (m['lat'] as num?)?.toDouble(),
            lon: (m['lon'] as num?)?.toDouble(),
          ));
        },
      ),
      GoRoute(
        path: AppRoutes.placesAdmin,
        pageBuilder: (c, s) => _fade(const PlacesModerationScreen()),
      ),
      GoRoute(
        path: AppRoutes.feedback,
        pageBuilder: (c, s) => _fade(FeedbackScreen(
            initialKind: FeedbackKindInfo.fromId(
                s.uri.queryParameters['kind']))),
      ),
      GoRoute(
        path: AppRoutes.helpImprove,
        pageBuilder: (c, s) => _fade(const HelpImproveScreen()),
      ),
      GoRoute(
        path: AppRoutes.helpImproveRate,
        pageBuilder: (c, s) => _fade(const RateAppScreen()),
      ),
      GoRoute(
        path: AppRoutes.helpImproveIdeas,
        pageBuilder: (c, s) => _fade(const IdeasScreen()),
      ),
      GoRoute(
        path: AppRoutes.helpImproveMine,
        pageBuilder: (c, s) => _fade(const MyFeedbackScreen()),
      ),
      GoRoute(
        path: AppRoutes.tracking,
        pageBuilder: (c, s) => _fade(const TrackingScreen()),
      ),
      GoRoute(
        path: AppRoutes.myAdditions,
        pageBuilder: (c, s) => _fade(const MyAdditionsScreen()),
      ),
      GoRoute(
        path: AppRoutes.myPlaylists,
        pageBuilder: (c, s) => _fade(const PlaylistsScreen()),
      ),
      GoRoute(
        path: AppRoutes.requestNasheed,
        pageBuilder: (c, s) => _fade(const RequestNasheedScreen()),
      ),
      GoRoute(
        path: AppRoutes.freeDownloads,
        pageBuilder: (c, s) => _fade(const FreeDownloadsScreen()),
      ),
      GoRoute(
        path: AppRoutes.naatWords,
        pageBuilder: (c, s) => _fade(const NaatWordsScreen()),
      ),
      GoRoute(
        path: '${AppRoutes.naatWords}/add',
        pageBuilder: (c, s) => _fade(const AddPoemScreen()),
      ),
      GoRoute(
        path: '${AppRoutes.naatWords}/:id',
        pageBuilder: (c, s) =>
            _fade(NaatReaderScreen(id: s.pathParameters['id'] ?? '')),
      ),
      GoRoute(
        path: AppRoutes.settings,
        // No Ask Hadi pill here: it sat over the Text size choices and a
        // first tap on "Large" opened the chat instead.
        pageBuilder: (c, s) => _fade(const SettingsScreen(), pill: false),
      ),
      GoRoute(
        path: AppRoutes.sources,
        pageBuilder: (c, s) => _fade(const SourcesScreen()),
      ),
      GoRoute(
        path: AppRoutes.sourcesPolicy,
        pageBuilder: (c, s) => _fade(const ContentPolicyScreen()),
      ),
      GoRoute(
        path: AppRoutes.sourcesReview,
        pageBuilder: (c, s) => _fade(const ReviewStatusScreen()),
      ),
      GoRoute(
        path: AppRoutes.sakina,
        pageBuilder: (c, s) => _fade(const SakinaScreen()),
      ),
      GoRoute(
        path: AppRoutes.bms,
        pageBuilder: (c, s) => _fade(const BmsHubScreen()),
      ),
      GoRoute(
        path: AppRoutes.bmsTopics,
        pageBuilder: (c, s) => _fade(
          BmsListScreen(
            pillar: s.uri.queryParameters['pillar'],
            evidence: s.uri.queryParameters['evidence'],
            elderOnly: s.uri.queryParameters['elder'] == '1',
          ),
        ),
      ),
      GoRoute(
        path: AppRoutes.bmsTopic,
        pageBuilder: (c, s) => _fade(
          BmsTopicScreen(
            key: ValueKey<String>('bms-topic-${s.uri.queryParameters['id']}'),
            topicId: s.uri.queryParameters['id'] ?? '',
          ),
        ),
      ),
      GoRoute(
        path: AppRoutes.bmsAsk,
        pageBuilder: (c, s) => _fade(
          BmsAskScreen(
            key: ValueKey<String>('bms-ask-${s.uri.queryParameters['q']}'),
            initialQuery: s.uri.queryParameters['q'],
          ),
        ),
      ),
      GoRoute(
        path: AppRoutes.bmsCourse,
        pageBuilder: (c, s) => _fade(
          BmsCourseScreen(
            key: ValueKey<String>('bms-course-${s.uri.queryParameters['day']}'),
            day: int.tryParse(s.uri.queryParameters['day'] ?? ''),
          ),
        ),
      ),
      GoRoute(
        path: AppRoutes.bmsMyths,
        pageBuilder: (c, s) => _fade(const BmsMythScreen()),
      ),
      GoRoute(
        path: AppRoutes.bmsHabits,
        pageBuilder: (c, s) => _fade(const BmsHabitsScreen()),
      ),
      GoRoute(
        path: AppRoutes.bmsReview,
        pageBuilder: (c, s) => _fade(const BmsReviewScreen()),
      ),
      GoRoute(
        path: AppRoutes.bmsKids,
        pageBuilder: (c, s) => _fade(const BmsKidsScreen()),
      ),
      GoRoute(
        path: AppRoutes.bmsTimeline,
        pageBuilder: (c, s) => _fade(const BmsTimelineScreen()),
      ),
      GoRoute(
        path: AppRoutes.bmsKhutbahs,
        pageBuilder: (c, s) => _fade(const BmsKhutbahListScreen()),
      ),
      GoRoute(
        path: AppRoutes.bmsKhutbah,
        pageBuilder: (c, s) => _fade(
          BmsKhutbahScreen(
            key: ValueKey<String>('bms-khutbah-${s.uri.queryParameters['id']}'),
            khutbahId: s.uri.queryParameters['id'] ?? '',
          ),
        ),
      ),
      GoRoute(
        path: AppRoutes.needHelp,
        pageBuilder: (c, s) => _fade(const NeedHelpScreen(), pill: false),
      ),
      GoRoute(
        path: AppRoutes.support,
        pageBuilder: (c, s) => _fade(const SupportHubScreen(), pill: false),
      ),
      GoRoute(
        path: AppRoutes.teacherGuidance,
        pageBuilder: (c, s) => _fade(const TeacherGuidanceScreen(), pill: false),
      ),
      GoRoute(
        path: AppRoutes.parentListening,
        pageBuilder: (c, s) => _fade(const ParentListeningScreen(), pill: false),
      ),
      GoRoute(
        path: '${AppRoutes.support}/:id',
        pageBuilder: (c, s) => _fade(
          SupportPathwayScreen(id: s.pathParameters['id'] ?? ''),
          pill: false,
        ),
      ),
      GoRoute(
        path: AppRoutes.supportSettings,
        pageBuilder: (c, s) => _fade(const SupportWellbeingScreen(), pill: false),
      ),
      // The three small tools are real routes so the browser Back button and
      // the in-app arrow both return to Sakina.
      GoRoute(
        path: AppRoutes.sakinaSteady,
        pageBuilder: (c, s) => _fade(const SteadyScreen()),
      ),
      GoRoute(
        path: AppRoutes.sakinaMood,
        pageBuilder: (c, s) => _fade(const MoodCheckInScreen()),
      ),
      GoRoute(
        path: AppRoutes.sakinaSafety,
        pageBuilder: (c, s) => _fade(const SafetyPlanScreen()),
      ),
      // The two-way marriage room, opened from the Sakina marriage room.
      GoRoute(
        path: AppRoutes.sakinaMarriage,
        pageBuilder: (c, s) => _fade(const MarriageScreen()),
      ),
      GoRoute(
        path: AppRoutes.quranBookmarks,
        pageBuilder: (c, s) => _fade(const QuranBookmarksScreen()),
      ),
      GoRoute(
        path: '/quran/:surah',
        pageBuilder: (c, s) {
          final int? number = int.tryParse(s.pathParameters['surah'] ?? '');
          // A surah is 1-114; anything else is a page that is not there
          // (it used to open Al-Fatihah or An-Nas silently).
          if (number == null || number < 1 || number > 114) {
            return _fade(
              const NotFoundScreen(message: 'That surah is not here.'),
              pill: false,
            );
          }
          return _fade(
            SurahReaderScreen(
              number: number,
              // "?ayah=255" opens at that ayah (the Ayat al-Kursi shortcut).
              startAyah: int.tryParse(s.uri.queryParameters['ayah'] ?? ''),
              autoPlay: <String>['1', '2'].contains(s.uri.queryParameters['play']),
              withTranslationVoice: s.uri.queryParameters['play'] == '2',
            ),
            pill: false,
          );
        },
      ),

      // Standalone destinations
      GoRoute(
        path: AppRoutes.menu,
        pageBuilder: (c, s) => _fade(const MenuScreen()),
      ),
      GoRoute(
        path: AppRoutes.academy,
        pageBuilder: (context, state) => _fade(const AcademyHomeScreen()),
      ),
      GoRoute(
        path: '/quran/madinah/:surah/:count',
        pageBuilder: (context, state) {
          final p = state.pathParameters;
          // A link can carry anything: a surah is 1-114 and an ayah count is
          // a whole number of at least 1 (the longest surah has 286). Anything
          // else is a page that is not there, never an exception.
          final int? surah = int.tryParse(p['surah'] ?? '');
          final int? count = int.tryParse(p['count'] ?? '');
          if (surah == null ||
              count == null ||
              surah < 1 ||
              surah > 114 ||
              count < 1 ||
              count > 286) {
            return _fade(
              const NotFoundScreen(message: 'That page of the Qur\u2019an is not here.'),
              pill: false,
            );
          }
          return _fade(
            MadinahReaderView(surah: surah, ayahCount: count),
            pill: false,
          );
        },
      ),
      GoRoute(
        path: '/academy/hifz',
        pageBuilder: (context, state) => _fade(
          HifzPlannerScreen(
            // '?surah=N' opens the planner on that surah (the Qur'an
            // reader's "Memorise this surah").
            initialSurah: int.tryParse(
              state.uri.queryParameters['surah'] ?? '',
            ),
          ),
        ),
      ),
      GoRoute(
        path: '/academy/arabic-language',
        pageBuilder: (context, state) => _fade(const ArabicLanguageSchoolScreen()),
      ),
      GoRoute(
        path: '/academy/aqeedah',
        pageBuilder: (context, state) => _fade(const AqeedahSchoolScreen()),
      ),
      GoRoute(
        path: '/academy/hadith',
        pageBuilder: (context, state) => _fade(const HadithSchoolScreen()),
      ),
      GoRoute(
        path: '/academy/seerah',
        pageBuilder: (context, state) => _fade(const SeerahSchoolScreen()),
      ),
      GoRoute(
        path: '/academy/history',
        pageBuilder: (context, state) => _fade(const HistorySchoolScreen()),
      ),
      GoRoute(
        path: '/academy/stories',
        pageBuilder: (context, state) => _fade(const StoriesSchoolScreen()),
      ),
      GoRoute(
        path: '/academy/character',
        pageBuilder: (context, state) => _fade(const CharacterSchoolScreen()),
      ),
      GoRoute(
        path: '/academy/family-life',
        pageBuilder: (context, state) => _fade(const FamilySchoolScreen()),
      ),
      GoRoute(
        path: '/academy/youth',
        pageBuilder: (context, state) => _fade(const YouthSchoolScreen()),
      ),
      GoRoute(
        path: '/academy/womens',
        pageBuilder: (context, state) => _fade(const WomensSchoolScreen()),
      ),
      GoRoute(
        path: '/academy/transactions',
        pageBuilder: (context, state) => _fade(const TransactionsSchoolScreen()),
      ),
      GoRoute(
        path: '/academy/end-of-life',
        pageBuilder: (context, state) => _fade(const EndOfLifeSchoolScreen()),
      ),
      GoRoute(
        path: '/academy/dawah',
        pageBuilder: (context, state) => _fade(const DawahSchoolScreen()),
      ),
      GoRoute(
        path: '/academy/health',
        pageBuilder: (context, state) => _fade(const HealthSchoolScreen()),
      ),
      GoRoute(
        path: '/academy/hisn',
        pageBuilder: (context, state) => _fade(const HisnAlMuslimScreen()),
      ),
      GoRoute(
        path: '/academy/hajj-umrah-pack',
        pageBuilder: (context, state) => _fade(const HajjUmrahPackScreen()),
      ),
      GoRoute(
        path: '/academy/ramadan-mode',
        pageBuilder: (context, state) => _fade(const RamadanModeScreen()),
      ),
      GoRoute(
        path: '/academy/qa',
        pageBuilder: (context, state) => _fade(const QaBankScreen()),
      ),
      GoRoute(
        path: '/academy/dua',
        pageBuilder: (context, state) => _fade(const DuaSchoolScreen()),
      ),
      // Founder console and theme demo: debug builds, or a release built
      // with --dart-define=FOUNDER_TOOLS=true. Never open to every visitor.
      if (kFounderTools)
        GoRoute(
          path: '/founder',
          pageBuilder: (context, state) => _fade(const FounderConsoleScreen()),
        ),
      GoRoute(
        path: '/academy/audio-packs',
        pageBuilder: (context, state) => _fade(const AudioPacksScreen()),
      ),
      GoRoute(
        path: '/academy/dhikr',
        pageBuilder: (context, state) => _fade(const DhikrSessionScreen(), pill: false),
      ),
      GoRoute(
        path: '/academy/review',
        pageBuilder: (context, state) => _fade(const ReviewSessionScreen(), pill: false),
      ),
      GoRoute(
        path: '/academy/letters',
        pageBuilder: (context, state) => _fade(const LettersLessonsScreen()),
        routes: [
          GoRoute(
            path: 'placement',
            pageBuilder: (context, state) =>
                _fade(const LettersPlacementScreen(), pill: false),
          ),
          GoRoute(
            path: 'lesson/:id',
            pageBuilder: (context, state) => _fade(
              // Keyed by lesson: "Next lesson" lands on the same route
              // pattern, and without a key the old screen state would be
              // reused (wrong lesson, old step).
              LessonRunnerScreen(
                key: ValueKey<String>('letters-${state.pathParameters['id']!}'),
                lessonId: state.pathParameters['id']!,
              ),
              pill: false,
            ),
          ),
        ],
      ),
      GoRoute(
        path: '/academy/family',
        pageBuilder: (context, state) =>
            _fade(const FamilyScreen(), pill: false),
      ),
      GoRoute(
        path: '/academy/exam/:id',
        pageBuilder: (context, state) =>
            _fade(ExamScreen(examId: state.pathParameters['id']!), pill: false),
      ),
      GoRoute(
        path: '/academy/juz-amma',
        pageBuilder: (context, state) => _fade(const JuzAmmaScreen()),
      ),
      GoRoute(
        path: '/academy/road',
        pageBuilder: (context, state) => _fade(const RoadScreen()),
      ),
      GoRoute(
        path: '/academy/recitation',
        pageBuilder: (context, state) => _fade(const TajweedCardsScreen()),
      ),
      GoRoute(
        path: '/academy/quranic-arabic',
        pageBuilder: (context, state) => _fade(const WordDeckScreen()),
      ),
      GoRoute(
        path: '/academy/understanding',
        pageBuilder: (context, state) => _fade(const UnderstandingSchoolScreen()),
      ),
      GoRoute(
        path: '/academy/course/:course',
        pageBuilder: (context, state) => _fade(CourseOverviewScreen(
          key: ValueKey<String>('course-${state.pathParameters['course']!}'),
          courseId: state.pathParameters['course']!,
        )),
      ),
      GoRoute(
        path: '/academy/lesson/:course/:unit/:lesson',
        pageBuilder: (context, state) {
          final p = state.pathParameters;
          return _fade(LessonEntryScreen(
            key: ValueKey<String>('lesson-${p['lesson']!}'),
            courseId: p['course']!,
            unitId: p['unit']!,
            lessonId: p['lesson']!,
          ), pill: false);
        },
      ),
      if (kFounderTools)
        GoRoute(
          path: AppRoutes.themeDemo,
          pageBuilder: (c, s) => _fade(const ThemeDemoScreen()),
        ),

      // Bottom-nav shell: Home · Faith · Family · Hādi · You
      StatefulShellRoute.indexedStack(
        builder: (context, state, shell) {
          return Scaffold(
            body: shell,
            // Child mode has no menus to wander into.
            bottomNavigationBar: ValueListenableBuilder<bool>(
              valueListenable: kChildMode,
              builder: (BuildContext context, bool childMode, Widget? _) =>
                  childMode
                      ? const SizedBox.shrink()
                      : AppBottomNav(shell: shell),
            ),
          );
        },
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.home,
                pageBuilder: (c, s) => _fade(const HomeScreen(), pill: false),
              ),
              GoRoute(
                path: AppRoutes.noor,
                pageBuilder: (c, s) => _fade(const NoorScreen(), pill: false),
              ),
              GoRoute(
                path: AppRoutes.journey,
                pageBuilder: (c, s) => _fade(const JourneyScreen(), pill: false),
              ),
              // The Games hub keeps the bottom navigation in view; the games
              // themselves are full screen outside the shell.
              GoRoute(
                path: AppRoutes.games,
                pageBuilder: (c, s) => _fade(const GamesScreen(), pill: false),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.explore,
                pageBuilder: (c, s) => _fade(const ExploreScreen(), pill: false),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              // First route = what the Family tab opens: the Family Wing.
              GoRoute(
                path: AppRoutes.family,
                pageBuilder: (c, s) => _fade(const FamilyScreen(), pill: false),
              ),
              // Family management routes (full-screen, outside bottom nav)
              GoRoute(
                path: AppRoutes.familyManagement,
                pageBuilder: (c, s) => _fade(const FamilyManagementScreen(), pill: false),
              ),
              GoRoute(
                path: AppRoutes.inviteParent,
                pageBuilder: (c, s) => _fade(const InviteParentScreen(), pill: false),
              ),
              GoRoute(
                path: AppRoutes.inviteTeacher,
                pageBuilder: (c, s) => _fade(const InviteTeacherScreen(), pill: false),
              ),
              GoRoute(
                path: AppRoutes.teacherReview,
                pageBuilder: (c, s) => _fade(const TeacherReviewScreen(), pill: false),
              ),
              GoRoute(
                path: '/family/child/:childId/progress',
                pageBuilder: (c, s) => _fade(
                  ChildProgressScreen(childId: s.pathParameters['childId']!),
                  pill: false,
                ),
              ),
              GoRoute(
                path: '/family/child/:childId/wasia',
                pageBuilder: (c, s) => _fade(
                  WasiaParentChatScreen(childId: s.pathParameters['childId']!),
                  pill: false,
                ),
              ),
              GoRoute(
                path: AppRoutes.community,
                pageBuilder: (c, s) => _fade(const CommunityScreen(), pill: false),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.hadi,
                // A question can arrive as /hadi?q=... or as the route extra
                // (a String); Hādi asks it once when the screen opens.
                pageBuilder: (c, s) => _fade(
                  HadiScreen(
                    initialQuery: s.uri.queryParameters['q'] ??
                        (s.extra is String ? s.extra as String : null),
                  ),
                  pill: false,
                ),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.profile,
                pageBuilder: (c, s) => _fade(const ProfileScreen(), pill: false),
              ),
            ],
          ),
        ],
      ),
    ],
  );
  // Remember the last real screen, for "where were you?" in Help improve.
  router.routerDelegate.addListener(() {
    LastScreen.note(router.routerDelegate.currentConfiguration.uri.path);
  });
  return router;
}
