class UniversityDto {
  final String name;
  final String country;
  final List<String> domains;
  final List<String> webPages;

  UniversityDto({
    required this.name,
    required this.country,
    required this.domains,
    required this.webPages,
  });

  factory UniversityDto.fromJson(Map<String, dynamic> json) {
    return UniversityDto(
      name: json['name'] ?? '',
      country: json['country'] ?? '',
      domains: (json['domains'] as List?)?.cast<String>() ?? [],
      webPages: (json['web_pages'] as List?)?.cast<String>() ?? [],
    );
  }
}