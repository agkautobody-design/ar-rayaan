import 'package:ar_rayaan/features/hadi/data/hadi_core.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {

  group('round 7 persona answers route to their entries', () {
    final Map<String, String> ids = <String, String>{
      'can i sit on a chair to pray because of my knees':
          'pray-sitting-chair-knees',
      'can i go to my sisters church wedding':
          'attend-church-wedding',
      'can i touch a patient of the opposite sex as a nurse':
          'nurse-touch-opposite-sex',
      'i have to work on friday during jummah what do i do':
          'jummah-work-conflict',
      'can i read quran while breastfeeding':
          'quran-while-breastfeeding',
      'what dua to read over my newborn baby':
          'newborn-baby-dua-aqiqah',
      'how do i know islam is the true religion':
          'how-do-i-know-islam-true',
      'can i short sell stocks':
          'derivatives-short-options',
      'what dua for an easy delivery':
          'dua-easy-delivery',
      'is it okay to have an ultrasound':
          'ultrasound-medical-tests',
      'i have panic attacks before prayer':
          'anxiety-medication-prayer',
      'how do i stop overthinking about allah':
          'waswas-about-allah',
      'how much does hajj cost roughly':
          'hajj-cost-how-much',
      'is it haram to show my arms at the gym':
          'gym-awrah-locker-room',
      'what happens in the grave':
          'prepare-for-death-grave',
      'is it ok to use buy now pay later':
          'bnpl-buy-now-pay-later',
      'what if i take it off sometimes':
          'hijab-struggle-stares-work',
      'how do i find halal food in a small town':
          'find-halal-food-small-town',
      'what if a restaurant only has fish and chips':
          'restaurant-fish-and-chips-cross-contact',
      'can i fast while training for a marathon':
          'swim-train-fast-ramadan',
      'i wash my hands ten times is that waswas':
          'waswas-handwashing-repeating',
      'how do i explain the prophet marriage to aisha':
          'explain-aisha-marriage-age',
      'how do i find a spouse halal way':
          'online-matchmaking-marriage-apps',
      'will allah accept my prayers':
          'will-allah-accept-my-prayers',
      'what is ghunnah':
          'tajweed-ghunnah-qaf-idgham',
      'what does islam say about the environment':
          'environment-water-trees',
      'can a muslim work as a lawyer defending criminals':
          'bribe-lawyer-work-ethics',
      'what is sufism':
          'sufism-tawassul-basic',
      'is it ok to give eidi to kids':
          'give-eidi-kids-gifts',
      'can i borrow from my brother without writing it down':
          'borrow-without-writing-delay-repay',
      'what dua for a new home':
          'new-home-dua-blessing',
      'can i wear scrubs with short sleeves as a muslim woman':
          'scrubs-uniform-modesty',
      'what do i say when i pray':
          'what-to-say-in-prayer-basic',
    };
    ids.forEach((String q, String id) {
      test('"$q" routes to $id', () {
        expect(HadiCore.match(q)?.id, id);
      });
    });
  });
}

  group('round 7 live-test gaps route to their entries', () {
    final Map<String, String> ids = <String, String>{
      'what does islam say about adoption':
          'adoption-and-kafala',
      'can i adopt a child':
          'adoption-and-kafala',
      'how do i break a habit of watching haram videos':
          'stop-watching-haram',
      'can i pray in my car on a road trip':
          'pray-in-vehicle',
      'how do i pray on a plane':
          'pray-in-vehicle',
      'tell me about khadijah the wife of the prophet':
          'khadijah-story',
      'how do i find laylat al qadr':
          'laylat-al-qadr-explained',
      'what is the night of power':
          'laylat-al-qadr-explained',
      'how do i make up missed fasts after pregnancy':
          'make-up-missed-fasts',
      'can i use hand sanitizer with alcohol':
          'hand-sanitizer-alcohol',
      'is it ok to say merry christmas':
          'greet-non-muslim-festival',
      'how many times tasbih after prayer':
          'dhikr-after-prayer',
      'how do i perform tahajjud if i never wake up':
          'tahajjud-cant-wake',
      'can i pray for a non muslim friend':
          'dua-for-non-muslim',
      'when should my daughter start wearing hijab':
          'hijab-age-daughter',
      'is it halal to eat at tim hortons':
          'halal-at-chain-restaurants',
      'i got a tattoo before i converted what do i do':
          'tattoo-before-islam',
    };
    ids.forEach((String q, String id) {
      test('"$q" routes to $id', () {
        expect(HadiCore.match(q)?.id, id);
      });
    });
  });
}
