import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../domain/academy_models.dart';
import 'academy_providers.dart';
import 'family_service.dart';

/// Lesson progress as the CHOSEN child sees it: with a child chosen
/// ("Saving to ..."), only THAT child's finished lessons count as completed,
/// so a sibling's (or the parent's) finished lessons never show as theirs.
/// With nobody chosen it is the device-wide record, as before.
final activeLessonProgressProvider =
    Provider<Map<String, LessonProgress>>((Ref ref) {
  final Map<String, LessonProgress> device = ref.watch(academyProgressProvider);
  final Map<String, dynamic>? child =
      ref.watch(activeChildProvider).valueOrNull;
  if (child == null) return device;
  final Map<String, dynamic>? p =
      ref.watch(progressProvider('${child['id']}')).valueOrNull;
  return childLessonProgress(p);
});

/// The child's finished lessons, from a stored progress record
/// (`{lessons: {id: {...}}, ...}`).
Map<String, LessonProgress> childLessonProgress(Map<String, dynamic>? p) {
  return <String, LessonProgress>{
    for (final Object? k in ((p?['lessons'] as Map?) ?? const <String, dynamic>{})
        .keys)
      '$k': const LessonProgress(completed: true),
  };
}
