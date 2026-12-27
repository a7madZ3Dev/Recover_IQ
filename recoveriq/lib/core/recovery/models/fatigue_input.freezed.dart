// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'fatigue_input.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$FatigueInput {
  String get muscleGroupId => throw _privateConstructorUsedError;
  int get sets => throw _privateConstructorUsedError;
  int get reps => throw _privateConstructorUsedError;
  double get weightKg => throw _privateConstructorUsedError;
  int get rpe => throw _privateConstructorUsedError;

  @JsonKey(ignore: true)
  $FatigueInputCopyWith<FatigueInput> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $FatigueInputCopyWith<$Res> {
  factory $FatigueInputCopyWith(
          FatigueInput value, $Res Function(FatigueInput) then) =
      _$FatigueInputCopyWithImpl<$Res, FatigueInput>;
  @useResult
  $Res call(
      {String muscleGroupId, int sets, int reps, double weightKg, int rpe});
}

/// @nodoc
class _$FatigueInputCopyWithImpl<$Res, $Val extends FatigueInput>
    implements $FatigueInputCopyWith<$Res> {
  _$FatigueInputCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? muscleGroupId = null,
    Object? sets = null,
    Object? reps = null,
    Object? weightKg = null,
    Object? rpe = null,
  }) {
    return _then(_value.copyWith(
      muscleGroupId: null == muscleGroupId
          ? _value.muscleGroupId
          : muscleGroupId // ignore: cast_nullable_to_non_nullable
              as String,
      sets: null == sets
          ? _value.sets
          : sets // ignore: cast_nullable_to_non_nullable
              as int,
      reps: null == reps
          ? _value.reps
          : reps // ignore: cast_nullable_to_non_nullable
              as int,
      weightKg: null == weightKg
          ? _value.weightKg
          : weightKg // ignore: cast_nullable_to_non_nullable
              as double,
      rpe: null == rpe
          ? _value.rpe
          : rpe // ignore: cast_nullable_to_non_nullable
              as int,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$FatigueInputImplCopyWith<$Res>
    implements $FatigueInputCopyWith<$Res> {
  factory _$$FatigueInputImplCopyWith(
          _$FatigueInputImpl value, $Res Function(_$FatigueInputImpl) then) =
      __$$FatigueInputImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String muscleGroupId, int sets, int reps, double weightKg, int rpe});
}

/// @nodoc
class __$$FatigueInputImplCopyWithImpl<$Res>
    extends _$FatigueInputCopyWithImpl<$Res, _$FatigueInputImpl>
    implements _$$FatigueInputImplCopyWith<$Res> {
  __$$FatigueInputImplCopyWithImpl(
      _$FatigueInputImpl _value, $Res Function(_$FatigueInputImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? muscleGroupId = null,
    Object? sets = null,
    Object? reps = null,
    Object? weightKg = null,
    Object? rpe = null,
  }) {
    return _then(_$FatigueInputImpl(
      muscleGroupId: null == muscleGroupId
          ? _value.muscleGroupId
          : muscleGroupId // ignore: cast_nullable_to_non_nullable
              as String,
      sets: null == sets
          ? _value.sets
          : sets // ignore: cast_nullable_to_non_nullable
              as int,
      reps: null == reps
          ? _value.reps
          : reps // ignore: cast_nullable_to_non_nullable
              as int,
      weightKg: null == weightKg
          ? _value.weightKg
          : weightKg // ignore: cast_nullable_to_non_nullable
              as double,
      rpe: null == rpe
          ? _value.rpe
          : rpe // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class _$FatigueInputImpl implements _FatigueInput {
  const _$FatigueInputImpl(
      {required this.muscleGroupId,
      required this.sets,
      required this.reps,
      required this.weightKg,
      required this.rpe});

  @override
  final String muscleGroupId;
  @override
  final int sets;
  @override
  final int reps;
  @override
  final double weightKg;
  @override
  final int rpe;

  @override
  String toString() {
    return 'FatigueInput(muscleGroupId: $muscleGroupId, sets: $sets, reps: $reps, weightKg: $weightKg, rpe: $rpe)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$FatigueInputImpl &&
            (identical(other.muscleGroupId, muscleGroupId) ||
                other.muscleGroupId == muscleGroupId) &&
            (identical(other.sets, sets) || other.sets == sets) &&
            (identical(other.reps, reps) || other.reps == reps) &&
            (identical(other.weightKg, weightKg) ||
                other.weightKg == weightKg) &&
            (identical(other.rpe, rpe) || other.rpe == rpe));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, muscleGroupId, sets, reps, weightKg, rpe);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$FatigueInputImplCopyWith<_$FatigueInputImpl> get copyWith =>
      __$$FatigueInputImplCopyWithImpl<_$FatigueInputImpl>(this, _$identity);
}

abstract class _FatigueInput implements FatigueInput {
  const factory _FatigueInput(
      {required final String muscleGroupId,
      required final int sets,
      required final int reps,
      required final double weightKg,
      required final int rpe}) = _$FatigueInputImpl;

  @override
  String get muscleGroupId;
  @override
  int get sets;
  @override
  int get reps;
  @override
  double get weightKg;
  @override
  int get rpe;
  @override
  @JsonKey(ignore: true)
  _$$FatigueInputImplCopyWith<_$FatigueInputImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
