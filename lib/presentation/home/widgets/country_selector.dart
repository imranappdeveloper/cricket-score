import 'dart:ui';

import 'package:flutter/material.dart';

import '../../../core/theme/app_theme.dart';
import '../../../domain/models/country.dart';
import '../../widgets/glass_container.dart';

class CountrySelector extends StatelessWidget {
  const CountrySelector({
    super.key,
    required this.countries,
    required this.selected,
    required this.onSelected,
  });

  final List<Country> countries;
  final Country selected;
  final ValueChanged<Country> onSelected;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return GlassContainer(
      borderRadius: 0,
      blur: 20,
      opacity: 0.08,
      padding: const EdgeInsets.only(bottom: AppSpacing.sm),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.md,
              AppSpacing.md,
              AppSpacing.md,
              AppSpacing.xs,
            ),
            child: Text(
              'Country',
              style: theme.textTheme.labelLarge?.copyWith(
                color: AppColors.onGlassMuted,
                fontWeight: FontWeight.w600,
                letterSpacing: 0.6,
              ),
            ),
          ),
          SizedBox(
            height: 48,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.md,
                0,
                AppSpacing.md,
                AppSpacing.sm,
              ),
              itemCount: countries.length,
              separatorBuilder: (_, __) => const SizedBox(width: AppSpacing.sm),
              itemBuilder: (context, index) {
                final country = countries[index];
                final isSelected = country.id == selected.id;

                return Semantics(
                  label: country.isAll
                      ? 'Show all countries'
                      : 'Filter by ${country.name}',
                  selected: isSelected,
                  button: true,
                  child: _GlassChip(
                    country: country,
                    isSelected: isSelected,
                    onTap: () => onSelected(country),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _GlassChip extends StatelessWidget {
  const _GlassChip({
    required this.country,
    required this.isSelected,
    required this.onTap,
  });

  final Country country;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppRadius.chip),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(AppRadius.chip),
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              curve: Curves.easeOutCubic,
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.sm + 4,
                vertical: AppSpacing.sm,
              ),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(AppRadius.chip),
                color: isSelected
                    ? AppColors.accent.withValues(alpha: 0.22)
                    : Colors.white.withValues(alpha: 0.06),
                border: Border.all(
                  color: isSelected
                      ? AppColors.accent.withValues(alpha: 0.5)
                      : Colors.white.withValues(alpha: 0.14),
                ),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  _CountryAvatar(country: country, isSelected: isSelected),
                  const SizedBox(width: AppSpacing.sm),
                  Text(
                    country.name,
                    style: theme.textTheme.labelLarge?.copyWith(
                      fontWeight:
                          isSelected ? FontWeight.w700 : FontWeight.w500,
                      color: isSelected
                          ? AppColors.onGlass
                          : AppColors.onGlassMuted,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _CountryAvatar extends StatelessWidget {
  const _CountryAvatar({
    required this.country,
    required this.isSelected,
  });

  final Country country;
  final bool isSelected;

  @override
  Widget build(BuildContext context) {
    if (country.isAll) {
      return Icon(
        Icons.public_rounded,
        size: 18,
        color: isSelected ? AppColors.accent : AppColors.onGlassMuted,
      );
    }

    final flagUrl = country.flagUrl;
    if (flagUrl == null) {
      return CircleAvatar(
        radius: 10,
        backgroundColor: Colors.white.withValues(alpha: 0.1),
        child: Text(
          country.name[0],
          style: Theme.of(context).textTheme.labelSmall?.copyWith(
                color: AppColors.onGlass,
              ),
        ),
      );
    }

    return ClipOval(
      child: Image.network(
        flagUrl,
        width: 20,
        height: 20,
        fit: BoxFit.cover,
        errorBuilder: (_, __, ___) => const Icon(
          Icons.flag_outlined,
          size: 18,
          color: AppColors.onGlassMuted,
        ),
      ),
    );
  }
}