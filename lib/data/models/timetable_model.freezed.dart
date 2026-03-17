// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'timetable_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

TimetableModel _$TimetableModelFromJson(Map<String, dynamic> json) {
  return _TimetableModel.fromJson(json);
}

/// @nodoc
mixin _$TimetableModel {
  String get id => throw _privateConstructorUsedError;
  String get parkingSpotId => throw _privateConstructorUsedError;
  String get weekDay => throw _privateConstructorUsedError;
  String get openTime => throw _privateConstructorUsedError;
  String get closeTime => throw _privateConstructorUsedError;

  /// Serializes this TimetableModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of TimetableModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $TimetableModelCopyWith<TimetableModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TimetableModelCopyWith<$Res> {
  factory $TimetableModelCopyWith(
    TimetableModel value,
    $Res Function(TimetableModel) then,
  ) = _$TimetableModelCopyWithImpl<$Res, TimetableModel>;
  @useResult
  $Res call({
    String id,
    String parkingSpotId,
    String weekDay,
    String openTime,
    String closeTime,
  });
}

/// @nodoc
class _$TimetableModelCopyWithImpl<$Res, $Val extends TimetableModel>
    implements $TimetableModelCopyWith<$Res> {
  _$TimetableModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of TimetableModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? parkingSpotId = null,
    Object? weekDay = null,
    Object? openTime = null,
    Object? closeTime = null,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            parkingSpotId: null == parkingSpotId
                ? _value.parkingSpotId
                : parkingSpotId // ignore: cast_nullable_to_non_nullable
                      as String,
            weekDay: null == weekDay
                ? _value.weekDay
                : weekDay // ignore: cast_nullable_to_non_nullable
                      as String,
            openTime: null == openTime
                ? _value.openTime
                : openTime // ignore: cast_nullable_to_non_nullable
                      as String,
            closeTime: null == closeTime
                ? _value.closeTime
                : closeTime // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$TimetableModelImplCopyWith<$Res>
    implements $TimetableModelCopyWith<$Res> {
  factory _$$TimetableModelImplCopyWith(
    _$TimetableModelImpl value,
    $Res Function(_$TimetableModelImpl) then,
  ) = __$$TimetableModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String parkingSpotId,
    String weekDay,
    String openTime,
    String closeTime,
  });
}

/// @nodoc
class __$$TimetableModelImplCopyWithImpl<$Res>
    extends _$TimetableModelCopyWithImpl<$Res, _$TimetableModelImpl>
    implements _$$TimetableModelImplCopyWith<$Res> {
  __$$TimetableModelImplCopyWithImpl(
    _$TimetableModelImpl _value,
    $Res Function(_$TimetableModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of TimetableModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? parkingSpotId = null,
    Object? weekDay = null,
    Object? openTime = null,
    Object? closeTime = null,
  }) {
    return _then(
      _$TimetableModelImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        parkingSpotId: null == parkingSpotId
            ? _value.parkingSpotId
            : parkingSpotId // ignore: cast_nullable_to_non_nullable
                  as String,
        weekDay: null == weekDay
            ? _value.weekDay
            : weekDay // ignore: cast_nullable_to_non_nullable
                  as String,
        openTime: null == openTime
            ? _value.openTime
            : openTime // ignore: cast_nullable_to_non_nullable
                  as String,
        closeTime: null == closeTime
            ? _value.closeTime
            : closeTime // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$TimetableModelImpl implements _TimetableModel {
  const _$TimetableModelImpl({
    required this.id,
    required this.parkingSpotId,
    required this.weekDay,
    required this.openTime,
    required this.closeTime,
  });

  factory _$TimetableModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$TimetableModelImplFromJson(json);

  @override
  final String id;
  @override
  final String parkingSpotId;
  @override
  final String weekDay;
  @override
  final String openTime;
  @override
  final String closeTime;

  @override
  String toString() {
    return 'TimetableModel(id: $id, parkingSpotId: $parkingSpotId, weekDay: $weekDay, openTime: $openTime, closeTime: $closeTime)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TimetableModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.parkingSpotId, parkingSpotId) ||
                other.parkingSpotId == parkingSpotId) &&
            (identical(other.weekDay, weekDay) || other.weekDay == weekDay) &&
            (identical(other.openTime, openTime) ||
                other.openTime == openTime) &&
            (identical(other.closeTime, closeTime) ||
                other.closeTime == closeTime));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, id, parkingSpotId, weekDay, openTime, closeTime);

  /// Create a copy of TimetableModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TimetableModelImplCopyWith<_$TimetableModelImpl> get copyWith =>
      __$$TimetableModelImplCopyWithImpl<_$TimetableModelImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$TimetableModelImplToJson(this);
  }
}

abstract class _TimetableModel implements TimetableModel {
  const factory _TimetableModel({
    required final String id,
    required final String parkingSpotId,
    required final String weekDay,
    required final String openTime,
    required final String closeTime,
  }) = _$TimetableModelImpl;

  factory _TimetableModel.fromJson(Map<String, dynamic> json) =
      _$TimetableModelImpl.fromJson;

  @override
  String get id;
  @override
  String get parkingSpotId;
  @override
  String get weekDay;
  @override
  String get openTime;
  @override
  String get closeTime;

  /// Create a copy of TimetableModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TimetableModelImplCopyWith<_$TimetableModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
