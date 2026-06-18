import '../../domain/cricket_country_catalog.dart';
import '../../domain/match_country_filter.dart';
import '../../domain/models/country.dart';
import '../../domain/models/match_summary.dart';
import '../api/cricket_api_client.dart';
import '../dto/match_dto.dart';

class MatchRepository {
  MatchRepository({CricketApiClient? apiClient})
      : _apiClient = apiClient ?? CricketApiClient();

  final CricketApiClient _apiClient;

  List<MatchSummary>? _cachedMatches;
  DateTime? _cachedAt;

  Future<List<MatchSummary>> fetchMatches({bool forceRefresh = false}) async {
    if (!forceRefresh &&
        _cachedMatches != null &&
        _cachedAt != null &&
        DateTime.now().difference(_cachedAt!) < const Duration(minutes: 2)) {
      return _cachedMatches!;
    }

    final results = await Future.wait([
      _apiClient.fetchMatches(),
      _apiClient.fetchLiveScores(),
    ]);

    final matches = results[0].map(matchFromListJson).toList();
    final liveScores = results[1].map(matchFromScoreJson).toList();
    final merged = mergeMatchesWithLiveScores(matches, liveScores);

    merged.sort((a, b) {
      final aDate = a.dateTimeGmt ?? DateTime.fromMillisecondsSinceEpoch(0);
      final bDate = b.dateTimeGmt ?? DateTime.fromMillisecondsSinceEpoch(0);
      return bDate.compareTo(aDate);
    });

    _cachedMatches = merged;
    _cachedAt = DateTime.now();
    return merged;
  }

  Future<MatchDetail> fetchMatchDetail(String id) async {
    final json = await _apiClient.fetchMatchInfo(id);
    return matchDetailFromJson(json);
  }

  List<Country> countryOptions() => CricketCountryCatalog.options;

  List<MatchSummary> matchesForCountry(
    List<MatchSummary> matches,
    Country country,
  ) =>
      filterMatchesByCountry(matches, country);
}