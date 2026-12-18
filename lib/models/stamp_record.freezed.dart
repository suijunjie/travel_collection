// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'stamp_record.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$StampRecord {

 int get id; int get spotId; String get spotName; String get imagePath; String get stampImagePath; DateTime get acquiredAt; double get latitude; double get longitude;
/// Create a copy of StampRecord
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StampRecordCopyWith<StampRecord> get copyWith => _$StampRecordCopyWithImpl<StampRecord>(this as StampRecord, _$identity);

  /// Serializes this StampRecord to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as StampRecord;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StampRecord&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.spotId, _this.spotId) || other.spotId == _this.spotId)&&(identical(other.spotName, _this.spotName) || other.spotName == _this.spotName)&&(identical(other.imagePath, _this.imagePath) || other.imagePath == _this.imagePath)&&(identical(other.stampImagePath, _this.stampImagePath) || other.stampImagePath == _this.stampImagePath)&&(identical(other.acquiredAt, _this.acquiredAt) || other.acquiredAt == _this.acquiredAt)&&(identical(other.latitude, _this.latitude) || other.latitude == _this.latitude)&&(identical(other.longitude, _this.longitude) || other.longitude == _this.longitude));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as StampRecord;
  return Object.hash(runtimeType,_this.id,_this.spotId,_this.spotName,_this.imagePath,_this.stampImagePath,_this.acquiredAt,_this.latitude,_this.longitude);
}

@override
String toString() {
  final _this = this as StampRecord;
  return 'StampRecord(id: ${_this.id}, spotId: ${_this.spotId}, spotName: ${_this.spotName}, imagePath: ${_this.imagePath}, stampImagePath: ${_this.stampImagePath}, acquiredAt: ${_this.acquiredAt}, latitude: ${_this.latitude}, longitude: ${_this.longitude})';
}


}

