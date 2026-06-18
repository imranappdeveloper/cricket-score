import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../../application/match_detail_notifier.dart';
import '../../application/matches_notifier.dart';
import '../../core/theme/app_theme.dart';
import '../../data/repositories/match_repository.dart';
import '../widgets/async_state_view.dart';
import '../widgets/status_chip.dart';

class MatchDetailScreen extends StatefulWidget {
  const MatchDetailScreen({super.key, required this.matchId});

  final String matchId;

  @override
  State<MatchDetailScreen> createState() => _MatchDetailScreenState();
}

class _MatchDetailScreenState extends State<MatchDetailScreen> {
  late final MatchDetailNotifier _notifier;

  @override
  void initState() {
    super.initState();
    _notifier = MatchDetailNotifier(
      context.read<MatchRepository>(),
      widget.matchId,
    );
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _notifier.load();
    });
  }

  @override
  void dispose() {
    _notifier.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: _notifier,
      builder: (context, _) {
        final detail = _notifier.detail;
        final summary = detail?.summary;

        return Scaffold(
          appBar: AppBar(
            title: Text(summary?.name ?? 'Match'),
          ),
          body: RefreshIndicator(
            onRefresh: () => _notifier.load(forceRefresh: true),
            child: _buildBody(),
          ),
        );
      },
    );
  }

  Widget _buildBody() {
    if (_notifier.state == LoadState.loading && _notifier.detail == null) {
      return ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        children: const [LoadingView()],
      );
    }

    if (_notifier.state == LoadState.error && _notifier.detail == null) {
      return ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        children: [
          ErrorView(
            message: _notifier.errorMessage ?? 'Unable to load match.',
            onRetry: () => _notifier.load(forceRefresh: true),
          ),
        ],
      );
    }

    final detail = _notifier.detail!;
    final summary = detail.summary;

    return ListView(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: const EdgeInsets.all(AppSpacing.md),
      children: [
        Card(
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.lg),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    StatusChip(group: summary.group),
                    const Spacer(),
                    if (summary.matchType != null)
                      Text(
                        summary.matchType!,
                        style: Theme.of(context).textTheme.labelLarge,
                      ),
                  ],
                ),
                const SizedBox(height: AppSpacing.md),
                Text(
                  summary.status,
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                ),
                if (summary.venue != null) ...[
                  const SizedBox(height: AppSpacing.sm),
                  Text(
                    summary.venue!,
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                ],
                if (summary.dateTimeGmt != null) ...[
                  const SizedBox(height: AppSpacing.xs),
                  Text(
                    DateFormat('EEEE, d MMMM yyyy · HH:mm')
                        .format(summary.dateTimeGmt!.toLocal()),
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: Theme.of(context).colorScheme.outline,
                        ),
                  ),
                ],
              ],
            ),
          ),
        ),
        const SizedBox(height: AppSpacing.md),
        if (detail.teams.isNotEmpty)
          Card(
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.lg),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Teams',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  for (final team in detail.teams)
                    Padding(
                      padding: const EdgeInsets.only(bottom: AppSpacing.xs),
                      child: Text(team, style: Theme.of(context).textTheme.bodyLarge),
                    ),
                ],
              ),
            ),
          ),
        if (detail.tossWinner != null) ...[
          const SizedBox(height: AppSpacing.md),
          _InfoTile(
            title: 'Toss',
            value: '${detail.tossWinner}${detail.tossChoice != null ? ' (${detail.tossChoice})' : ''}',
          ),
        ],
        if (detail.matchWinner != null) ...[
          const SizedBox(height: AppSpacing.md),
          _InfoTile(title: 'Winner', value: detail.matchWinner!),
        ],
        if (formatLastUpdated(_notifier.lastUpdated) != null) ...[
          const SizedBox(height: AppSpacing.lg),
          Center(
            child: Text(
              formatLastUpdated(_notifier.lastUpdated)!,
              style: Theme.of(context).textTheme.labelSmall,
            ),
          ),
        ],
      ],
    );
  }
}

class _InfoTile extends StatelessWidget {
  const _InfoTile({required this.title, required this.value});

  final String title;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        title: Text(title),
        subtitle: Text(
          value,
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w600,
              ),
        ),
      ),
    );
  }
}