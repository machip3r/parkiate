// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'parking_crew_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

ParkingCrewModel _$ParkingCrewModelFromJson(Map<String, dynamic> json) {
  return _ParkingCrewModel.fromJson(json);
}

/// @nodoc
mixin _$ParkingCrewModel {
  String get parkingId => throw _privateConstructorUsedError;
  String get userId => throw _privateConstructorUsedError;
  String get roleId => throw _privateConstructorUsedError;

  /// Serializes this ParkingCrewModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ParkingCrewModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ParkingCrewModelCopyWith<ParkingCrewModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ParkingCrewModelCopyWith<$Res> {
  factory $ParkingCrewModelCopyWith(
    ParkingCrewModel value,
    $Res Function(ParkingCrewModel) then,
  ) = _$ParkingCrewModelCopyWithImpl<$Res, ParkingCrewModel>;
  @useResult
  $Res call({String parkingId, String userId, String roleId});
}

/// @nodoc
class _$ParkingCrewModelCopyWithImpl<$Res, $Val extends ParkingCrewModel>
    implements $ParkingCrewModelCopyWith<$Res> {
  _$ParkingCrewModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ParkingCrewModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? parkingId = null,
    Object? userId = null,
    Object? roleId = null,
  }) {
    return _then(
      _value.copyWith(
            parkingId: null == parkingId
                ? _value.parkingId
                : parkingId // ignore: cast_nullable_to_non_nullable
                      as String,
            userId: null == userId
                ? _value.userId
                : userId // ignore: cast_nullable_to_non_nullable
                      as String,
            roleId: null == roleId
                ? _value.roleId
                : roleId // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ParkingCrewModelImplCopyWith<$Res>
    implements $ParkingCrewModelCopyWith<$Res> {
  factory _$$ParkingCrewModelImplCopyWith(
    _$ParkingCrewModelImpl value,
    $Res Function(_$ParkingCrewModelImpl) then,
  ) = __$$ParkingCrewModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String parkingId, String userId, String roleId});
}

/// @nodoc
class __$$ParkingCrewModelImplCopyWithImpl<$Res>
    extends _$ParkingCrewModelCopyWithImpl<$Res, _$ParkingCrewModelImpl>
    implements _$$ParkingCrewModelImplCopyWith<$Res> {
  __$$ParkingCrewModelImplCopyWithImpl(
    _$ParkingCrewModelImpl _value,
    $Res Function(_$ParkingCrewModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ParkingCrewModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? parkingId = null,
    Object? userId = null,
    Object? roleId = null,
  }) {
    return _then(
      _$ParkingCrewModelImpl(
        parkingId: null == parkingId
            ? _value.parkingId
            : parkingId // ignore: cast_nullable_to_non_nullable
                  as String,
        userId: null == userId
            ? _value.userId
            : userId // ignore: cast_nullable_to_non_nullable
                  as String,
        roleId: null == roleId
            ? _value.roleId
            : roleId // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ParkingCrewModelImpl implements _ParkingCrewModel {
  const _$ParkingCrewModelImpl({
    required this.parkingId,
    required this.userId,
    required this.roleId,
  });

  factory _$ParkingCrewModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$ParkingCrewModelImplFromJson(json);

  @override
  final String parkingId;
  @override
  final String userId;
  @override
  final String roleId;

  @override
  String toString() {
    return 'ParkingCrewModel(parkingId: $parkingId, userId: $userId, roleId: $roleId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ParkingCrewModelImpl &&
            (identical(other.parkingId, parkingId) ||
                other.parkingId == parkingId) &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.roleId, roleId) || other.roleId == roleId));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, parkingId, userId, roleId);

  /// Create a copy of ParkingCrewModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ParkingCrewModelImplCopyWith<_$ParkingCrewModelImpl> get copyWith =>
      __$$ParkingCrewModelImplCopyWithImpl<_$ParkingCrewModelImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$ParkingCrewModelImplToJson(this);
  }
}

abstract class _ParkingCrewModel implements ParkingCrewModel {
  const factory _ParkingCrewModel({
    required final String parkingId,
    required final String userId,
    required final String roleId,
  }) = _$ParkingCrewModelImpl;

  factory _ParkingCrewModel.fromJson(Map<String, dynamic> json) =
      _$ParkingCrewModelImpl.fromJson;

  @override
  String get parkingId;
  @override
  String get userId;
  @override
  String get roleId;

  /// Create a copy of ParkingCrewModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ParkingCrewModelImplCopyWith<_$ParkingCrewModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
