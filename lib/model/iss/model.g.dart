// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_IssPosition _$IssPositionFromJson(Map<String, dynamic> json) => _IssPosition(
  name: json['name'] as String,
  id: (json['id'] as num).toInt(),
  latitude: (json['latitude'] as num).toDouble(),
  longitude: (json['longitude'] as num).toDouble(),
  altitude: (json['altitude'] as num).toDouble(),
  velocity: (json['velocity'] as num).toDouble(),
  visibility: json['visibility'] as String,
  timestamp: (json['timestamp'] as num).toInt(),
);

Map<String, dynamic> _$IssPositionToJson(_IssPosition instance) =>
    <String, dynamic>{
      'name': instance.name,
      'id': instance.id,
      'latitude': instance.latitude,
      'longitude': instance.longitude,
      'altitude': instance.altitude,
      'velocity': instance.velocity,
      'visibility': instance.visibility,
      'timestamp': instance.timestamp,
    };
