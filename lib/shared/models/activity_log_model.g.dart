// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'activity_log_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$UserActivityLogImpl _$$UserActivityLogImplFromJson(
        Map<String, dynamic> json) =>
    _$UserActivityLogImpl(
      id: json['id'] as String,
      userId: json['user_id'] as String,
      restaurantId: json['restaurant_id'] as String,
      activityType: $enumDecode(_$ActivityTypeEnumMap, json['activity_type']),
      description: json['description'] as String,
      metadata: json['metadata'] as Map<String, dynamic>?,
      ipAddress: json['ip_address'] as String?,
      userAgent: json['user_agent'] as String?,
      createdAt: DateTime.parse(json['created_at'] as String),
    );

Map<String, dynamic> _$$UserActivityLogImplToJson(
        _$UserActivityLogImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'user_id': instance.userId,
      'restaurant_id': instance.restaurantId,
      'activity_type': _$ActivityTypeEnumMap[instance.activityType]!,
      'description': instance.description,
      'metadata': instance.metadata,
      'ip_address': instance.ipAddress,
      'user_agent': instance.userAgent,
      'created_at': instance.createdAt.toIso8601String(),
    };

const _$ActivityTypeEnumMap = {
  ActivityType.login: 'login',
  ActivityType.logout: 'logout',
  ActivityType.registered: 'registered',
  ActivityType.deactivated: 'deactivated',
  ActivityType.reactivated: 'reactivated',
  ActivityType.passwordReset: 'password_reset',
  ActivityType.profileUpdate: 'profile_update',
  ActivityType.passwordChanged: 'password_changed',
  ActivityType.profileUpdated: 'profile_updated',
  ActivityType.restaurantUpdated: 'restaurant_updated',
};
