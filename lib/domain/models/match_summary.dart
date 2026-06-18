import 'match_status.dart';

class MatchSummary {
  const MatchSummary({
    required this.id,
    required this.name,
    required this.status,
    required this.group,
    this.venue,
    this.dateTimeGmt,
    this.matchType,
    this.team1Name,
    this.team2Name,
    this.team1Score,
    this.team2Score,
    this.series,
    this.teams = const [],
  });

  final String id;
  final String name;
  final String status;
  final MatchStatusGroup group;
  final String? venue;
  final DateTime? dateTimeGmt;
  final String? matchType;
  final String? team1Name;
  final String? team2Name;
  final String? team1Score;
  final String? team2Score;
  final String? series;
  final List<String> teams;

  String get scoreLine {
    if (team1Score != null && team2Score != null) {
      return '$team1Score  ·  $team2Score';
    }
    if (team1Score != null) return team1Score!;
    if (team2Score != null) return team2Score!;
    return status;
  }

  bool get isLive => group == MatchStatusGroup.live;
}

class MatchDetail {
  const MatchDetail({
    required this.summary,
    this.teams = const [],
    this.tossWinner,
    this.tossChoice,
    this.matchWinner,
  });

  final MatchSummary summary;
  final List<String> teams;
  final String? tossWinner;
  final String? tossChoice;
  final String? matchWinner;
}