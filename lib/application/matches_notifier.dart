import 'package:flutter/foundation.dart';

import '../core/errors/app_exception.dart';
import '../data/repositories/match_repository.dart';
import '../domain/cricket_country_catalog.dart';
import '../domain/models/country.dart';
import '../domain/models/match_status.dart';
import '../domain/models/match_summary.dart';

enum LoadState { idle, loading, success, error }

class MatchesNotifier extends ChangeNotifier {
  MatchesNotifier(this._repository);

  final MatchRepository _repository;

  LoadState state = LoadState.idle;
  List<MatchSummary> matches = [];
  String? errorMessage;
  DateTime? lastUpdated;
  Country selectedCountry = CricketCountryCatalog.all;

  List<Country> get countries => _repository.countryOptions();

  List<MatchSummary> get visibleMatches =>
      _repository.matchesForCountry(matches, selectedCountry);

  Map<MatchStatusGroup, List<MatchSummary>> get grouped {
    final map = {
      MatchStatusGroup.live: <MatchSummary>[],
      MatchStatusGroup.upcoming: <MatchSummary>[],
      MatchStatusGroup.result: <MatchSummary>[],
    };
    for (final match in visibleMatches) {
      map[match.group]!.add(match);
    }
    return map;
  }

  void selectCountry(Country country) {
    if (selectedCountry.id == country.id) return;
    selectedCountry = country;
    notifyListeners();
  }

  Future<void> load({bool forceRefresh = false}) async {
    state = LoadState.loading;
    errorMessage = null;
    notifyListeners();

    try {
      matches = await _repository.fetchMatches(forceRefresh: forceRefresh);
      lastUpdated = DateTime.now();
      state = LoadState.success;
    } on AppException catch (error) {
      errorMessage = error.message;
      state = LoadState.error;
    } catch (_) {
      errorMessage = 'Something went wrong. Please try again.';
      state = LoadState.error;
    }

    notifyListeners();
  }
}