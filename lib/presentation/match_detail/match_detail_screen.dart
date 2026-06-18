import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../../application/match_detail_notifier.dart';
import '../../application/matches_notifier.dart';
import '../../core/theme/app_theme.dart';
import '../../data/repositories/match_repository.dart';
import '../widgets/app_background.dart';
import '../widgets/async_state_view.dart';
import '../widgets/glass_container.dart';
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
          extendBodyBehindAppBar: true,
          appBar: _DetailAppBar(title: summary?.name ?? 'Match'),
          body: AppBackground(
            child: SafeArea(
              top: false,
              child: Padding(
                padding: EdgeInsets.only(
                  top: MediaQuery.paddingOf(context).top + kToolbarHeight,
                ),
                child: RefreshIndicator(
                  color: AppColors.accent,
                  backgroundColor: const Color(0xFF1E293B),
                  onRefresh: () => _notifier.load(forceRefresh: true),
                  child: _buildBody(),
                ),
              ),
            ),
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
        GlassContainer(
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
                      style: Theme.of(context).textTheme.labelLarge?.copyWith(
                            color: AppColors.onGlassMuted,
                          ),
                    ),
                ],
              ),
              const SizedBox(height: AppSpacing.md),
              Text(
                summary.status,
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.w800,
                      color: AppColors.onGlass,
                    ),
              ),
              if (summary.venue != null) ...[
                const SizedBox(height: AppSpacing.sm),
                Row(
                  children: [
                    const Icon(
                      Icons.location_on_outlined,
                      size: 16,
                      color: AppColors.onGlassMuted,
                    ),
                    const SizedBox(width: AppSpacing.xs),
                    Expanded(
                      child: Text(
                        summary.venue!,
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              color: AppColors.onGlassMuted,
                            ),
                      ),
                    ),
                  ],
                ),
              ],
              if (summary.dateTimeGmt != null) ...[
                const SizedBox(height: AppSpacing.xs),
                Row(
                  children: [
                    const Icon(
                      Icons.schedule_rounded,
                      size: 16,
                      color: AppColors.onGlassMuted,
                    ),
                    const SizedBox(width: AppSpacing.xs),
                    Text(
                      DateFormat('EEEE, d MMMM yyyy · HH:mm')
                          .format(summary.dateTimeGmt!.toLocal()),
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: AppColors.onGlassMuted,
                          ),
                    ),
                  ],
                ),
              ],
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.md),
        if (detail.teams.isNotEmpty)
          GlassContainer(
            padding: const EdgeInsets.all(AppSpacing.lg),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Teams',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                        color: AppColors.onGlass,
                      ),
                ),
                const SizedBox(height: AppSpacing.sm),
                for (final team in detail.teams)
                  Padding(
                    padding: const EdgeInsets.only(bottom: AppSpacing.xs),
                    child: Row(
                      children: [
                        Container(
                          width: 6,
                          height: 6,
                          decoration: const BoxDecoration(
                            color: AppColors.accent,
                            shape: BoxShape.circle,
                          ),
                        ),
                        const SizedBox(width: AppSpacing.sm),
                        Text(
                          team,
                          style:
                              Theme.of(context).textTheme.bodyLarge?.copyWith(
                                    color: AppColors.onGlass,
                                  ),
                        ),
                      ],
                    ),
                  ),
              ],
            ),
          ),
        if (detail.tossWinner != null) ...[
          const SizedBox(height: AppSpacing.md),
          _InfoTile(
            title: 'Toss',
            value:
                '${detail.tossWinner}${detail.tossChoice != null ? ' (${detail.tossChoice})' : ''}',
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
              style: Theme.of(context).textTheme.labelSmall?.copyWith(
                    color: AppColors.onGlassMuted,
                  ),
            ),
          ),
        ],
      ],
    );
  }
}

class _DetailAppBar extends StatelessWidget implements PreferredSizeWidget {
  const _DetailAppBar({required this.title});

  final String title;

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
            left: AppSpacing.xs,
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
              IconButton(
                onPressed: () => Navigator.of(context).pop(),
                icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 20),
                color: AppColors.onGlass,
              ),
              Expanded(
                child: Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                        color: AppColors.onGlass,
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

class _InfoTile extends StatelessWidget {
  const _InfoTile({required this.title, required this.value});

  final String title;
  final String value;

  @override
  Widget build(BuildContext context) {
    return GlassContainer(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.lg,
        vertical: AppSpacing.md,
      ),
      child: Row(
        children: [
          Expanded(
            flex: 2,
            child: Text(
              title,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: AppColors.onGlassMuted,
                  ),
            ),
          ),
          Expanded(
            flex: 3,
            child: Text(
              value,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                    color: AppColors.onGlass,
                  ),
            ),
          ),
        ],
      ),
    );
  }
}