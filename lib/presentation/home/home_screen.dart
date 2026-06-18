import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../application/matches_notifier.dart';
import '../../core/theme/app_theme.dart';
import '../../domain/models/match_status.dart';
import '../../domain/models/match_summary.dart';
import '../match_detail/match_detail_screen.dart';
import '../widgets/async_state_view.dart';
import 'widgets/match_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<MatchesNotifier>().load();
    });
  }

  @override
  Widget build(BuildContext context) {
    final notifier = context.watch<MatchesNotifier>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Cricket Score'),
        actions: [
          if (formatLastUpdated(notifier.lastUpdated) != null)
            Center(
              child: Padding(
                padding: const EdgeInsets.only(right: AppSpacing.md),
                child: Text(
                  formatLastUpdated(notifier.lastUpdated)!,
                  style: Theme.of(context).textTheme.labelSmall,
                ),
              ),
            ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () => notifier.load(forceRefresh: true),
        child: _buildBody(notifier),
      ),
    );
  }

  Widget _buildBody(MatchesNotifier notifier) {
    if (notifier.state == LoadState.loading && notifier.matches.isEmpty) {
      return ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        children: const [LoadingView()],
      );
    }

    if (notifier.state == LoadState.error && notifier.matches.isEmpty) {
      return ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        children: [
          ErrorView(
            message: notifier.errorMessage ?? 'Unable to load matches.',
            onRetry: () => notifier.load(forceRefresh: true),
          ),
        ],
      );
    }

    if (notifier.matches.isEmpty) {
      return ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        children: const [EmptyView(message: 'No matches today.')],
      );
    }

    final grouped = notifier.grouped;
    final sections = [
      MatchStatusGroup.live,
      MatchStatusGroup.upcoming,
      MatchStatusGroup.result,
    ];

    return ListView(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.md,
        AppSpacing.md,
        AppSpacing.md,
        AppSpacing.xl,
      ),
      children: [
        for (final section in sections)
          if (grouped[section]!.isNotEmpty) ...[
            _SectionHeader(title: matchStatusGroupLabel(section)),
            const SizedBox(height: AppSpacing.sm),
            for (final match in grouped[section]!)
              Padding(
                padding: const EdgeInsets.only(bottom: AppSpacing.md),
                child: MatchCard(
                  match: match,
                  onTap: () => _openMatch(context, match),
                ),
              ),
            const SizedBox(height: AppSpacing.sm),
          ],
      ],
    );
  }

  void _openMatch(BuildContext context, MatchSummary match) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => MatchDetailScreen(matchId: match.id),
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader({required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: Theme.of(context).textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.w800,
          ),
    );
  }
}