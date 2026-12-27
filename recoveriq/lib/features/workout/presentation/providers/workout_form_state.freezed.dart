// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'workout_form_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$DraftSet {
  String get exerciseId => throw _privateConstructorUsedError;
  int get sets => throw _privateConstructorUsedError;
  int get reps => throw _privateConstructorUsedError;
  double get weightKg => throw _privateConstructorUsedError;
  int get rpe => throw _privateConstructorUsedError;

  @JsonKey(ignore: true)
  $DraftSetCopyWith<DraftSet> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DraftSetCopyWith<$Res> {
  factory $DraftSetCopyWith(DraftSet value, $Res Function(DraftSet) then) =
      _$DraftSetCopyWithImpl<$Res, DraftSet>;
  @useResult
  $Res call({String exerciseId, int sets, int reps, double weightKg, int rpe});
}

/// @nodoc
class _$DraftSetCopyWithImpl<$Res, $Val extends DraftSet>
    implements $DraftSetCopyWith<$Res> {
  _$DraftSetCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? exerciseId = null,
    Object? sets = null,
    Object? reps = null,
    Object? weightKg = null,
    Object? rpe = null,
  }) {
    return _then(_value.copyWith(
      exerciseId: null == exerciseId
          ? _value.exerciseId
          : exerciseId // ignore: cast_nullable_to_non_nullable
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
abstract class _$$DraftSetImplCopyWith<$Res>
    implements $DraftSetCopyWith<$Res> {
  factory _$$DraftSetImplCopyWith(
          _$DraftSetImpl value, $Res Function(_$DraftSetImpl) then) =
      __$$DraftSetImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String exerciseId, int sets, int reps, double weightKg, int rpe});
}

/// @nodoc
class __$$DraftSetImplCopyWithImpl<$Res>
    extends _$DraftSetCopyWithImpl<$Res, _$DraftSetImpl>
    implements _$$DraftSetImplCopyWith<$Res> {
  __$$DraftSetImplCopyWithImpl(
      _$DraftSetImpl _value, $Res Function(_$DraftSetImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? exerciseId = null,
    Object? sets = null,
    Object? reps = null,
    Object? weightKg = null,
    Object? rpe = null,
  }) {
    return _then(_$DraftSetImpl(
      exerciseId: null == exerciseId
          ? _value.exerciseId
          : exerciseId // ignore: cast_nullable_to_non_nullable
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

class _$DraftSetImpl implements _DraftSet {
  const _$DraftSetImpl(
      {required this.exerciseId,
      required this.sets,
      required this.reps,
      required this.weightKg,
      required this.rpe});

  @override
  final String exerciseId;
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
    return 'DraftSet(exerciseId: $exerciseId, sets: $sets, reps: $reps, weightKg: $weightKg, rpe: $rpe)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DraftSetImpl &&
            (identical(other.exerciseId, exerciseId) ||
                other.exerciseId == exerciseId) &&
            (identical(other.sets, sets) || other.sets == sets) &&
            (identical(other.reps, reps) || other.reps == reps) &&
            (identical(other.weightKg, weightKg) ||
                other.weightKg == weightKg) &&
            (identical(other.rpe, rpe) || other.rpe == rpe));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, exerciseId, sets, reps, weightKg, rpe);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$DraftSetImplCopyWith<_$DraftSetImpl> get copyWith =>
      __$$DraftSetImplCopyWithImpl<_$DraftSetImpl>(this, _$identity);
}

abstract class _DraftSet implements DraftSet {
  const factory _DraftSet(
      {required final String exerciseId,
      required final int sets,
      required final int reps,
      required final double weightKg,
      required final int rpe}) = _$DraftSetImpl;

  @override
  String get exerciseId;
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
  _$$DraftSetImplCopyWith<_$DraftSetImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
mixin _$WorkoutFormState {
  DateTime get performedAt => throw _privateConstructorUsedError;
  List<DraftSet> get sets => throw _privateConstructorUsedError;
  String? get notes => throw _privateConstructorUsedError;
  bool get isSaving => throw _privateConstructorUsedError;

  @JsonKey(ignore: true)
  $WorkoutFormStateCopyWith<WorkoutFormState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WorkoutFormStateCopyWith<$Res> {
  factory $WorkoutFormStateCopyWith(
          WorkoutFormState value, $Res Function(WorkoutFormState) then) =
      _$WorkoutFormStateCopyWithImpl<$Res, WorkoutFormState>;
  @useResult
  $Res call(
      {DateTime performedAt,
      List<DraftSet> sets,
      String? notes,
      bool isSaving});
}

/// @nodoc
class _$WorkoutFormStateCopyWithImpl<$Res, $Val extends WorkoutFormState>
    implements $WorkoutFormStateCopyWith<$Res> {
  _$WorkoutFormStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? performedAt = null,
    Object? sets = null,
    Object? notes = freezed,
    Object? isSaving = null,
  }) {
    return _then(_value.copyWith(
      performedAt: null == performedAt
          ? _value.performedAt
          : performedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      sets: null == sets
          ? _value.sets
          : sets // ignore: cast_nullable_to_non_nullable
              as List<DraftSet>,
      notes: freezed == notes
          ? _value.notes
          : notes // ignore: cast_nullable_to_non_nullable
              as String?,
      isSaving: null == isSaving
          ? _value.isSaving
          : isSaving // ignore: cast_nullable_to_non_nullable
              as bool,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$WorkoutFormStateImplCopyWith<$Res>
    implements $WorkoutFormStateCopyWith<$Res> {
  factory _$$WorkoutFormStateImplCopyWith(_$WorkoutFormStateImpl value,
          $Res Function(_$WorkoutFormStateImpl) then) =
      __$$WorkoutFormStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {DateTime performedAt,
      List<DraftSet> sets,
      String? notes,
      bool isSaving});
}

/// @nodoc
class __$$WorkoutFormStateImplCopyWithImpl<$Res>
    extends _$WorkoutFormStateCopyWithImpl<$Res, _$WorkoutFormStateImpl>
    implements _$$WorkoutFormStateImplCopyWith<$Res> {
  __$$WorkoutFormStateImplCopyWithImpl(_$WorkoutFormStateImpl _value,
      $Res Function(_$WorkoutFormStateImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? performedAt = null,
    Object? sets = null,
    Object? notes = freezed,
    Object? isSaving = null,
  }) {
    return _then(_$WorkoutFormStateImpl(
      performedAt: null == performedAt
          ? _value.performedAt
          : performedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      sets: null == sets
          ? _value._sets
          : sets // ignore: cast_nullable_to_non_nullable
              as List<DraftSet>,
      notes: freezed == notes
          ? _value.notes
          : notes // ignore: cast_nullable_to_non_nullable
              as String?,
      isSaving: null == isSaving
          ? _value.isSaving
          : isSaving // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc

class _$WorkoutFormStateImpl implements _WorkoutFormState {
  const _$WorkoutFormStateImpl(
      {required this.performedAt,
      final List<DraftSet> sets = const <DraftSet>[],
      this.notes,
      this.isSaving = false})
      : _sets = sets;

  @override
  final DateTime performedAt;
  final List<DraftSet> _sets;
  @override
  @JsonKey()
  List<DraftSet> get sets {
    if (_sets is EqualUnmodifiableListView) return _sets;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_sets);
  }

  @override
  final String? notes;
  @override
  @JsonKey()
  final bool isSaving;

  @override
  String toString() {
    return 'WorkoutFormState(performedAt: $performedAt, sets: $sets, notes: $notes, isSaving: $isSaving)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WorkoutFormStateImpl &&
            (identical(other.performedAt, performedAt) ||
                other.performedAt == performedAt) &&
            const DeepCollectionEquality().equals(other._sets, _sets) &&
            (identical(other.notes, notes) || other.notes == notes) &&
            (identical(other.isSaving, isSaving) ||
                other.isSaving == isSaving));
  }

  @override
  int get hashCode => Object.hash(runtimeType, performedAt,
      const DeepCollectionEquality().hash(_sets), notes, isSaving);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$WorkoutFormStateImplCopyWith<_$WorkoutFormStateImpl> get copyWith =>
      __$$WorkoutFormStateImplCopyWithImpl<_$WorkoutFormStateImpl>(
          this, _$identity);
}

abstract class _WorkoutFormState implements WorkoutFormState {
  const factory _WorkoutFormState(
      {required final DateTime performedAt,
      final List<DraftSet> sets,
      final String? notes,
      final bool isSaving}) = _$WorkoutFormStateImpl;

  @override
  DateTime get performedAt;
  @override
  List<DraftSet> get sets;
  @override
  String? get notes;
  @override
  bool get isSaving;
  @override
  @JsonKey(ignore: true)
  _$$WorkoutFormStateImplCopyWith<_$WorkoutFormStateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
