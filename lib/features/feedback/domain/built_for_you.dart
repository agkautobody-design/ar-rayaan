/// Which ideas the person backed that the founders have since finished and
/// that they have not yet been told about. Pure, so it can be tested.
List<String> builtForYou({
  required Map<String, String> ideaStatusById,
  required Set<String> myVotes,
  required Set<String> alreadySeen,
}) {
  return <String>[
    for (final MapEntry<String, String> e in ideaStatusById.entries)
      if (e.value == 'done' &&
          myVotes.contains(e.key) &&
          !alreadySeen.contains(e.key))
        e.key,
  ];
}
