import 'package:flutter/material.dart';

import '../../core/theme/app_theme.dart';
import '../../domain/models/match_status.dart';

class StatusChip extends StatelessWidget {
  const StatusChip({super.key, required this.group});

  final MatchStatusGroup group;

  @override
  Widget build(BuildContext context) {
    final (label, color) = switch (group) {
      MatchStatusGroup.live => ('Live', AppColors.live),
      MatchStatusGroup.upcoming => ('Upcoming', AppColors.upcoming),
      MatchStatusGroup.result => ('Result', AppColors.result),
    };

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: color.withOpacity(0.12),
        borderRadius: BorderRadius.circular(AppRadius.chip),
      ),
      child: Text(
        label,
        style: Theme.of(context).textTheme.labelMedium?.copyWith(
              color: color,
              fontWeight: FontWeight.w600,
            ),
      ),
    );
  }
}