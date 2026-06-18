import 'dart:async';

import 'package:flutter/foundation.dart';

import '../core/errors/app_exception.dart';
import '../data/repositories/match_repository.dart';
import '../domain/models/match_summary.dart';
import 'matches_notifier.dart';

class MatchDetailNotifier extends ChangeNotifier {
  MatchDetailNotifier(this._repository, this.matchId);

  final MatchRepository _repository;
  final String matchId;

  LoadState state = LoadState.idle;
  MatchDetail? detail;
  String? errorMessage;
  DateTime? lastUpdated;
  Timer? _refreshTimer;

  Future<void> load({bool forceRefresh = false}) async {
    state = LoadState.loading;
    errorMessage = null;
    notifyListeners();

    try {
      detail = await _repository.fetchMatchDetail(matchId);
      lastUpdated = DateTime.now();
      state = LoadState.success;
      _scheduleAutoRefresh();
    } on AppException catch (error) {
      errorMessage = error.message;
      state = LoadState.error;
    } catch (_) {
      errorMessage = 'Something went wrong. Please try again.';
      state = LoadState.error;
    }

    notifyListeners();
  }

  void _scheduleAutoRefresh() {
    _refreshTimer?.cancel();
    if (detail?.summary.isLive != true) return;

    _refreshTimer = Timer.periodic(const Duration(minutes: 3), (_) {
      load(forceRefresh: true);
    });
  }

  @override
  void dispose() {
    _refreshTimer?.cancel();
    super.dispose();
  }
}