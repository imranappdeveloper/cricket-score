import 'models/country.dart';

/// Filters [countries] by a case-insensitive query against name and match terms.
List<Country> filterCountriesByQuery(List<Country> countries, String query) {
  final trimmed = query.trim().toLowerCase();
  if (trimmed.isEmpty) {
    return List<Country>.from(countries);
  }

  return countries
      .where((country) => _countryMatchesQuery(country, trimmed))
      .toList(growable: false);
}

bool _countryMatchesQuery(Country country, String query) {
  if (country.name.toLowerCase().contains(query)) {
    return true;
  }

  for (final term in country.effectiveMatchTerms) {
    if (term.toLowerCase().contains(query)) {
      return true;
    }
  }

  return false;
}