// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'travel_plan_spot.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$TravelPlanSpot {

 int get id; int get planId; int get spotId; int get orderNo; DateTime? get checkedInAt;
/// Create a copy of TravelPlanSpot
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TravelPlanSpotCopyWith<TravelPlanSpot> get copyWith => _$TravelPlanSpotCopyWithImpl<TravelPlanSpot>(this as TravelPlanSpot, _$identity);

  /// Serializes this TravelPlanSpot to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as TravelPlanSpot;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TravelPlanSpot&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.planId, _this.planId) || other.planId == _this.planId)&&(identical(other.spotId, _this.spotId) || other.spotId == _this.spotId)&&(identical(other.orderNo, _this.orderNo) || other.orderNo == _this.orderNo)&&(identical(other.checkedInAt, _this.checkedInAt) || other.checkedInAt == _this.checkedInAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as TravelPlanSpot;
  return Object.hash(runtimeType,_this.id,_this.planId,_this.spotId,_this.orderNo,_this.checkedInAt);
}

@override
String toString() {
  final _this = this as TravelPlanSpot;
  return 'TravelPlanSpot(id: ${_this.id}, planId: ${_this.planId}, spotId: ${_this.spotId}, orderNo: ${_this.orderNo}, checkedInAt: ${_this.checkedInAt})';
}


}

/// @nodoc
abstract mixin class $TravelPlanSpotCopyWith<$Res>  {
  factory $TravelPlanSpotCopyWith(TravelPlanSpot value, $Res Function(TravelPlanSpot) _then) = _$TravelPlanSpotCopyWithImpl;
@useResult
$Res call({
 int id, int planId, int spotId, int orderNo, DateTime? checkedInAt
});




}
/// @nodoc
class _$TravelPlanSpotCopyWithImpl<$Res>
    implements $TravelPlanSpotCopyWith<$Res> {
  _$TravelPlanSpotCopyWithImpl(this._self, this._then);

  final TravelPlanSpot _self;
  final $Res Function(TravelPlanSpot) _then;

/// Create a copy of TravelPlanSpot
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? planId = null,Object? spotId = null,Object? orderNo = null,Object? checkedInAt = freezed,}) {
  return _then(TravelPlanSpot(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,planId: null == planId ? _self.planId : planId // ignore: cast_nullable_to_non_nullable
as int,spotId: null == spotId ? _self.spotId : spotId // ignore: cast_nullable_to_non_nullable
as int,orderNo: null == orderNo ? _self.orderNo : orderNo // ignore: cast_nullable_to_non_nullable
as int,checkedInAt: freezed == checkedInAt ? _self.checkedInAt : checkedInAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [TravelPlanSpot].
extension TravelPlanSpotPatterns on TravelPlanSpot {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TravelPlanSpot value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TravelPlanSpot() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TravelPlanSpot value)  $default,){
final _that = this;
switch (_that) {
case _TravelPlanSpot():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TravelPlanSpot value)?  $default,){
final _that = this;
switch (_that) {
case _TravelPlanSpot() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  int planId,  int spotId,  int orderNo,  DateTime? checkedInAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TravelPlanSpot() when $default != null:
return $default(_that.id,_that.planId,_that.spotId,_that.orderNo,_that.checkedInAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  int planId,  int spotId,  int orderNo,  DateTime? checkedInAt)  $default,) {final _that = this;
switch (_that) {
case _TravelPlanSpot():
return $default(_that.id,_that.planId,_that.spotId,_that.orderNo,_that.checkedInAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  int planId,  int spotId,  int orderNo,  DateTime? checkedInAt)?  $default,) {final _that = this;
switch (_that) {
case _TravelPlanSpot() when $default != null:
return $default(_that.id,_that.planId,_that.spotId,_that.orderNo,_that.checkedInAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TravelPlanSpot implements TravelPlanSpot {
  const _TravelPlanSpot({required this.id, required this.planId, required this.spotId, required this.orderNo, this.checkedInAt});
  factory _TravelPlanSpot.fromJson(Map<String, dynamic> json) => _$TravelPlanSpotFromJson(json);

@override final  int id;
@override final  int planId;
@override final  int spotId;
@override final  int orderNo;
@override final  DateTime? checkedInAt;

/// Create a copy of TravelPlanSpot
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TravelPlanSpotCopyWith<_TravelPlanSpot> get copyWith => __$TravelPlanSpotCopyWithImpl<_TravelPlanSpot>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TravelPlanSpotToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TravelPlanSpot&&(identical(other.id, id) || other.id == id)&&(identical(other.planId, planId) || other.planId == planId)&&(identical(other.spotId, spotId) || other.spotId == spotId)&&(identical(other.orderNo, orderNo) || other.orderNo == orderNo)&&(identical(other.checkedInAt, checkedInAt) || other.checkedInAt == checkedInAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,planId,spotId,orderNo,checkedInAt);
}

@override
String toString() {
    return 'TravelPlanSpot(id: $id, planId: $planId, spotId: $spotId, orderNo: $orderNo, checkedInAt: $checkedInAt)';
}


}

/// @nodoc
abstract mixin class _$TravelPlanSpotCopyWith<$Res> implements $TravelPlanSpotCopyWith<$Res> {
  factory _$TravelPlanSpotCopyWith(_TravelPlanSpot value, $Res Function(_TravelPlanSpot) _then) = __$TravelPlanSpotCopyWithImpl;
@override @useResult
$Res call({
 int id, int planId, int spotId, int orderNo, DateTime? checkedInAt
});




}
/// @nodoc
class __$TravelPlanSpotCopyWithImpl<$Res>
    implements _$TravelPlanSpotCopyWith<$Res> {
  __$TravelPlanSpotCopyWithImpl(this._self, this._then);

  final _TravelPlanSpot _self;
  final $Res Function(_TravelPlanSpot) _then;

/// Create a copy of TravelPlanSpot
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? planId = null,Object? spotId = null,Object? orderNo = null,Object? checkedInAt = freezed,}) {
  return _then(_TravelPlanSpot(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,planId: null == planId ? _self.planId : planId // ignore: cast_nullable_to_non_nullable
as int,spotId: null == spotId ? _self.spotId : spotId // ignore: cast_nullable_to_non_nullable
as int,orderNo: null == orderNo ? _self.orderNo : orderNo // ignore: cast_nullable_to_non_nullable
as int,checkedInAt: freezed == checkedInAt ? _self.checkedInAt : checkedInAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

// dart format on
