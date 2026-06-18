import '../../domain/models/match_status.dart';
import '../../domain/models/match_summary.dart';

DateTime? parseGmtDate(String? raw) {
  if (raw == null || raw.isEmpty) return null;
  return DateTime.tryParse(raw);
}

MatchSummary matchFromListJson(Map<String, dynamic> json) {
  final id = (json['id'] ?? json['unique_id'] ?? json['name'] ?? '').toString();
  final status = (json['status'] ?? '').toString();

  final teamsRaw = json['teams'];
  final teams = teamsRaw is List
      ? teamsRaw.map((team) => team.toString()).toList()
      : const <String>[];

  return MatchSummary(
    id: id,
    name: (json['name'] ?? 'Match').toString(),
    status: status,
    group: matchStatusGroupFromRaw(status),
    venue: json['venue']?.toString(),
    dateTimeGmt: parseGmtDate(json['dateTimeGMT']?.toString()),
    matchType: json['matchType']?.toString(),
    series: json['series']?.toString(),
    teams: teams,
  );
}

MatchSummary matchFromScoreJson(Map<String, dynamic> json) {
  final id = (json['id'] ?? json['unique_id'] ?? json['name'] ?? '').toString();
  final status = (json['status'] ?? json['ms'] ?? '').toString();

  final team1 = json['t1']?.toString();
  final team2 = json['t2']?.toString();
  final teams = [
    if (team1 != null && team1.isNotEmpty) team1,
    if (team2 != null && team2.isNotEmpty) team2,
  ];

  return MatchSummary(
    id: id,
    name: (json['name'] ?? '${team1 ?? ''} vs ${team2 ?? ''}').toString(),
    status: status,
    group: matchStatusGroupFromRaw(status),
    dateTimeGmt: parseGmtDate(json['dateTimeGMT']?.toString()),
    matchType: json['matchType']?.toString(),
    team1Name: team1,
    team2Name: team2,
    team1Score: json['t1s']?.toString(),
    team2Score: json['t2s']?.toString(),
    teams: teams,
  );
}

MatchDetail matchDetailFromJson(Map<String, dynamic> json) {
  final summary = MatchSummary(
    id: (json['id'] ?? '').toString(),
    name: (json['name'] ?? 'Match').toString(),
    status: (json['status'] ?? '').toString(),
    group: matchStatusGroupFromRaw(json['status']?.toString()),
    venue: json['venue']?.toString(),
    dateTimeGmt: parseGmtDate(json['date']?.toString() ?? json['dateTimeGMT']?.toString()),
    matchType: json['matchType']?.toString(),
    series: json['series']?.toString(),
  );

  final teamsRaw = json['teams'];
  final teams = teamsRaw is List
      ? teamsRaw.map((e) => e.toString()).toList()
      : <String>[];

  return MatchDetail(
    summary: summary,
    teams: teams,
    tossWinner: json['tossWinner']?.toString(),
    tossChoice: json['tossChoice']?.toString(),
    matchWinner: json['matchWinner']?.toString(),
  );
}

List<MatchSummary> mergeMatchesWithLiveScores(
  List<MatchSummary> matches,
  List<MatchSummary> liveScores,
) {
  if (liveScores.isEmpty) return matches;

  final scoresById = {
    for (final score in liveScores) score.id: score,
  };

  return matches.map((match) {
    final live = scoresById[match.id];
    if (live == null) return match;

    return MatchSummary(
      id: match.id,
      name: match.name.isNotEmpty ? match.name : live.name,
      status: live.status.isNotEmpty ? live.status : match.status,
      group: live.group == MatchStatusGroup.live ? live.group : match.group,
      venue: match.venue ?? live.venue,
      dateTimeGmt: match.dateTimeGmt ?? live.dateTimeGmt,
      matchType: match.matchType ?? live.matchType,
      team1Name: live.team1Name,
      team2Name: live.team2Name,
      team1Score: live.team1Score,
      team2Score: live.team2Score,
      series: match.series ?? live.series,
      teams: match.teams.isNotEmpty ? match.teams : live.teams,
    );
  }).toList();
}