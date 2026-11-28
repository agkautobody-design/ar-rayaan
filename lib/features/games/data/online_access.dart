/// What the check says about opening an online table.
class OnlineVerdict {
  const OnlineVerdict._(this.blocked, this.needsParent, this.message);

  /// Nothing is in the way. Online tables are open to everyone.
  static const OnlineVerdict allowed = OnlineVerdict._(false, false, '');

  final bool blocked;
  final bool needsParent;
  final String message;
}

/// The rule in front of every online table (Ludo and Shatranj): there is
/// none. Adults and children alike can create a table, join one by its code
/// or invite a friend or family member by a link. What stays is that there is
/// no chat in any table and no public matchmaking: a table is joined only by
/// the code its host shares.
class OnlineAccess {
  Future<OnlineVerdict> check() async => OnlineVerdict.allowed;
}
