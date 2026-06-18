enum MatchStatusGroup {
  live,
  upcoming,
  result,
}

MatchStatusGroup matchStatusGroupFromRaw(String? status) {
  final value = (status ?? '').toLowerCase();
  if (value.isEmpty) return MatchStatusGroup.upcoming;

  if (value.contains('not started') ||
      value.contains('upcoming') ||
      value.contains('scheduled')) {
    return MatchStatusGroup.upcoming;
  }

  if (value.contains('finished') ||
      value.contains('completed') ||
      value.contains('won') ||
      value.contains('draw') ||
      value.contains('tied') ||
      value.contains('abandon') ||
      value.contains('no result')) {
    return MatchStatusGroup.result;
  }

  return MatchStatusGroup.live;
}

String matchStatusGroupLabel(MatchStatusGroup group) => switch (group) {
      MatchStatusGroup.live => 'Live',
      MatchStatusGroup.upcoming => 'Upcoming',
      MatchStatusGroup.result => 'Results',
    };