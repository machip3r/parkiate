// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'rating_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$RatingModelImpl _$$RatingModelImplFromJson(Map<String, dynamic> json) =>
    _$RatingModelImpl(
      id: json['id'] as String,
      userId: json['user_id'] as String,
      reservationId: json['reservation_id'] as String,
      description: json['description'] as String,
      rating: (json['rating'] as num).toInt(),
    );

Map<String, dynamic> _$$RatingModelImplToJson(_$RatingModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'user_id': instance.userId,
      'reservation_id': instance.reservationId,
      'description': instance.description,
      'rating': instance.rating,
    };
