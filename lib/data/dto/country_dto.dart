import '../../domain/models/country.dart';

Country countryFromJson(Map<String, dynamic> json) {
  return Country(
    id: (json['id'] ?? '').toString(),
    name: (json['name'] ?? '').toString(),
    flagUrl: json['genericFlag']?.toString(),
  );
}