class IssPosition {
  final String name;
  final int id;
  final double latitude;
  final double longitude;
  final double altitude;
  final double velocity;
  final String visibility;
  final int timestamp;

  const IssPosition({
    required this.name,
    required this.id,
    required this.latitude,
    required this.longitude,
    required this.altitude,
    required this.velocity,
    required this.visibility,
    required this.timestamp,
  });

  factory IssPosition.fromJson(Map<String, dynamic> json) {
    return IssPosition(
      name: json['name'] as String? ?? 'iss',
      id: json['id'] as int? ?? 25544,
      latitude: (json['latitude'] as num).toDouble(),
      longitude: (json['longitude'] as num).toDouble(),
      altitude: (json['altitude'] as num).toDouble(),
      velocity: (json['velocity'] as num).toDouble(),
      visibility: json['visibility'] as String? ?? 'unknown',
      timestamp: json['timestamp'] as int? ?? 0,
    );
  }
}
