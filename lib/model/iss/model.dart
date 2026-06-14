import 'package:freezed_annotation/freezed_annotation.dart';

part 'model.freezed.dart';
part 'model.g.dart';

@freezed
abstract class IssPosition with _$IssPosition {
  const factory IssPosition({
    required String name,
    required int id,
    required double latitude,
    required double longitude,
    required double altitude,
    required double velocity,
    required String visibility,
    required int timestamp,
  }) = _IssPosition;

  factory IssPosition.fromJson(Map<String, dynamic> json) =>
      _$IssPositionFromJson(json);
}
