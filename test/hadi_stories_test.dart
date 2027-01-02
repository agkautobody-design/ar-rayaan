import 'dart:convert';
import 'dart:io';

import 'package:ar_rayaan/features/hadi/application/hadi_controller.dart';
import 'package:ar_rayaan/features/hadi/data/hadi_stories.dart';
import 'package:ar_rayaan/features/hadi/data/offline_hadi_provider.dart';
import 'package:flutter_test/flutter_test.dart';

List<Map<dynamic, dynamic>> _disk() {
  final List<Map<dynamic, dynamic>> out = <Map<dynamic, dynamic>>[];
  for (final String pack in HadiStories.packs) {
    final List<dynamic> list = json
        .decode(File('assets/stories/$pack.json').readAsStringSync())
        as List<dynamic>;
    for (final dynamic s in list) {
      if (s is Map) out.add(<dynamic, dynamic>{...s, '_pack': pack});
    }
  }
  return out;
}

void main() {
  setUp(() => HadiStories.debugSetLibrary(_disk()));
  tearDown(() => HadiStories.debugSetLibrary(null));

  test('every story in every searched shelf is an id Hadi may open', () {
    final Set<String> seen = <String>{};
    for (final Map<dynamic, dynamic> s in _disk()) {
      final String id = s['id'] as String;
      expect(seen.add(id), isTrue, reason: 'duplicate id $id');
      expect(HadiTokens.isAllowed('/stories/read?id=$id'), isTrue,
          reason: id);
    }
    expect(seen.length, greaterThan(200));
    expect(HadiTokens.isAllowed('/stories/read?id=../../x'), isFalse);
    expect(HadiTokens.isAllowed('/stories/read?id=dua-anxiety'), isFalse);
  });

  test('the night journey story is found and linked', () async {
    final String? a =
        await HadiStories.reply('tell me the story of the night journey');
    expect(a, isNotNull);
    expect(a!, contains('[GO:/stories/read?id=seerah-07]'));
    expect(a, contains('as the app tells it'));
    expect(a, contains('Label:'));
  });

  test('a khutbah is found by its topic', () async {
    final String? a =
        await HadiStories.reply('i want a khutbah about patience');
    expect(a, isNotNull);
    expect(a!, contains('Here is the khutbah'));
    expect(RegExp(r'\[GO:/stories/read\?id=kh-[a-z0-9_\-]+\]').hasMatch(a),
        isTrue);
  });

  test('a khutbah with no topic is one of the library\'s khutbahs', () async {
    final String? a = await HadiStories.reply('give me a khutbah');
    expect(a, isNotNull);
    expect(a!, contains('[GO:/stories/read?id=kh-'));
    expect(await HadiStories.reply('give me a khutbah'), a);
  });

  test('what khutbahs exist is answered with the list', () async {
    final String? a = await HadiStories.reply('what khutbahs do you have');
    expect(a, isNotNull);
    expect(a!, contains('each with its sources'));
    expect(a, contains('22 khutbahs'));
    expect(a, contains('[GO:/stories]'));
  });

  test('a khutbah on a topic the library lacks lists what it has', () async {
    final String? a =
        await HadiStories.reply('khutbah about submarines and volcanoes');
    expect(a, isNotNull);
    expect(a!, contains('did not find a khutbah on that exact topic'));
  });

  test('other stories come from their own shelves', () async {
    final String? a =
        await HadiStories.reply('tell me the story of the year of the elephant');
    expect(a, isNotNull);
    expect(a!, contains('[GO:/stories/read?id=seerah-01]'));
  });

  test('plain questions are left to the older answers', () async {
    expect(await HadiStories.reply('tell me about ramadan'), isNull);
    expect(await HadiStories.reply('how do i pray fajr'), isNull);
    expect(await HadiStories.reply('is it haram to tell a story about a jinn'),
        isNull);
    expect(await HadiStories.reply('tell me a story'), isNull);
    expect(await HadiStories.reply('story time'), isNull);
    expect(await HadiStories.reply('I want a bedtime story'), isNull);
    expect(await HadiStories.reply('can you tell me a short story for kids'),
        isNull);
  });

  test('the provider answers a story request from the library', () async {
    final String a = await const OfflineHadiProvider()
        .ask('read me the story of the night journey', const []);
    expect(a, contains('seerah-07'));
  });
}
