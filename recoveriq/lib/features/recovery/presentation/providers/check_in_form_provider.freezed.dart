// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'check_in_form_provider.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$CheckInFormState {
  DailyCheckIn get draft => throw _privateConstructorUsedError;
  bool get isSaving => throw _privateConstructorUsedError;

  /// Whether the last attempt to save failed.
  bool get saveFailed => throw _privateConstructorUsedError;

  @JsonKey(ignore: true)
  $CheckInFormStateCopyWith<CheckInFormState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CheckInFormStateCopyWith<$Res> {
  factory $CheckInFormStateCopyWith(
          CheckInFormState value, $Res Function(CheckInFormState) then) =
      _$CheckInFormStateCopyWithImpl<$Res, CheckInFormState>;
  @useResult
  $Res call({DailyCheckIn draft, bool isSaving, bool saveFailed});

  $DailyCheckInCopyWith<$Res> get draft;
}

/// @nodoc
class _$CheckInFormStateCopyWithImpl<$Res, $Val extends CheckInFormState>
    implements $CheckInFormStateCopyWith<$Res> {
  _$CheckInFormStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? draft = null,
    Object? isSaving = null,
    Object? saveFailed = null,
  }) {
    return _then(_value.copyWith(
      draft: null == draft
          ? _value.draft
          : draft // ignore: cast_nullable_to_non_nullable
              as DailyCheckIn,
      isSaving: null == isSaving
          ? _value.isSaving
          : isSaving // ignore: cast_nullable_to_non_nullable
              as bool,
      saveFailed: null == saveFailed
          ? _value.saveFailed
          : saveFailed // ignore: cast_nullable_to_non_nullable
              as bool,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $DailyCheckInCopyWith<$Res> get draft {
    return $DailyCheckInCopyWith<$Res>(_value.draft, (value) {
      return _then(_value.copyWith(draft: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$CheckInFormStateImplCopyWith<$Res>
    implements $CheckInFormStateCopyWith<$Res> {
  factory _$$CheckInFormStateImplCopyWith(_$CheckInFormStateImpl value,
          $Res Function(_$CheckInFormStateImpl) then) =
      __$$CheckInFormStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({DailyCheckIn draft, bool isSaving, bool saveFailed});

  @override
  $DailyCheckInCopyWith<$Res> get draft;
}

/// @nodoc
class __$$CheckInFormStateImplCopyWithImpl<$Res>
    extends _$CheckInFormStateCopyWithImpl<$Res, _$CheckInFormStateImpl>
    implements _$$CheckInFormStateImplCopyWith<$Res> {
  __$$CheckInFormStateImplCopyWithImpl(_$CheckInFormStateImpl _value,
      $Res Function(_$CheckInFormStateImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? draft = null,
    Object? isSaving = null,
    Object? saveFailed = null,
  }) {
    return _then(_$CheckInFormStateImpl(
      draft: null == draft
          ? _value.draft
          : draft // ignore: cast_nullable_to_non_nullable
              as DailyCheckIn,
      isSaving: null == isSaving
          ? _value.isSaving
          : isSaving // ignore: cast_nullable_to_non_nullable
              as bool,
      saveFailed: null == saveFailed
          ? _value.saveFailed
          : saveFailed // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc

class _$CheckInFormStateImpl implements _CheckInFormState {
  const _$CheckInFormStateImpl(
      {required this.draft, this.isSaving = false, this.saveFailed = false});

  @override
  final DailyCheckIn draft;
  @override
  @JsonKey()
  final bool isSaving;

  /// Whether the last attempt to save failed.
  @override
  @JsonKey()
  final bool saveFailed;

  @override
  String toString() {
    return 'CheckInFormState(draft: $draft, isSaving: $isSaving, saveFailed: $saveFailed)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CheckInFormStateImpl &&
            (identical(other.draft, draft) || other.draft == draft) &&
            (identical(other.isSaving, isSaving) ||
                other.isSaving == isSaving) &&
            (identical(other.saveFailed, saveFailed) ||
                other.saveFailed == saveFailed));
  }

  @override
  int get hashCode => Object.hash(runtimeType, draft, isSaving, saveFailed);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$CheckInFormStateImplCopyWith<_$CheckInFormStateImpl> get copyWith =>
      __$$CheckInFormStateImplCopyWithImpl<_$CheckInFormStateImpl>(
          this, _$identity);
}

abstract class _CheckInFormState implements CheckInFormState {
  const factory _CheckInFormState(
      {required final DailyCheckIn draft,
      final bool isSaving,
      final bool saveFailed}) = _$CheckInFormStateImpl;

  @override
  DailyCheckIn get draft;
  @override
  bool get isSaving;
  @override

  /// Whether the last attempt to save failed.
  bool get saveFailed;
  @override
  @JsonKey(ignore: true)
  _$$CheckInFormStateImplCopyWith<_$CheckInFormStateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