/// @nodoc
abstract mixin class $StampRecordCopyWith<$Res>  {
  factory $StampRecordCopyWith(StampRecord value, $Res Function(StampRecord) _then) = _$StampRecordCopyWithImpl;
@useResult
$Res call({
 int id, int spotId, String spotName, String imagePath, String stampImagePath, DateTime acquiredAt, double latitude, double longitude
});




}
/// @nodoc
class _$StampRecordCopyWithImpl<$Res>
    implements $StampRecordCopyWith<$Res> {
  _$StampRecordCopyWithImpl(this._self, this._then);

  final StampRecord _self;
  final $Res Function(StampRecord) _then;

/// Create a copy of StampRecord
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? spotId = null,Object? spotName = null,Object? imagePath = null,Object? stampImagePath = null,Object? acquiredAt = null,Object? latitude = null,Object? longitude = null,}) {
  return _then(StampRecord(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,spotId: null == spotId ? _self.spotId : spotId // ignore: cast_nullable_to_non_nullable
as int,spotName: null == spotName ? _self.spotName : spotName // ignore: cast_nullable_to_non_nullable
as String,imagePath: null == imagePath ? _self.imagePath : imagePath // ignore: cast_nullable_to_non_nullable
as String,stampImagePath: null == stampImagePath ? _self.stampImagePath : stampImagePath // ignore: cast_nullable_to_non_nullable
as String,acquiredAt: null == acquiredAt ? _self.acquiredAt : acquiredAt // ignore: cast_nullable_to_non_nullable
as DateTime,latitude: null == latitude ? _self.latitude : latitude // ignore: cast_nullable_to_non_nullable
as double,longitude: null == longitude ? _self.longitude : longitude // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [StampRecord].
extension StampRecordPatterns on StampRecord {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StampRecord value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StampRecord() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StampRecord value)  $default,){
final _that = this;
switch (_that) {
case _StampRecord():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StampRecord value)?  $default,){
final _that = this;
switch (_that) {
case _StampRecord() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  int spotId,  String spotName,  String imagePath,  String stampImagePath,  DateTime acquiredAt,  double latitude,  double longitude)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StampRecord() when $default != null:
return $default(_that.id,_that.spotId,_that.spotName,_that.imagePath,_that.stampImagePath,_that.acquiredAt,_that.latitude,_that.longitude);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  int spotId,  String spotName,  String imagePath,  String stampImagePath,  DateTime acquiredAt,  double latitude,  double longitude)  $default,) {final _that = this;
switch (_that) {
case _StampRecord():
return $default(_that.id,_that.spotId,_that.spotName,_that.imagePath,_that.stampImagePath,_that.acquiredAt,_that.latitude,_that.longitude);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  int spotId,  String spotName,  String imagePath,  String stampImagePath,  DateTime acquiredAt,  double latitude,  double longitude)?  $default,) {final _that = this;
switch (_that) {
case _StampRecord() when $default != null:
return $default(_that.id,_that.spotId,_that.spotName,_that.imagePath,_that.stampImagePath,_that.acquiredAt,_that.latitude,_that.longitude);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _StampRecord implements StampRecord {
  const _StampRecord({required this.id, required this.spotId, required this.spotName, required this.imagePath, this.stampImagePath = '', required this.acquiredAt, required this.latitude, required this.longitude});
  factory _StampRecord.fromJson(Map<String, dynamic> json) => _$StampRecordFromJson(json);

@override final  int id;
@override final  int spotId;
@override final  String spotName;
@override final  String imagePath;
@override@JsonKey() final  String stampImagePath;
@override final  DateTime acquiredAt;
@override final  double latitude;
@override final  double longitude;

/// Create a copy of StampRecord
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StampRecordCopyWith<_StampRecord> get copyWith => __$StampRecordCopyWithImpl<_StampRecord>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$StampRecordToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StampRecord&&(identical(other.id, id) || other.id == id)&&(identical(other.spotId, spotId) || other.spotId == spotId)&&(identical(other.spotName, spotName) || other.spotName == spotName)&&(identical(other.imagePath, imagePath) || other.imagePath == imagePath)&&(identical(other.stampImagePath, stampImagePath) || other.stampImagePath == stampImagePath)&&(identical(other.acquiredAt, acquiredAt) || other.acquiredAt == acquiredAt)&&(identical(other.latitude, latitude) || other.latitude == latitude)&&(identical(other.longitude, longitude) || other.longitude == longitude));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,spotId,spotName,imagePath,stampImagePath,acquiredAt,latitude,longitude);
}

@override
String toString() {
    return 'StampRecord(id: $id, spotId: $spotId, spotName: $spotName, imagePath: $imagePath, stampImagePath: $stampImagePath, acquiredAt: $acquiredAt, latitude: $latitude, longitude: $longitude)';
}


}

/// @nodoc
abstract mixin class _$StampRecordCopyWith<$Res> implements $StampRecordCopyWith<$Res> {
  factory _$StampRecordCopyWith(_StampRecord value, $Res Function(_StampRecord) _then) = __$StampRecordCopyWithImpl;
@override @useResult
$Res call({
 int id, int spotId, String spotName, String imagePath, String stampImagePath, DateTime acquiredAt, double latitude, double longitude
});




}
/// @nodoc
class __$StampRecordCopyWithImpl<$Res>
    implements _$StampRecordCopyWith<$Res> {
  __$StampRecordCopyWithImpl(this._self, this._then);

  final _StampRecord _self;
  final $Res Function(_StampRecord) _then;

/// Create a copy of StampRecord
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? spotId = null,Object? spotName = null,Object? imagePath = null,Object? stampImagePath = null,Object? acquiredAt = null,Object? latitude = null,Object? longitude = null,}) {
  return _then(_StampRecord(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,spotId: null == spotId ? _self.spotId : spotId // ignore: cast_nullable_to_non_nullable
as int,spotName: null == spotName ? _self.spotName : spotName // ignore: cast_nullable_to_non_nullable
as String,imagePath: null == imagePath ? _self.imagePath : imagePath // ignore: cast_nullable_to_non_nullable
as String,stampImagePath: null == stampImagePath ? _self.stampImagePath : stampImagePath // ignore: cast_nullable_to_non_nullable
as String,acquiredAt: null == acquiredAt ? _self.acquiredAt : acquiredAt // ignore: cast_nullable_to_non_nullable
as DateTime,latitude: null == latitude ? _self.latitude : latitude // ignore: cast_nullable_to_non_nullable
as double,longitude: null == longitude ? _self.longitude : longitude // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}

// dart format on
