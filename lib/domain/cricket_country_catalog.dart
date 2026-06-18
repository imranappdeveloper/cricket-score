import 'models/country.dart';

/// Curated cricket nations for the home country selector.
/// Flag URLs follow CricketData.org `genericFlag` pattern (ADR-0001).
abstract final class CricketCountryCatalog {
  static const all = Country(
    id: 'all',
    name: 'All',
    matchTerms: [],
  );

  static const List<Country> options = [
    all,
    Country(
      id: 'in',
      name: 'India',
      flagUrl: 'https://cdorg.b-cdn.net/flags/generic/IN.svg',
    ),
    Country(
      id: 'au',
      name: 'Australia',
      flagUrl: 'https://cdorg.b-cdn.net/flags/generic/AU.svg',
    ),
    Country(
      id: 'gb',
      name: 'England',
      flagUrl: 'https://cdorg.b-cdn.net/flags/generic/GB.svg',
      matchTerms: ['England'],
    ),
    Country(
      id: 'pk',
      name: 'Pakistan',
      flagUrl: 'https://cdorg.b-cdn.net/flags/generic/PK.svg',
    ),
    Country(
      id: 'za',
      name: 'South Africa',
      flagUrl: 'https://cdorg.b-cdn.net/flags/generic/ZA.svg',
    ),
    Country(
      id: 'nz',
      name: 'New Zealand',
      flagUrl: 'https://cdorg.b-cdn.net/flags/generic/NZ.svg',
    ),
    Country(
      id: 'lk',
      name: 'Sri Lanka',
      flagUrl: 'https://cdorg.b-cdn.net/flags/generic/LK.svg',
    ),
    Country(
      id: 'bd',
      name: 'Bangladesh',
      flagUrl: 'https://cdorg.b-cdn.net/flags/generic/BD.svg',
    ),
    Country(
      id: 'af',
      name: 'Afghanistan',
      flagUrl: 'https://cdorg.b-cdn.net/flags/generic/AF.svg',
    ),
    Country(
      id: 'wi',
      name: 'West Indies',
      matchTerms: ['West Indies', 'Windies'],
    ),
    Country(
      id: 'ie',
      name: 'Ireland',
      flagUrl: 'https://cdorg.b-cdn.net/flags/generic/IE.svg',
    ),
    Country(
      id: 'zw',
      name: 'Zimbabwe',
      flagUrl: 'https://cdorg.b-cdn.net/flags/generic/ZW.svg',
    ),
    Country(
      id: 'nl',
      name: 'Netherlands',
      flagUrl: 'https://cdorg.b-cdn.net/flags/generic/NL.svg',
    ),
    Country(
      id: 'np',
      name: 'Nepal',
      flagUrl: 'https://cdorg.b-cdn.net/flags/generic/NP.svg',
    ),
    Country(
      id: 'ae',
      name: 'UAE',
      flagUrl: 'https://cdorg.b-cdn.net/flags/generic/AE.svg',
      matchTerms: ['United Arab Emirates', 'UAE'],
    ),
    Country(
      id: 'us',
      name: 'USA',
      flagUrl: 'https://cdorg.b-cdn.net/flags/generic/US.svg',
      matchTerms: ['United States', 'USA'],
    ),
  ];
}