// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'parking_spot_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

ParkingSpotModel _$ParkingSpotModelFromJson(Map<String, dynamic> json) {
  return _ParkingSpotModel.fromJson(json);
}

/// @nodoc
mixin _$ParkingSpotModel {
  String get id => throw _privateConstructorUsedError;
  String get parkingId => throw _privateConstructorUsedError;
  String get spotNumber => throw _privateConstructorUsedError;
  String get size => throw _privateConstructorUsedError;
  bool get isAvailable => throw _privateConstructorUsedError;
  double get pricePerNight => throw _privateConstructorUsedError;

  /// Serializes this ParkingSpotModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ParkingSpotModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ParkingSpotModelCopyWith<ParkingSpotModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ParkingSpotModelCopyWith<$Res> {
  factory $ParkingSpotModelCopyWith(
    ParkingSpotModel value,
    $Res Function(ParkingSpotModel) then,
  ) = _$ParkingSpotModelCopyWithImpl<$Res, ParkingSpotModel>;
  @useResult
  $Res call({
    String id,
    String parkingId,
    String spotNumber,
    String size,
    bool isAvailable,
    double pricePerNight,
  });
}

/// @nodoc
class _$ParkingSpotModelCopyWithImpl<$Res, $Val extends ParkingSpotModel>
    implements $ParkingSpotModelCopyWith<$Res> {
  _$ParkingSpotModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ParkingSpotModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? parkingId = null,
    Object? spotNumber = null,
    Object? size = null,
    Object? isAvailable = null,
    Object? pricePerNight = null,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            parkingId: null == parkingId
                ? _value.parkingId
                : parkingId // ignore: cast_nullable_to_non_nullable
                      as String,
            spotNumber: null == spotNumber
                ? _value.spotNumber
                : spotNumber // ignore: cast_nullable_to_non_nullable
                      as String,
            size: null == size
                ? _value.size
                : size // ignore: cast_nullable_to_non_nullable
                      as String,
            isAvailable: null == isAvailable
                ? _value.isAvailable
                : isAvailable // ignore: cast_nullable_to_non_nullable
                      as bool,
            pricePerNight: null == pricePerNight
                ? _value.pricePerNight
                : pricePerNight // ignore: cast_nullable_to_non_nullable
                      as double,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ParkingSpotModelImplCopyWith<$Res>
    implements $ParkingSpotModelCopyWith<$Res> {
  factory _$$ParkingSpotModelImplCopyWith(
    _$ParkingSpotModelImpl value,
    $Res Function(_$ParkingSpotModelImpl) then,
  ) = __$$ParkingSpotModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String parkingId,
    String spotNumber,
    String size,
    bool isAvailable,
    double pricePerNight,
  });
}

/// @nodoc
class __$$ParkingSpotModelImplCopyWithImpl<$Res>
    extends _$ParkingSpotModelCopyWithImpl<$Res, _$ParkingSpotModelImpl>
    implements _$$ParkingSpotModelImplCopyWith<$Res> {
  __$$ParkingSpotModelImplCopyWithImpl(
    _$ParkingSpotModelImpl _value,
    $Res Function(_$ParkingSpotModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ParkingSpotModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? parkingId = null,
    Object? spotNumber = null,
    Object? size = null,
    Object? isAvailable = null,
    Object? pricePerNight = null,
  }) {
    return _then(
      _$ParkingSpotModelImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        parkingId: null == parkingId
            ? _value.parkingId
            : parkingId // ignore: cast_nullable_to_non_nullable
                  as String,
        spotNumber: null == spotNumber
            ? _value.spotNumber
            : spotNumber // ignore: cast_nullable_to_non_nullable
                  as String,
        size: null == size
            ? _value.size
            : size // ignore: cast_nullable_to_non_nullable
                  as String,
        isAvailable: null == isAvailable
            ? _value.isAvailable
            : isAvailable // ignore: cast_nullable_to_non_nullable
                  as bool,
        pricePerNight: null == pricePerNight
            ? _value.pricePerNight
            : pricePerNight // ignore: cast_nullable_to_non_nullable
                  as double,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ParkingSpotModelImpl implements _ParkingSpotModel {
  const _$ParkingSpotModelImpl({
    required this.id,
    required this.parkingId,
    required this.spotNumber,
    required this.size,
    required this.isAvailable,
    required this.pricePerNight,
  });

  factory _$ParkingSpotModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$ParkingSpotModelImplFromJson(json);

  @override
  final String id;
  @override
  final String parkingId;
  @override
  final String spotNumber;
  @override
  final String size;
  @override
  final bool isAvailable;
  @override
  final double pricePerNight;

  @override
  String toString() {
    return 'ParkingSpotModel(id: $id, parkingId: $parkingId, spotNumber: $spotNumber, size: $size, isAvailable: $isAvailable, pricePerNight: $pricePerNight)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ParkingSpotModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.parkingId, parkingId) ||
                other.parkingId == parkingId) &&
            (identical(other.spotNumber, spotNumber) ||
                other.spotNumber == spotNumber) &&
            (identical(other.size, size) || other.size == size) &&
            (identical(other.isAvailable, isAvailable) ||
                other.isAvailable == isAvailable) &&
            (identical(other.pricePerNight, pricePerNight) ||
                other.pricePerNight == pricePerNight));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    parkingId,
    spotNumber,
    size,
    isAvailable,
    pricePerNight,
  );

  /// Create a copy of ParkingSpotModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ParkingSpotModelImplCopyWith<_$ParkingSpotModelImpl> get copyWith =>
      __$$ParkingSpotModelImplCopyWithImpl<_$ParkingSpotModelImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$ParkingSpotModelImplToJson(this);
  }
}

abstract class _ParkingSpotModel implements ParkingSpotModel {
  const factory _ParkingSpotModel({
    required final String id,
    required final String parkingId,
    required final String spotNumber,
    required final String size,
    required final bool isAvailable,
    required final double pricePerNight,
  }) = _$ParkingSpotModelImpl;

  factory _ParkingSpotModel.fromJson(Map<String, dynamic> json) =
      _$ParkingSpotModelImpl.fromJson;

  @override
  String get id;
  @override
  String get parkingId;
  @override
  String get spotNumber;
  @override
  String get size;
  @override
  bool get isAvailable;
  @override
  double get pricePerNight;

  /// Create a copy of ParkingSpotModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ParkingSpotModelImplCopyWith<_$ParkingSpotModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
