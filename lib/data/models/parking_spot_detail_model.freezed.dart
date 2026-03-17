// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'parking_spot_detail_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

ParkingSpotDetailModel _$ParkingSpotDetailModelFromJson(
  Map<String, dynamic> json,
) {
  return _ParkingSpotDetailModel.fromJson(json);
}

/// @nodoc
mixin _$ParkingSpotDetailModel {
  String get parkingSpotId => throw _privateConstructorUsedError;
  String get amenityId => throw _privateConstructorUsedError;
  String get status => throw _privateConstructorUsedError;

  /// Serializes this ParkingSpotDetailModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ParkingSpotDetailModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ParkingSpotDetailModelCopyWith<ParkingSpotDetailModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ParkingSpotDetailModelCopyWith<$Res> {
  factory $ParkingSpotDetailModelCopyWith(
    ParkingSpotDetailModel value,
    $Res Function(ParkingSpotDetailModel) then,
  ) = _$ParkingSpotDetailModelCopyWithImpl<$Res, ParkingSpotDetailModel>;
  @useResult
  $Res call({String parkingSpotId, String amenityId, String status});
}

/// @nodoc
class _$ParkingSpotDetailModelCopyWithImpl<
  $Res,
  $Val extends ParkingSpotDetailModel
>
    implements $ParkingSpotDetailModelCopyWith<$Res> {
  _$ParkingSpotDetailModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ParkingSpotDetailModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? parkingSpotId = null,
    Object? amenityId = null,
    Object? status = null,
  }) {
    return _then(
      _value.copyWith(
            parkingSpotId: null == parkingSpotId
                ? _value.parkingSpotId
                : parkingSpotId // ignore: cast_nullable_to_non_nullable
                      as String,
            amenityId: null == amenityId
                ? _value.amenityId
                : amenityId // ignore: cast_nullable_to_non_nullable
                      as String,
            status: null == status
                ? _value.status
                : status // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ParkingSpotDetailModelImplCopyWith<$Res>
    implements $ParkingSpotDetailModelCopyWith<$Res> {
  factory _$$ParkingSpotDetailModelImplCopyWith(
    _$ParkingSpotDetailModelImpl value,
    $Res Function(_$ParkingSpotDetailModelImpl) then,
  ) = __$$ParkingSpotDetailModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String parkingSpotId, String amenityId, String status});
}

/// @nodoc
class __$$ParkingSpotDetailModelImplCopyWithImpl<$Res>
    extends
        _$ParkingSpotDetailModelCopyWithImpl<$Res, _$ParkingSpotDetailModelImpl>
    implements _$$ParkingSpotDetailModelImplCopyWith<$Res> {
  __$$ParkingSpotDetailModelImplCopyWithImpl(
    _$ParkingSpotDetailModelImpl _value,
    $Res Function(_$ParkingSpotDetailModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ParkingSpotDetailModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? parkingSpotId = null,
    Object? amenityId = null,
    Object? status = null,
  }) {
    return _then(
      _$ParkingSpotDetailModelImpl(
        parkingSpotId: null == parkingSpotId
            ? _value.parkingSpotId
            : parkingSpotId // ignore: cast_nullable_to_non_nullable
                  as String,
        amenityId: null == amenityId
            ? _value.amenityId
            : amenityId // ignore: cast_nullable_to_non_nullable
                  as String,
        status: null == status
            ? _value.status
            : status // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ParkingSpotDetailModelImpl implements _ParkingSpotDetailModel {
  const _$ParkingSpotDetailModelImpl({
    required this.parkingSpotId,
    required this.amenityId,
    required this.status,
  });

  factory _$ParkingSpotDetailModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$ParkingSpotDetailModelImplFromJson(json);

  @override
  final String parkingSpotId;
  @override
  final String amenityId;
  @override
  final String status;

  @override
  String toString() {
    return 'ParkingSpotDetailModel(parkingSpotId: $parkingSpotId, amenityId: $amenityId, status: $status)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ParkingSpotDetailModelImpl &&
            (identical(other.parkingSpotId, parkingSpotId) ||
                other.parkingSpotId == parkingSpotId) &&
            (identical(other.amenityId, amenityId) ||
                other.amenityId == amenityId) &&
            (identical(other.status, status) || other.status == status));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, parkingSpotId, amenityId, status);

  /// Create a copy of ParkingSpotDetailModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ParkingSpotDetailModelImplCopyWith<_$ParkingSpotDetailModelImpl>
  get copyWith =>
      __$$ParkingSpotDetailModelImplCopyWithImpl<_$ParkingSpotDetailModelImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$ParkingSpotDetailModelImplToJson(this);
  }
}

abstract class _ParkingSpotDetailModel implements ParkingSpotDetailModel {
  const factory _ParkingSpotDetailModel({
    required final String parkingSpotId,
    required final String amenityId,
    required final String status,
  }) = _$ParkingSpotDetailModelImpl;

  factory _ParkingSpotDetailModel.fromJson(Map<String, dynamic> json) =
      _$ParkingSpotDetailModelImpl.fromJson;

  @override
  String get parkingSpotId;
  @override
  String get amenityId;
  @override
  String get status;

  /// Create a copy of ParkingSpotDetailModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ParkingSpotDetailModelImplCopyWith<_$ParkingSpotDetailModelImpl>
  get copyWith => throw _privateConstructorUsedError;
}
