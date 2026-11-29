class SearchModel {
  final double lat;
  final double long;
  final String name;
  final String country;
  final String adminId;

  SearchModel({
    required this.lat,
    required this.long,
    required this.name,
    required this.country,
    required this.adminId,
  });

  factory SearchModel.fromJson(Map<String, dynamic> json) {
    return SearchModel(
      name: json['name'] ?? '',
      lat: (json['latitude'] as num).toDouble(),
      long: (json['longitude'] as num).toDouble(),
      country: json["country"] ?? '',
      adminId: json['admin1'] ?? '',
    );
  }
}
