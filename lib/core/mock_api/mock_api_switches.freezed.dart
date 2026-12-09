// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'mock_api_switches.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$MockApiSwitchState {

 bool get failNextLoad; bool get failNextSave; bool get emptyResponse;
/// Create a copy of MockApiSwitchState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MockApiSwitchStateCopyWith<MockApiSwitchState> get copyWith => _$MockApiSwitchStateCopyWithImpl<MockApiSwitchState>(this as MockApiSwitchState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as MockApiSwitchState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MockApiSwitchState&&(identical(other.failNextLoad, _this.failNextLoad) || other.failNextLoad == _this.failNextLoad)&&(identical(other.failNextSave, _this.failNextSave) || other.failNextSave == _this.failNextSave)&&(identical(other.emptyResponse, _this.emptyResponse) || other.emptyResponse == _this.emptyResponse));
}


@override
int get hashCode {
  final _this = this as MockApiSwitchState;
  return Object.hash(runtimeType,_this.failNextLoad,_this.failNextSave,_this.emptyResponse);
}

@override
String toString() {
  final _this = this as MockApiSwitchState;
  return 'MockApiSwitchState(failNextLoad: ${_this.failNextLoad}, failNextSave: ${_this.failNextSave}, emptyResponse: ${_this.emptyResponse})';
}


}

/// @nodoc
abstract mixin class $MockApiSwitchStateCopyWith<$Res>  {
  factory $MockApiSwitchStateCopyWith(MockApiSwitchState value, $Res Function(MockApiSwitchState) _then) = _$MockApiSwitchStateCopyWithImpl;
@useResult
$Res call({
 bool failNextLoad, bool failNextSave, bool emptyResponse
});




}
/// @nodoc
class _$MockApiSwitchStateCopyWithImpl<$Res>
    implements $MockApiSwitchStateCopyWith<$Res> {
  _$MockApiSwitchStateCopyWithImpl(this._self, this._then);

  final MockApiSwitchState _self;
  final $Res Function(MockApiSwitchState) _then;

/// Create a copy of MockApiSwitchState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? failNextLoad = null,Object? failNextSave = null,Object? emptyResponse = null,}) {
  return _then(MockApiSwitchState(
failNextLoad: null == failNextLoad ? _self.failNextLoad : failNextLoad // ignore: cast_nullable_to_non_nullable
as bool,failNextSave: null == failNextSave ? _self.failNextSave : failNextSave // ignore: cast_nullable_to_non_nullable
as bool,emptyResponse: null == emptyResponse ? _self.emptyResponse : emptyResponse // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [MockApiSwitchState].
extension MockApiSwitchStatePatterns on MockApiSwitchState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MockApiSwitchState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MockApiSwitchState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MockApiSwitchState value)  $default,){
final _that = this;
switch (_that) {
case _MockApiSwitchState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MockApiSwitchState value)?  $default,){
final _that = this;
switch (_that) {
case _MockApiSwitchState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool failNextLoad,  bool failNextSave,  bool emptyResponse)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MockApiSwitchState() when $default != null:
return $default(_that.failNextLoad,_that.failNextSave,_that.emptyResponse);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool failNextLoad,  bool failNextSave,  bool emptyResponse)  $default,) {final _that = this;
switch (_that) {
case _MockApiSwitchState():
return $default(_that.failNextLoad,_that.failNextSave,_that.emptyResponse);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool failNextLoad,  bool failNextSave,  bool emptyResponse)?  $default,) {final _that = this;
switch (_that) {
case _MockApiSwitchState() when $default != null:
return $default(_that.failNextLoad,_that.failNextSave,_that.emptyResponse);case _:
  return null;

}
}

}

/// @nodoc


class _MockApiSwitchState implements MockApiSwitchState {
  const _MockApiSwitchState({this.failNextLoad = false, this.failNextSave = false, this.emptyResponse = false});
  

@override@JsonKey() final  bool failNextLoad;
@override@JsonKey() final  bool failNextSave;
@override@JsonKey() final  bool emptyResponse;

/// Create a copy of MockApiSwitchState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MockApiSwitchStateCopyWith<_MockApiSwitchState> get copyWith => __$MockApiSwitchStateCopyWithImpl<_MockApiSwitchState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MockApiSwitchState&&(identical(other.failNextLoad, failNextLoad) || other.failNextLoad == failNextLoad)&&(identical(other.failNextSave, failNextSave) || other.failNextSave == failNextSave)&&(identical(other.emptyResponse, emptyResponse) || other.emptyResponse == emptyResponse));
}


@override
int get hashCode {
    return Object.hash(runtimeType,failNextLoad,failNextSave,emptyResponse);
}

@override
String toString() {
    return 'MockApiSwitchState(failNextLoad: $failNextLoad, failNextSave: $failNextSave, emptyResponse: $emptyResponse)';
}


}

/// @nodoc
abstract mixin class _$MockApiSwitchStateCopyWith<$Res> implements $MockApiSwitchStateCopyWith<$Res> {
  factory _$MockApiSwitchStateCopyWith(_MockApiSwitchState value, $Res Function(_MockApiSwitchState) _then) = __$MockApiSwitchStateCopyWithImpl;
@override @useResult
$Res call({
 bool failNextLoad, bool failNextSave, bool emptyResponse
});




}
/// @nodoc
class __$MockApiSwitchStateCopyWithImpl<$Res>
    implements _$MockApiSwitchStateCopyWith<$Res> {
  __$MockApiSwitchStateCopyWithImpl(this._self, this._then);

  final _MockApiSwitchState _self;
  final $Res Function(_MockApiSwitchState) _then;

/// Create a copy of MockApiSwitchState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? failNextLoad = null,Object? failNextSave = null,Object? emptyResponse = null,}) {
  return _then(_MockApiSwitchState(
failNextLoad: null == failNextLoad ? _self.failNextLoad : failNextLoad // ignore: cast_nullable_to_non_nullable
as bool,failNextSave: null == failNextSave ? _self.failNextSave : failNextSave // ignore: cast_nullable_to_non_nullable
as bool,emptyResponse: null == emptyResponse ? _self.emptyResponse : emptyResponse // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
