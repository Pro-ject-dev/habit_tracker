// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'habit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Habit {

 String get id; String get title; String get description; DateTime get createdAt; List<DateTime> get completedDates; HabitFrequency get frequency; List<int> get targetWeekdays; int get targetCountPerDay;
/// Create a copy of Habit
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HabitCopyWith<Habit> get copyWith => _$HabitCopyWithImpl<Habit>(this as Habit, _$identity);

  /// Serializes this Habit to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Habit&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.description, description) || other.description == description)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&const DeepCollectionEquality().equals(other.completedDates, completedDates)&&(identical(other.frequency, frequency) || other.frequency == frequency)&&const DeepCollectionEquality().equals(other.targetWeekdays, targetWeekdays)&&(identical(other.targetCountPerDay, targetCountPerDay) || other.targetCountPerDay == targetCountPerDay));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,title,description,createdAt,const DeepCollectionEquality().hash(completedDates),frequency,const DeepCollectionEquality().hash(targetWeekdays),targetCountPerDay);

@override
String toString() {
  return 'Habit(id: $id, title: $title, description: $description, createdAt: $createdAt, completedDates: $completedDates, frequency: $frequency, targetWeekdays: $targetWeekdays, targetCountPerDay: $targetCountPerDay)';
}


}

/// @nodoc
abstract mixin class $HabitCopyWith<$Res>  {
  factory $HabitCopyWith(Habit value, $Res Function(Habit) _then) = _$HabitCopyWithImpl;
@useResult
$Res call({
 String id, String title, String description, DateTime createdAt, List<DateTime> completedDates, HabitFrequency frequency, List<int> targetWeekdays, int targetCountPerDay
});




}
/// @nodoc
class _$HabitCopyWithImpl<$Res>
    implements $HabitCopyWith<$Res> {
  _$HabitCopyWithImpl(this._self, this._then);

  final Habit _self;
  final $Res Function(Habit) _then;

/// Create a copy of Habit
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? description = null,Object? createdAt = null,Object? completedDates = null,Object? frequency = null,Object? targetWeekdays = null,Object? targetCountPerDay = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,completedDates: null == completedDates ? _self.completedDates : completedDates // ignore: cast_nullable_to_non_nullable
as List<DateTime>,frequency: null == frequency ? _self.frequency : frequency // ignore: cast_nullable_to_non_nullable
as HabitFrequency,targetWeekdays: null == targetWeekdays ? _self.targetWeekdays : targetWeekdays // ignore: cast_nullable_to_non_nullable
as List<int>,targetCountPerDay: null == targetCountPerDay ? _self.targetCountPerDay : targetCountPerDay // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [Habit].
extension HabitPatterns on Habit {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Habit value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Habit() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Habit value)  $default,){
final _that = this;
switch (_that) {
case _Habit():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Habit value)?  $default,){
final _that = this;
switch (_that) {
case _Habit() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String title,  String description,  DateTime createdAt,  List<DateTime> completedDates,  HabitFrequency frequency,  List<int> targetWeekdays,  int targetCountPerDay)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Habit() when $default != null:
return $default(_that.id,_that.title,_that.description,_that.createdAt,_that.completedDates,_that.frequency,_that.targetWeekdays,_that.targetCountPerDay);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String title,  String description,  DateTime createdAt,  List<DateTime> completedDates,  HabitFrequency frequency,  List<int> targetWeekdays,  int targetCountPerDay)  $default,) {final _that = this;
switch (_that) {
case _Habit():
return $default(_that.id,_that.title,_that.description,_that.createdAt,_that.completedDates,_that.frequency,_that.targetWeekdays,_that.targetCountPerDay);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String title,  String description,  DateTime createdAt,  List<DateTime> completedDates,  HabitFrequency frequency,  List<int> targetWeekdays,  int targetCountPerDay)?  $default,) {final _that = this;
switch (_that) {
case _Habit() when $default != null:
return $default(_that.id,_that.title,_that.description,_that.createdAt,_that.completedDates,_that.frequency,_that.targetWeekdays,_that.targetCountPerDay);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Habit extends Habit {
  const _Habit({required this.id, required this.title, this.description = '', required this.createdAt, final  List<DateTime> completedDates = const [], this.frequency = HabitFrequency.daily, final  List<int> targetWeekdays = const [], this.targetCountPerDay = 1}): _completedDates = completedDates,_targetWeekdays = targetWeekdays,super._();
  factory _Habit.fromJson(Map<String, dynamic> json) => _$HabitFromJson(json);

@override final  String id;
@override final  String title;
@override@JsonKey() final  String description;
@override final  DateTime createdAt;
 final  List<DateTime> _completedDates;
@override@JsonKey() List<DateTime> get completedDates {
  if (_completedDates is EqualUnmodifiableListView) return _completedDates;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_completedDates);
}

@override@JsonKey() final  HabitFrequency frequency;
 final  List<int> _targetWeekdays;
@override@JsonKey() List<int> get targetWeekdays {
  if (_targetWeekdays is EqualUnmodifiableListView) return _targetWeekdays;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_targetWeekdays);
}

@override@JsonKey() final  int targetCountPerDay;

/// Create a copy of Habit
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HabitCopyWith<_Habit> get copyWith => __$HabitCopyWithImpl<_Habit>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$HabitToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Habit&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.description, description) || other.description == description)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&const DeepCollectionEquality().equals(other._completedDates, _completedDates)&&(identical(other.frequency, frequency) || other.frequency == frequency)&&const DeepCollectionEquality().equals(other._targetWeekdays, _targetWeekdays)&&(identical(other.targetCountPerDay, targetCountPerDay) || other.targetCountPerDay == targetCountPerDay));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,title,description,createdAt,const DeepCollectionEquality().hash(_completedDates),frequency,const DeepCollectionEquality().hash(_targetWeekdays),targetCountPerDay);

@override
String toString() {
  return 'Habit(id: $id, title: $title, description: $description, createdAt: $createdAt, completedDates: $completedDates, frequency: $frequency, targetWeekdays: $targetWeekdays, targetCountPerDay: $targetCountPerDay)';
}


}

/// @nodoc
abstract mixin class _$HabitCopyWith<$Res> implements $HabitCopyWith<$Res> {
  factory _$HabitCopyWith(_Habit value, $Res Function(_Habit) _then) = __$HabitCopyWithImpl;
@override @useResult
$Res call({
 String id, String title, String description, DateTime createdAt, List<DateTime> completedDates, HabitFrequency frequency, List<int> targetWeekdays, int targetCountPerDay
});




}
/// @nodoc
class __$HabitCopyWithImpl<$Res>
    implements _$HabitCopyWith<$Res> {
  __$HabitCopyWithImpl(this._self, this._then);

  final _Habit _self;
  final $Res Function(_Habit) _then;

/// Create a copy of Habit
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? description = null,Object? createdAt = null,Object? completedDates = null,Object? frequency = null,Object? targetWeekdays = null,Object? targetCountPerDay = null,}) {
  return _then(_Habit(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,completedDates: null == completedDates ? _self._completedDates : completedDates // ignore: cast_nullable_to_non_nullable
as List<DateTime>,frequency: null == frequency ? _self.frequency : frequency // ignore: cast_nullable_to_non_nullable
as HabitFrequency,targetWeekdays: null == targetWeekdays ? _self._targetWeekdays : targetWeekdays // ignore: cast_nullable_to_non_nullable
as List<int>,targetCountPerDay: null == targetCountPerDay ? _self.targetCountPerDay : targetCountPerDay // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
