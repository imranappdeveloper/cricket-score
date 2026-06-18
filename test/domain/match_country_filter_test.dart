import 'package:cricket_score/domain/cricket_country_catalog.dart';
import 'package:cricket_score/domain/match_country_filter.dart';
import 'package:cricket_score/domain/models/match_status.dart';
import 'package:cricket_score/domain/models/match_summary.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  const matches = [
    MatchSummary(
      id: '1',
      name: 'India vs Australia, 1st ODI',
      status: 'Match not started',
      group: MatchStatusGroup.upcoming,
      teams: ['India', 'Australia'],
    ),
    MatchSummary(
      id: '2',
      name: 'England vs Pakistan, 2nd T20',
      status: 'England need 18 runs',
      group: MatchStatusGroup.live,
      teams: ['England', 'Pakistan'],
    ),
    MatchSummary(
      id: '3',
      name: 'West Indies vs Sri Lanka, 3rd Test',
      status: 'Match Finished',
      group: MatchStatusGroup.result,
      teams: ['West Indies', 'Sri Lanka'],
    ),
  ];

  test('filterMatchesByCountry returns all matches for All', () {
    final filtered = filterMatchesByCountry(matches, CricketCountryCatalog.all);
    expect(filtered, matches);
  });

  test('filterMatchesByCountry matches team and series names', () {
    final india = CricketCountryCatalog.options.firstWhere((c) => c.id == 'in');
    final england =
        CricketCountryCatalog.options.firstWhere((c) => c.id == 'gb');
    final westIndies =
        CricketCountryCatalog.options.firstWhere((c) => c.id == 'wi');

    expect(
      filterMatchesByCountry(matches, india).map((m) => m.id),
      ['1'],
    );
    expect(
      filterMatchesByCountry(matches, england).map((m) => m.id),
      ['2'],
    );
    expect(
      filterMatchesByCountry(matches, westIndies).map((m) => m.id),
      ['3'],
    );
  });
}