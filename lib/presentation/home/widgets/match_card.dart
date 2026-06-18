import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../core/theme/app_theme.dart';
import '../../../domain/models/match_summary.dart';
import '../../widgets/glass_container.dart';
import '../../widgets/status_chip.dart';

class MatchCard extends StatelessWidget {
  const MatchCard({
    super.key,
    required this.match,
    required this.onTap,
  });

  final MatchSummary match;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final teams = _teamLine();
    final subtitle = [
      if (match.series != null && match.series!.isNotEmpty) match.series,
      if (match.venue != null && match.venue!.isNotEmpty) match.venue,
      if (match.dateTimeGmt != null)
        DateFormat('EEE, d MMM · HH:mm').format(match.dateTimeGmt!.toLocal()),
    ].whereType<String>().join(' · ');

    return GlassContainer(
      onTap: onTap,
      padding: const EdgeInsets.all(AppSpacing.md + 2),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              StatusChip(group: match.group),
              const Spacer(),
              if (match.matchType != null)
                Text(
                  match.matchType!,
                  style: theme.textTheme.labelMedium?.copyWith(
                    color: AppColors.onGlassMuted,
                    fontWeight: FontWeight.w500,
                  ),
                ),
            ],
          ),
          const SizedBox(height: AppSpacing.sm + 2),
          Text(
            teams,
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w700,
              color: AppColors.onGlass,
            ),
          ),
          const SizedBox(height: AppSpacing.xs),
          Text(
            match.scoreLine,
            style: theme.textTheme.bodyLarge?.copyWith(
              color: AppColors.accent,
              fontWeight: FontWeight.w600,
            ),
          ),
          if (subtitle.isNotEmpty) ...[
            const SizedBox(height: AppSpacing.sm),
            Text(
              subtitle,
              style: theme.textTheme.bodySmall?.copyWith(
                color: AppColors.onGlassMuted,
                height: 1.4,
              ),
            ),
          ],
        ],
      ),
    );
  }

  String _teamLine() {
    if (match.team1Name != null && match.team2Name != null) {
      return '${match.team1Name} vs ${match.team2Name}';
    }
    return match.name;
  }
}