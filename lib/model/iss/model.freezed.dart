// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$IssPosition {

 String get name; int get id; double get latitude; double get longitude; double get altitude; double get velocity; String get visibility; int get timestamp;
/// Create a copy of IssPosition
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$IssPositionCopyWith<IssPosition> get copyWith => _$IssPositionCopyWithImpl<IssPosition>(this as IssPosition, _$identity);

  /// Serializes this IssPosition to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is IssPosition&&(identical(other.name, name) || other.name == name)&&(identical(other.id, id) || other.id == id)&&(identical(other.latitude, latitude) || other.latitude == latitude)&&(identical(other.longitude, longitude) || other.longitude == longitude)&&(identical(other.altitude, altitude) || other.altitude == altitude)&&(identical(other.velocity, velocity) || other.velocity == velocity)&&(identical(other.visibility, visibility) || other.visibility == visibility)&&(identical(other.timestamp, timestamp) || other.timestamp == timestamp));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,id,latitude,longitude,altitude,velocity,visibility,timestamp);

@override
String toString() {
  return 'IssPosition(name: $name, id: $id, latitude: $latitude, longitude: $longitude, altitude: $altitude, velocity: $velocity, visibility: $visibility, timestamp: $timestamp)';
}


}

/// @nodoc
abstract mixin class $IssPositionCopyWith<$Res>  {
  factory $IssPositionCopyWith(IssPosition value, $Res Function(IssPosition) _then) = _$IssPositionCopyWithImpl;
@useResult
$Res call({
 String name, int id, double latitude, double longitude, double altitude, double velocity, String visibility, int timestamp
});




}
/// @nodoc
class _$IssPositionCopyWithImpl<$Res>
    implements $IssPositionCopyWith<$Res> {
  _$IssPositionCopyWithImpl(this._self, this._then);

  final IssPosition _self;
  final $Res Function(IssPosition) _then;

/// Create a copy of IssPosition
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? id = null,Object? latitude = null,Object? longitude = null,Object? altitude = null,Object? velocity = null,Object? visibility = null,Object? timestamp = null,}) {
  return _then(_self.copyWith(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,latitude: null == latitude ? _self.latitude : latitude // ignore: cast_nullable_to_non_nullable
as double,longitude: null == longitude ? _self.longitude : longitude // ignore: cast_nullable_to_non_nullable
as double,altitude: null == altitude ? _self.altitude : altitude // ignore: cast_nullable_to_non_nullable
as double,velocity: null == velocity ? _self.velocity : velocity // ignore: cast_nullable_to_non_nullable
as double,visibility: null == visibility ? _self.visibility : visibility // ignore: cast_nullable_to_non_nullable
as String,timestamp: null == timestamp ? _self.timestamp : timestamp // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [IssPosition].
extension IssPositionPatterns on IssPosition {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _IssPosition value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _IssPosition() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _IssPosition value)  $default,){
final _that = this;
switch (_that) {
case _IssPosition():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _IssPosition value)?  $default,){
final _that = this;
switch (_that) {
case _IssPosition() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name,  int id,  double latitude,  double longitude,  double altitude,  double velocity,  String visibility,  int timestamp)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _IssPosition() when $default != null:
return $default(_that.name,_that.id,_that.latitude,_that.longitude,_that.altitude,_that.velocity,_that.visibility,_that.timestamp);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name,  int id,  double latitude,  double longitude,  double altitude,  double velocity,  String visibility,  int timestamp)  $default,) {final _that = this;
switch (_that) {
case _IssPosition():
return $default(_that.name,_that.id,_that.latitude,_that.longitude,_that.altitude,_that.velocity,_that.visibility,_that.timestamp);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name,  int id,  double latitude,  double longitude,  double altitude,  double velocity,  String visibility,  int timestamp)?  $default,) {final _that = this;
switch (_that) {
case _IssPosition() when $default != null:
return $default(_that.name,_that.id,_that.latitude,_that.longitude,_that.altitude,_that.velocity,_that.visibility,_that.timestamp);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _IssPosition implements IssPosition {
  const _IssPosition({required this.name, required this.id, required this.latitude, required this.longitude, required this.altitude, required this.velocity, required this.visibility, required this.timestamp});
  factory _IssPosition.fromJson(Map<String, dynamic> json) => _$IssPositionFromJson(json);

@override final  String name;
@override final  int id;
@override final  double latitude;
@override final  double longitude;
@override final  double altitude;
@override final  double velocity;
@override final  String visibility;
@override final  int timestamp;

/// Create a copy of IssPosition
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$IssPositionCopyWith<_IssPosition> get copyWith => __$IssPositionCopyWithImpl<_IssPosition>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$IssPositionToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _IssPosition&&(identical(other.name, name) || other.name == name)&&(identical(other.id, id) || other.id == id)&&(identical(other.latitude, latitude) || other.latitude == latitude)&&(identical(other.longitude, longitude) || other.longitude == longitude)&&(identical(other.altitude, altitude) || other.altitude == altitude)&&(identical(other.velocity, velocity) || other.velocity == velocity)&&(identical(other.visibility, visibility) || other.visibility == visibility)&&(identical(other.timestamp, timestamp) || other.timestamp == timestamp));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,id,latitude,longitude,altitude,velocity,visibility,timestamp);

@override
String toString() {
  return 'IssPosition(name: $name, id: $id, latitude: $latitude, longitude: $longitude, altitude: $altitude, velocity: $velocity, visibility: $visibility, timestamp: $timestamp)';
}


}

/// @nodoc
abstract mixin class _$IssPositionCopyWith<$Res> implements $IssPositionCopyWith<$Res> {
  factory _$IssPositionCopyWith(_IssPosition value, $Res Function(_IssPosition) _then) = __$IssPositionCopyWithImpl;
@override @useResult
$Res call({
 String name, int id, double latitude, double longitude, double altitude, double velocity, String visibility, int timestamp
});




}
/// @nodoc
class __$IssPositionCopyWithImpl<$Res>
    implements _$IssPositionCopyWith<$Res> {
  __$IssPositionCopyWithImpl(this._self, this._then);

  final _IssPosition _self;
  final $Res Function(_IssPosition) _then;

/// Create a copy of IssPosition
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? id = null,Object? latitude = null,Object? longitude = null,Object? altitude = null,Object? velocity = null,Object? visibility = null,Object? timestamp = null,}) {
  return _then(_IssPosition(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,latitude: null == latitude ? _self.latitude : latitude // ignore: cast_nullable_to_non_nullable
as double,longitude: null == longitude ? _self.longitude : longitude // ignore: cast_nullable_to_non_nullable
as double,altitude: null == altitude ? _self.altitude : altitude // ignore: cast_nullable_to_non_nullable
as double,velocity: null == velocity ? _self.velocity : velocity // ignore: cast_nullable_to_non_nullable
as double,visibility: null == visibility ? _self.visibility : visibility // ignore: cast_nullable_to_non_nullable
as String,timestamp: null == timestamp ? _self.timestamp : timestamp // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
