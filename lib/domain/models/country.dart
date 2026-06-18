class Country {
  const Country({
    required this.id,
    required this.name,
    this.flagUrl,
    this.matchTerms = const [],
  });

  final String id;
  final String name;
  final String? flagUrl;

  /// Terms used to match this country against match names, teams, and series.
  final List<String> matchTerms;

  bool get isAll => id == 'all';

  List<String> get effectiveMatchTerms =>
      matchTerms.isEmpty ? [name] : matchTerms;
}