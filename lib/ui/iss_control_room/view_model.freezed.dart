// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'view_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$IssControlRoomState {

 IssPosition get position;
/// Create a copy of IssControlRoomState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$IssControlRoomStateCopyWith<IssControlRoomState> get copyWith => _$IssControlRoomStateCopyWithImpl<IssControlRoomState>(this as IssControlRoomState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is IssControlRoomState&&(identical(other.position, position) || other.position == position));
}


@override
int get hashCode => Object.hash(runtimeType,position);

@override
String toString() {
  return 'IssControlRoomState(position: $position)';
}


}

/// @nodoc
abstract mixin class $IssControlRoomStateCopyWith<$Res>  {
  factory $IssControlRoomStateCopyWith(IssControlRoomState value, $Res Function(IssControlRoomState) _then) = _$IssControlRoomStateCopyWithImpl;
@useResult
$Res call({
 IssPosition position
});


$IssPositionCopyWith<$Res> get position;

}
/// @nodoc
class _$IssControlRoomStateCopyWithImpl<$Res>
    implements $IssControlRoomStateCopyWith<$Res> {
  _$IssControlRoomStateCopyWithImpl(this._self, this._then);

  final IssControlRoomState _self;
  final $Res Function(IssControlRoomState) _then;

/// Create a copy of IssControlRoomState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? position = null,}) {
  return _then(_self.copyWith(
position: null == position ? _self.position : position // ignore: cast_nullable_to_non_nullable
as IssPosition,
  ));
}
/// Create a copy of IssControlRoomState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$IssPositionCopyWith<$Res> get position {
  
  return $IssPositionCopyWith<$Res>(_self.position, (value) {
    return _then(_self.copyWith(position: value));
  });
}
}


/// Adds pattern-matching-related methods to [IssControlRoomState].
extension IssControlRoomStatePatterns on IssControlRoomState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _IssControlRoomState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _IssControlRoomState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _IssControlRoomState value)  $default,){
final _that = this;
switch (_that) {
case _IssControlRoomState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _IssControlRoomState value)?  $default,){
final _that = this;
switch (_that) {
case _IssControlRoomState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( IssPosition position)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _IssControlRoomState() when $default != null:
return $default(_that.position);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( IssPosition position)  $default,) {final _that = this;
switch (_that) {
case _IssControlRoomState():
return $default(_that.position);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( IssPosition position)?  $default,) {final _that = this;
switch (_that) {
case _IssControlRoomState() when $default != null:
return $default(_that.position);case _:
  return null;

}
}

}

/// @nodoc


class _IssControlRoomState implements IssControlRoomState {
  const _IssControlRoomState({required this.position});
  

@override final  IssPosition position;

/// Create a copy of IssControlRoomState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$IssControlRoomStateCopyWith<_IssControlRoomState> get copyWith => __$IssControlRoomStateCopyWithImpl<_IssControlRoomState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _IssControlRoomState&&(identical(other.position, position) || other.position == position));
}


@override
int get hashCode => Object.hash(runtimeType,position);

@override
String toString() {
  return 'IssControlRoomState(position: $position)';
}


}

/// @nodoc
abstract mixin class _$IssControlRoomStateCopyWith<$Res> implements $IssControlRoomStateCopyWith<$Res> {
  factory _$IssControlRoomStateCopyWith(_IssControlRoomState value, $Res Function(_IssControlRoomState) _then) = __$IssControlRoomStateCopyWithImpl;
@override @useResult
$Res call({
 IssPosition position
});


@override $IssPositionCopyWith<$Res> get position;

}
/// @nodoc
class __$IssControlRoomStateCopyWithImpl<$Res>
    implements _$IssControlRoomStateCopyWith<$Res> {
  __$IssControlRoomStateCopyWithImpl(this._self, this._then);

  final _IssControlRoomState _self;
  final $Res Function(_IssControlRoomState) _then;

/// Create a copy of IssControlRoomState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? position = null,}) {
  return _then(_IssControlRoomState(
position: null == position ? _self.position : position // ignore: cast_nullable_to_non_nullable
as IssPosition,
  ));
}

/// Create a copy of IssControlRoomState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$IssPositionCopyWith<$Res> get position {
  
  return $IssPositionCopyWith<$Res>(_self.position, (value) {
    return _then(_self.copyWith(position: value));
  });
}
}

// dart format on
