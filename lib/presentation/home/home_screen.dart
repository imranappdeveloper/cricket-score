import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../application/matches_notifier.dart';
import '../../core/theme/app_theme.dart';
import '../../domain/models/match_status.dart';
import '../../domain/models/match_summary.dart';
import '../match_detail/match_detail_screen.dart';
import '../widgets/app_background.dart';
import '../widgets/async_state_view.dart';
import 'widgets/country_selector.dart';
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
      extendBodyBehindAppBar: true,
      appBar: _GlassAppBar(
        title: 'Cricket Score',
        trailing: formatLastUpdated(notifier.lastUpdated),
      ),
      body: AppBackground(
        child: SafeArea(
          top: false,
          child: Column(
            children: [
              SizedBox(height: MediaQuery.paddingOf(context).top + kToolbarHeight),
              CountrySelector(
                countries: notifier.countries,
                selected: notifier.selectedCountry,
                onSelected: notifier.selectCountry,
              ),
              Expanded(
                child: RefreshIndicator(
                  color: AppColors.accent,
                  backgroundColor: const Color(0xFF1E293B),
                  onRefresh: () => notifier.load(forceRefresh: true),
                  child: _buildBody(notifier),
                ),
              ),
            ],
          ),
        ),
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

    if (notifier.visibleMatches.isEmpty) {
      final message = notifier.matches.isEmpty
          ? 'No matches today.'
          : 'No matches for ${notifier.selectedCountry.name} today.';
      return ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        children: [EmptyView(message: message)],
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

class _GlassAppBar extends StatelessWidget implements PreferredSizeWidget {
  const _GlassAppBar({
    required this.title,
    this.trailing,
  });

  final String title;
  final String? trailing;

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    final topPadding = MediaQuery.paddingOf(context).top;

    return ClipRect(
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
        child: Container(
          height: topPadding + kToolbarHeight,
          padding: EdgeInsets.only(
            top: topPadding,
            left: AppSpacing.md,
            right: AppSpacing.md,
          ),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.06),
            border: Border(
              bottom: BorderSide(
                color: Colors.white.withValues(alpha: 0.1),
              ),
            ),
          ),
          child: Row(
            children: [
              const Icon(
                Icons.sports_cricket_rounded,
                color: AppColors.accent,
                size: 26,
              ),
              const SizedBox(width: AppSpacing.sm),
              Text(
                title,
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.w800,
                      color: AppColors.onGlass,
                    ),
              ),
              const Spacer(),
              if (trailing != null)
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.sm + 2,
                    vertical: AppSpacing.xs,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.06),
                    borderRadius: BorderRadius.circular(AppRadius.chip),
                    border: Border.all(
                      color: Colors.white.withValues(alpha: 0.1),
                    ),
                  ),
                  child: Text(
                    trailing!,
                    style: Theme.of(context).textTheme.labelSmall?.copyWith(
                          color: AppColors.onGlassMuted,
                        ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader({required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: AppSpacing.xs),
      child: Row(
        children: [
          Container(
            width: 3,
            height: 18,
            decoration: BoxDecoration(
              color: AppColors.accent,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(width: AppSpacing.sm),
          Text(
            title,
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w800,
                  color: AppColors.onGlass,
                ),
          ),
        ],
      ),
    );
  }
}