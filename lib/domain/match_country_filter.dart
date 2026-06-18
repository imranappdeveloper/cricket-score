import 'models/country.dart';
import 'models/match_summary.dart';

bool matchInvolvesCountry(MatchSummary match, Country country) {
  if (country.isAll) return true;

  final haystack = [
    match.name,
    match.series,
    match.team1Name,
    match.team2Name,
    ...match.teams,
  ].whereType<String>().join(' ').toLowerCase();

  return country.effectiveMatchTerms.any(
    (term) => haystack.contains(term.toLowerCase()),
  );
}

List<MatchSummary> filterMatchesByCountry(
  List<MatchSummary> matches,
  Country country,
) {
  if (country.isAll) return matches;
  return matches
      .where((match) => matchInvolvesCountry(match, country))
      .toList();
}