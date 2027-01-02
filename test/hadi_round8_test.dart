import 'package:ar_rayaan/features/hadi/data/hadi_core.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('round 8 persona answers route to their entries', () {
    final Map<String, String> ids = <String, String>{
      'what is the dua before eating':
          'dua-before-eating',
      'what is the sunnah way to sleep':
          'sunnah-sleep',
      'how do i perform the funeral prayer':
          'how-funeral-prayer',
      'how do i deal with anger':
          'how-deal-anger',
      'i cant concentrate in salah':
          'khushu-focus-prayer',
      'can a woman pray without hijab at home alone':
          'woman-pray-no-hijab-home',
      'can i pray with makeup on':
          'makeup-and-prayer',
      'is plastic surgery permissible':
          'plastic-surgery-ruling',
      'how do i thank allah':
          'how-to-thank-allah',
      'what does islam say about mental health':
          'islam-mental-health',
      'must a man pray in the mosque':
          'man-must-pray-in-mosque',
      'why is fajr prayer so important':
          'importance-of-fajr',
      'how do i make tawbah':
          'how-to-make-tawbah',
      'can i swear an oath by allah casually':
          'oath-by-allah-casual',
    };
    ids.forEach((String q, String id) {
      test(q, () {
        expect(HadiCore.match(q)?.id, id);
      });
    });
  });
}
