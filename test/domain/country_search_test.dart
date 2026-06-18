import 'package:cricket_score/domain/country_search.dart';
import 'package:cricket_score/domain/cricket_country_catalog.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  const countries = CricketCountryCatalog.options;

  group('filterCountriesByQuery', () {
    test('returns all countries when query is empty', () {
      expect(filterCountriesByQuery(countries, ''), countries);
      expect(filterCountriesByQuery(countries, '   '), countries);
    });

    test('filters by country name case-insensitively', () {
      final result = filterCountriesByQuery(countries, 'india');

      expect(result.map((c) => c.name), ['India']);
    });

    test('partial query can match multiple countries', () {
      final result = filterCountriesByQuery(countries, 'ind');

      expect(result.map((c) => c.name), containsAll(['India', 'West Indies']));
    });

    test('filters by match terms such as Windies', () {
      final result = filterCountriesByQuery(countries, 'windies');

      expect(result.single.name, 'West Indies');
    });

    test('filters by alternate match term UAE', () {
      final result = filterCountriesByQuery(countries, 'united arab');

      expect(result.single.name, 'UAE');
    });

    test('returns empty list when nothing matches', () {
      expect(filterCountriesByQuery(countries, 'antarctica'), isEmpty);
    });
  });
}