// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'exercise.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$Exercise {
  String get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;

  /// Receives 100% of the fatigue stimulus.
  String get primaryMuscleGroupId => throw _privateConstructorUsedError;

  /// Each receives 50% of the stimulus.
  List<String> get secondaryMuscleGroupIds =>
      throw _privateConstructorUsedError;

  @JsonKey(ignore: true)
  $ExerciseCopyWith<Exercise> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ExerciseCopyWith<$Res> {
  factory $ExerciseCopyWith(Exercise value, $Res Function(Exercise) then) =
      _$ExerciseCopyWithImpl<$Res, Exercise>;
  @useResult
  $Res call(
      {String id,
      String name,
      String primaryMuscleGroupId,
      List<String> secondaryMuscleGroupIds});
}

/// @nodoc
class _$ExerciseCopyWithImpl<$Res, $Val extends Exercise>
    implements $ExerciseCopyWith<$Res> {
  _$ExerciseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? primaryMuscleGroupId = null,
    Object? secondaryMuscleGroupIds = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      primaryMuscleGroupId: null == primaryMuscleGroupId
          ? _value.primaryMuscleGroupId
          : primaryMuscleGroupId // ignore: cast_nullable_to_non_nullable
              as String,
      secondaryMuscleGroupIds: null == secondaryMuscleGroupIds
          ? _value.secondaryMuscleGroupIds
          : secondaryMuscleGroupIds // ignore: cast_nullable_to_non_nullable
              as List<String>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ExerciseImplCopyWith<$Res>
    implements $ExerciseCopyWith<$Res> {
  factory _$$ExerciseImplCopyWith(
          _$ExerciseImpl value, $Res Function(_$ExerciseImpl) then) =
      __$$ExerciseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String name,
      String primaryMuscleGroupId,
      List<String> secondaryMuscleGroupIds});
}

/// @nodoc
class __$$ExerciseImplCopyWithImpl<$Res>
    extends _$ExerciseCopyWithImpl<$Res, _$ExerciseImpl>
    implements _$$ExerciseImplCopyWith<$Res> {
  __$$ExerciseImplCopyWithImpl(
      _$ExerciseImpl _value, $Res Function(_$ExerciseImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? primaryMuscleGroupId = null,
    Object? secondaryMuscleGroupIds = null,
  }) {
    return _then(_$ExerciseImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      primaryMuscleGroupId: null == primaryMuscleGroupId
          ? _value.primaryMuscleGroupId
          : primaryMuscleGroupId // ignore: cast_nullable_to_non_nullable
              as String,
      secondaryMuscleGroupIds: null == secondaryMuscleGroupIds
          ? _value._secondaryMuscleGroupIds
          : secondaryMuscleGroupIds // ignore: cast_nullable_to_non_nullable
              as List<String>,
    ));
  }
}

/// @nodoc

class _$ExerciseImpl implements _Exercise {
  const _$ExerciseImpl(
      {required this.id,
      required this.name,
      required this.primaryMuscleGroupId,
      final List<String> secondaryMuscleGroupIds = const <String>[]})
      : _secondaryMuscleGroupIds = secondaryMuscleGroupIds;

  @override
  final String id;
  @override
  final String name;

  /// Receives 100% of the fatigue stimulus.
  @override
  final String primaryMuscleGroupId;

  /// Each receives 50% of the stimulus.
  final List<String> _secondaryMuscleGroupIds;

  /// Each receives 50% of the stimulus.
  @override
  @JsonKey()
  List<String> get secondaryMuscleGroupIds {
    if (_secondaryMuscleGroupIds is EqualUnmodifiableListView)
      return _secondaryMuscleGroupIds;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_secondaryMuscleGroupIds);
  }

  @override
  String toString() {
    return 'Exercise(id: $id, name: $name, primaryMuscleGroupId: $primaryMuscleGroupId, secondaryMuscleGroupIds: $secondaryMuscleGroupIds)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ExerciseImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.primaryMuscleGroupId, primaryMuscleGroupId) ||
                other.primaryMuscleGroupId == primaryMuscleGroupId) &&
            const DeepCollectionEquality().equals(
                other._secondaryMuscleGroupIds, _secondaryMuscleGroupIds));
  }

  @override
  int get hashCode => Object.hash(runtimeType, id, name, primaryMuscleGroupId,
      const DeepCollectionEquality().hash(_secondaryMuscleGroupIds));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ExerciseImplCopyWith<_$ExerciseImpl> get copyWith =>
      __$$ExerciseImplCopyWithImpl<_$ExerciseImpl>(this, _$identity);
}

abstract class _Exercise implements Exercise {
  const factory _Exercise(
      {required final String id,
      required final String name,
      required final String primaryMuscleGroupId,
      final List<String> secondaryMuscleGroupIds}) = _$ExerciseImpl;

  @override
  String get id;
  @override
  String get name;
  @override

  /// Receives 100% of the fatigue stimulus.
  String get primaryMuscleGroupId;
  @override

  /// Each receives 50% of the stimulus.
  List<String> get secondaryMuscleGroupIds;
  @override
  @JsonKey(ignore: true)
  _$$ExerciseImplCopyWith<_$ExerciseImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
