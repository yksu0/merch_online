// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'password_reset_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$PasswordResetRequestImpl _$$PasswordResetRequestImplFromJson(
        Map<String, dynamic> json) =>
    _$PasswordResetRequestImpl(
      id: json['id'] as String,
      userId: json['user_id'] as String,
      restaurantId: json['restaurant_id'] as String,
      reason: json['reason'] as String?,
      status:
          $enumDecodeNullable(_$PasswordResetStatusEnumMap, json['status']) ??
              PasswordResetStatus.pending,
      resolvedByUserId: json['resolved_by_user_id'] as String?,
      resolvedAt: json['resolved_at'] == null
          ? null
          : DateTime.parse(json['resolved_at'] as String),
      resolutionNotes: json['resolution_notes'] as String?,
      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: DateTime.parse(json['updated_at'] as String),
    );

Map<String, dynamic> _$$PasswordResetRequestImplToJson(
        _$PasswordResetRequestImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'user_id': instance.userId,
      'restaurant_id': instance.restaurantId,
      'reason': instance.reason,
      'status': _$PasswordResetStatusEnumMap[instance.status]!,
      'resolved_by_user_id': instance.resolvedByUserId,
      'resolved_at': instance.resolvedAt?.toIso8601String(),
      'resolution_notes': instance.resolutionNotes,
      'created_at': instance.createdAt.toIso8601String(),
      'updated_at': instance.updatedAt.toIso8601String(),
    };

const _$PasswordResetStatusEnumMap = {
  PasswordResetStatus.pending: 'pending',
  PasswordResetStatus.approved: 'approved',
  PasswordResetStatus.denied: 'denied',
};
