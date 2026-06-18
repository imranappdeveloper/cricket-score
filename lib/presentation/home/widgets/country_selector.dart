import 'dart:ui';

import 'package:flutter/material.dart';

import '../../../core/theme/app_theme.dart';
import '../../../domain/country_search.dart';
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

  Future<void> _openSelectionDialog(BuildContext context) {
    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => _CountrySelectionSheet(
        countries: countries,
        selected: selected,
        onSelected: (country) {
          Navigator.of(context).pop();
          onSelected(country);
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return GlassContainer(
      borderRadius: 0,
      blur: 20,
      opacity: 0.08,
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.md,
        AppSpacing.md,
        AppSpacing.md,
        AppSpacing.sm,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Country',
            style: theme.textTheme.labelLarge?.copyWith(
              color: AppColors.onGlassMuted,
              fontWeight: FontWeight.w600,
              letterSpacing: 0.6,
            ),
          ),
          const SizedBox(height: AppSpacing.sm),
          Semantics(
            label: selected.isAll
                ? 'Show all countries. Currently All.'
                : 'Filter by ${selected.name}. Currently ${selected.name}.',
            button: true,
            child: Material(
              color: Colors.transparent,
              child: InkWell(
                onTap: () => _openSelectionDialog(context),
                borderRadius: BorderRadius.circular(AppRadius.chip),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(AppRadius.chip),
                  child: BackdropFilter(
                    filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                    child: Container(
                      width: double.infinity,
                      constraints: const BoxConstraints(minHeight: 48),
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppSpacing.md,
                        vertical: AppSpacing.sm,
                      ),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(AppRadius.chip),
                        color: Colors.white.withValues(alpha: 0.06),
                        border: Border.all(
                          color: Colors.white.withValues(alpha: 0.14),
                        ),
                      ),
                      child: Row(
                        children: [
                          _CountryAvatar(country: selected, isSelected: true),
                          const SizedBox(width: AppSpacing.sm),
                          Expanded(
                            child: Text(
                              selected.name,
                              style: theme.textTheme.titleSmall?.copyWith(
                                fontWeight: FontWeight.w600,
                                color: AppColors.onGlass,
                              ),
                            ),
                          ),
                          const Icon(
                            Icons.keyboard_arrow_down_rounded,
                            color: AppColors.onGlassMuted,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _CountrySelectionSheet extends StatefulWidget {
  const _CountrySelectionSheet({
    required this.countries,
    required this.selected,
    required this.onSelected,
  });

  final List<Country> countries;
  final Country selected;
  final ValueChanged<Country> onSelected;

  @override
  State<_CountrySelectionSheet> createState() => _CountrySelectionSheetState();
}

class _CountrySelectionSheetState extends State<_CountrySelectionSheet> {
  final _searchController = TextEditingController();
  String _query = '';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<Country> get _filteredCountries =>
      filterCountriesByQuery(widget.countries, _query);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final bottomInset = MediaQuery.viewInsetsOf(context).bottom;
    final filtered = _filteredCountries;

    return Padding(
      padding: EdgeInsets.only(bottom: bottomInset),
      child: ClipRRect(
        borderRadius: const BorderRadius.vertical(
          top: Radius.circular(AppRadius.card),
        ),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 24, sigmaY: 24),
          child: Container(
            constraints: BoxConstraints(
              maxHeight: MediaQuery.sizeOf(context).height * 0.75,
            ),
            decoration: BoxDecoration(
              color: const Color(0xFF0F172A).withValues(alpha: 0.92),
              border: Border(
                top: BorderSide(color: Colors.white.withValues(alpha: 0.12)),
              ),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const SizedBox(height: AppSpacing.sm),
                Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.2),
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(
                    AppSpacing.md,
                    AppSpacing.md,
                    AppSpacing.md,
                    AppSpacing.sm,
                  ),
                  child: Text(
                    'Select country',
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                      color: AppColors.onGlass,
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
                  child: TextField(
                    controller: _searchController,
                    autofocus: true,
                    style: theme.textTheme.bodyLarge?.copyWith(
                      color: AppColors.onGlass,
                    ),
                    decoration: InputDecoration(
                      hintText: 'Search countries',
                      hintStyle: theme.textTheme.bodyLarge?.copyWith(
                        color: AppColors.onGlassMuted,
                      ),
                      prefixIcon: const Icon(
                        Icons.search_rounded,
                        color: AppColors.onGlassMuted,
                      ),
                      filled: true,
                      fillColor: Colors.white.withValues(alpha: 0.06),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(AppRadius.chip),
                        borderSide: BorderSide(
                          color: Colors.white.withValues(alpha: 0.14),
                        ),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(AppRadius.chip),
                        borderSide: BorderSide(
                          color: Colors.white.withValues(alpha: 0.14),
                        ),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(AppRadius.chip),
                        borderSide: BorderSide(
                          color: AppColors.accent.withValues(alpha: 0.6),
                        ),
                      ),
                    ),
                    onChanged: (value) => setState(() => _query = value),
                  ),
                ),
                const SizedBox(height: AppSpacing.sm),
                Flexible(
                  child: filtered.isEmpty
                      ? Padding(
                          padding: const EdgeInsets.all(AppSpacing.xl),
                          child: Text(
                            'No countries match "$_query".',
                            style: theme.textTheme.bodyMedium?.copyWith(
                              color: AppColors.onGlassMuted,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        )
                      : ListView.separated(
                          shrinkWrap: true,
                          padding: const EdgeInsets.fromLTRB(
                            AppSpacing.md,
                            0,
                            AppSpacing.md,
                            AppSpacing.md,
                          ),
                          itemCount: filtered.length,
                          separatorBuilder: (_, __) =>
                              const SizedBox(height: AppSpacing.xs),
                          itemBuilder: (context, index) {
                            final country = filtered[index];
                            final isSelected =
                                country.id == widget.selected.id;

                            return Semantics(
                              label: country.isAll
                                  ? 'Show all countries'
                                  : 'Filter by ${country.name}',
                              selected: isSelected,
                              button: true,
                              child: _CountryListTile(
                                country: country,
                                isSelected: isSelected,
                                onTap: () => widget.onSelected(country),
                              ),
                            );
                          },
                        ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _CountryListTile extends StatelessWidget {
  const _CountryListTile({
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
        child: Container(
          constraints: const BoxConstraints(minHeight: 48),
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.md,
            vertical: AppSpacing.sm,
          ),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(AppRadius.chip),
            color: isSelected
                ? AppColors.accent.withValues(alpha: 0.18)
                : Colors.white.withValues(alpha: 0.04),
            border: Border.all(
              color: isSelected
                  ? AppColors.accent.withValues(alpha: 0.4)
                  : Colors.white.withValues(alpha: 0.08),
            ),
          ),
          child: Row(
            children: [
              _CountryAvatar(country: country, isSelected: isSelected),
              const SizedBox(width: AppSpacing.sm),
              Expanded(
                child: Text(
                  country.name,
                  style: theme.textTheme.bodyLarge?.copyWith(
                    fontWeight:
                        isSelected ? FontWeight.w700 : FontWeight.w500,
                    color: isSelected
                        ? AppColors.onGlass
                        : AppColors.onGlassMuted,
                  ),
                ),
              ),
              if (isSelected)
                const Icon(
                  Icons.check_rounded,
                  color: AppColors.accent,
                  size: 20,
                ),
            ],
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
        size: 20,
        color: isSelected ? AppColors.accent : AppColors.onGlassMuted,
      );
    }

    final flagUrl = country.flagUrl;
    if (flagUrl == null) {
      return CircleAvatar(
        radius: 12,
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
        width: 24,
        height: 24,
        fit: BoxFit.cover,
        errorBuilder: (_, __, ___) => const Icon(
          Icons.flag_outlined,
          size: 20,
          color: AppColors.onGlassMuted,
        ),
      ),
    );
  }
}