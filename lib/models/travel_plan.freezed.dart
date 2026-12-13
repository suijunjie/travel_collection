// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'travel_plan.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$TravelPlan {

 int get id; String get title; DateTime get travelDate; int get spotCount; List<int> get spotIds;
/// Create a copy of TravelPlan
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TravelPlanCopyWith<TravelPlan> get copyWith => _$TravelPlanCopyWithImpl<TravelPlan>(this as TravelPlan, _$identity);

  /// Serializes this TravelPlan to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as TravelPlan;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TravelPlan&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.travelDate, _this.travelDate) || other.travelDate == _this.travelDate)&&(identical(other.spotCount, _this.spotCount) || other.spotCount == _this.spotCount)&&const DeepCollectionEquality().equals(other.spotIds, _this.spotIds));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as TravelPlan;
  return Object.hash(runtimeType,_this.id,_this.title,_this.travelDate,_this.spotCount,const DeepCollectionEquality().hash(_this.spotIds));
}

@override
String toString() {
  final _this = this as TravelPlan;
  return 'TravelPlan(id: ${_this.id}, title: ${_this.title}, travelDate: ${_this.travelDate}, spotCount: ${_this.spotCount}, spotIds: ${_this.spotIds})';
}


}

/// @nodoc
abstract mixin class $TravelPlanCopyWith<$Res>  {
  factory $TravelPlanCopyWith(TravelPlan value, $Res Function(TravelPlan) _then) = _$TravelPlanCopyWithImpl;
@useResult
$Res call({
 int id, String title, DateTime travelDate, int spotCount, List<int> spotIds
});




}
/// @nodoc
class _$TravelPlanCopyWithImpl<$Res>
    implements $TravelPlanCopyWith<$Res> {
  _$TravelPlanCopyWithImpl(this._self, this._then);

  final TravelPlan _self;
  final $Res Function(TravelPlan) _then;

/// Create a copy of TravelPlan
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? travelDate = null,Object? spotCount = null,Object? spotIds = null,}) {
  return _then(TravelPlan(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,travelDate: null == travelDate ? _self.travelDate : travelDate // ignore: cast_nullable_to_non_nullable
as DateTime,spotCount: null == spotCount ? _self.spotCount : spotCount // ignore: cast_nullable_to_non_nullable
as int,spotIds: null == spotIds ? _self.spotIds : spotIds // ignore: cast_nullable_to_non_nullable
as List<int>,
  ));
}

}


/// Adds pattern-matching-related methods to [TravelPlan].
extension TravelPlanPatterns on TravelPlan {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TravelPlan value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TravelPlan() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TravelPlan value)  $default,){
final _that = this;
switch (_that) {
case _TravelPlan():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TravelPlan value)?  $default,){
final _that = this;
switch (_that) {
case _TravelPlan() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String title,  DateTime travelDate,  int spotCount,  List<int> spotIds)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TravelPlan() when $default != null:
return $default(_that.id,_that.title,_that.travelDate,_that.spotCount,_that.spotIds);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String title,  DateTime travelDate,  int spotCount,  List<int> spotIds)  $default,) {final _that = this;
switch (_that) {
case _TravelPlan():
return $default(_that.id,_that.title,_that.travelDate,_that.spotCount,_that.spotIds);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String title,  DateTime travelDate,  int spotCount,  List<int> spotIds)?  $default,) {final _that = this;
switch (_that) {
case _TravelPlan() when $default != null:
return $default(_that.id,_that.title,_that.travelDate,_that.spotCount,_that.spotIds);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TravelPlan implements TravelPlan {
  const _TravelPlan({required this.id, required this.title, required this.travelDate, required this.spotCount, required  List<int> spotIds}): _spotIds = spotIds;
  factory _TravelPlan.fromJson(Map<String, dynamic> json) => _$TravelPlanFromJson(json);

@override final  int id;
@override final  String title;
@override final  DateTime travelDate;
@override final  int spotCount;
 final  List<int> _spotIds;
@override List<int> get spotIds {
  if (_spotIds is EqualUnmodifiableListView) return _spotIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_spotIds);
}


/// Create a copy of TravelPlan
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TravelPlanCopyWith<_TravelPlan> get copyWith => __$TravelPlanCopyWithImpl<_TravelPlan>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TravelPlanToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TravelPlan&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.travelDate, travelDate) || other.travelDate == travelDate)&&(identical(other.spotCount, spotCount) || other.spotCount == spotCount)&&const DeepCollectionEquality().equals(other.spotIds, _spotIds));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,title,travelDate,spotCount,const DeepCollectionEquality().hash(_spotIds));
}

@override
String toString() {
    return 'TravelPlan(id: $id, title: $title, travelDate: $travelDate, spotCount: $spotCount, spotIds: $spotIds)';
}


}

/// @nodoc
abstract mixin class _$TravelPlanCopyWith<$Res> implements $TravelPlanCopyWith<$Res> {
  factory _$TravelPlanCopyWith(_TravelPlan value, $Res Function(_TravelPlan) _then) = __$TravelPlanCopyWithImpl;
@override @useResult
$Res call({
 int id, String title, DateTime travelDate, int spotCount, List<int> spotIds
});




}
/// @nodoc
class __$TravelPlanCopyWithImpl<$Res>
    implements _$TravelPlanCopyWith<$Res> {
  __$TravelPlanCopyWithImpl(this._self, this._then);

  final _TravelPlan _self;
  final $Res Function(_TravelPlan) _then;

/// Create a copy of TravelPlan
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? travelDate = null,Object? spotCount = null,Object? spotIds = null,}) {
  return _then(_TravelPlan(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,travelDate: null == travelDate ? _self.travelDate : travelDate // ignore: cast_nullable_to_non_nullable
as DateTime,spotCount: null == spotCount ? _self.spotCount : spotCount // ignore: cast_nullable_to_non_nullable
as int,spotIds: null == spotIds ? _self._spotIds : spotIds // ignore: cast_nullable_to_non_nullable
as List<int>,
  ));
}


}

// dart format on
