import 'package:flutter_test/flutter_test.dart';
import 'package:ar_rayaan/features/hadi/grounding/distress_signal.dart';
import 'package:ar_rayaan/features/hadi/grounding/support_signal.dart';

void main() {
  test('a plain question with a loose word is not a feeling', () {
    expect(DistressSignal.packFor('can a woman travel alone for work'), isNull);
    expect(DistressSignal.carriesFeeling(
        'i forgot to say bismillah before eating is my meal ruined'), isFalse);
  });

  test('a stated feeling still gets heard', () {
    expect(DistressSignal.packFor('i feel so alone and nobody cares'), isNotNull);
    expect(DistressSignal.carriesFeeling('i feel so empty and sad lately'), isTrue);
  });

  test('alcohol in a product that is not drunk is a rule question', () {
    expect(
        SupportSignal.classify(
            'i know alcohol is haram but what about using hand sanitizer'),
        isNull);
    expect(SupportSignal.classify('is it ok to wear perfume that has alcohol in it'),
        isNull);
  });

  test('a person struggling with alcohol still gets heard', () {
    expect(SupportSignal.classify('i drank again last night and cannot stop'),
        isNotNull);
  });
}
