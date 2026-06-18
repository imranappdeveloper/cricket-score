import 'package:cricket_score/data/repositories/match_repository.dart';
import 'package:cricket_score/domain/cricket_country_catalog.dart';
import 'package:cricket_score/domain/models/match_status.dart';
import 'package:cricket_score/domain/models/match_summary.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('countryOptions returns curated catalog via repository', () {
    final repository = MatchRepository();

    expect(
      repository.countryOptions(),
      CricketCountryCatalog.options,
    );
  });

  test('matchesForCountry delegates to domain filter', () {
    final repository = MatchRepository();
    const matches = [
      MatchSummary(
        id: '1',
        name: 'India vs Australia',
        status: 'upcoming',
        group: MatchStatusGroup.upcoming,
        teams: ['India', 'Australia'],
      ),
    ];
    final india = CricketCountryCatalog.options.firstWhere((c) => c.id == 'in');

    final filtered = repository.matchesForCountry(matches, india);

    expect(filtered, hasLength(1));
    expect(
      repository.matchesForCountry(matches, CricketCountryCatalog.all),
      matches,
    );
  });
}