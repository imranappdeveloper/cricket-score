import 'package:cricket_score/data/dto/match_dto.dart';
import 'package:cricket_score/domain/models/match_status.dart';
import 'package:cricket_score/domain/models/match_summary.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('mergeMatchesWithLiveScores overlays live scores onto fixtures', () {
    const fixtures = [
      MatchSummary(
        id: 'm1',
        name: 'India vs Australia',
        status: 'Match started',
        group: MatchStatusGroup.live,
      ),
    ];

    const liveScores = [
      MatchSummary(
        id: 'm1',
        name: 'India vs Australia',
        status: 'India need 42 runs',
        group: MatchStatusGroup.live,
        team1Name: 'India',
        team2Name: 'Australia',
        team1Score: '180/4',
        team2Score: '220/8',
      ),
    ];

    final merged = mergeMatchesWithLiveScores(fixtures, liveScores);

    expect(merged, hasLength(1));
    expect(merged.first.team1Score, '180/4');
    expect(merged.first.team2Score, '220/8');
    expect(merged.first.status, 'India need 42 runs');
  });

  test('matchStatusGroupFromRaw classifies common statuses', () {
    expect(
      matchStatusGroupFromRaw('Match not started'),
      MatchStatusGroup.upcoming,
    );
    expect(
      matchStatusGroupFromRaw('Match Finished'),
      MatchStatusGroup.result,
    );
    expect(
      matchStatusGroupFromRaw('India need 12 runs'),
      MatchStatusGroup.live,
    );
  });
}