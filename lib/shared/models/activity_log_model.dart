import 'package:freezed_annotation/freezed_annotation.dart';

part 'activity_log_model.freezed.dart';
part 'activity_log_model.g.dart';

/// Activity type enum
enum ActivityType {
  @JsonValue('login')
  login,
  @JsonValue('logout')
  logout,
  @JsonValue('registered')
  registered,
  @JsonValue('deactivated')
  deactivated,
  @JsonValue('reactivated')
  reactivated,
  @JsonValue('password_reset')
  passwordReset,
  @JsonValue('profile_update')
  profileUpdate,
  @JsonValue('password_changed')
  passwordChanged,
  @JsonValue('profile_updated')
  profileUpdated,
  @JsonValue('restaurant_updated')
  restaurantUpdated,
}

/// User activity log model
@freezed
class UserActivityLog with _$UserActivityLog {
  const UserActivityLog._();
  
  const factory UserActivityLog({
    required String id,
    @JsonKey(name: 'user_id') required String userId,
    @JsonKey(name: 'restaurant_id') required String restaurantId,
    @JsonKey(name: 'activity_type') required ActivityType activityType,
    required String description,
    Map<String, dynamic>? metadata,
    @JsonKey(name: 'ip_address') String? ipAddress,
    @JsonKey(name: 'user_agent') String? userAgent,
    @JsonKey(name: 'created_at') required DateTime createdAt,
  }) = _UserActivityLog;

  factory UserActivityLog.fromJson(Map<String, dynamic> json) =>
      _$UserActivityLogFromJson(json);
  
  /// Get activity icon based on type
  String get activityIcon {
    switch (activityType) {
      case ActivityType.login:
        return '🔓';
      case ActivityType.logout:
        return '🔒';
      case ActivityType.registered:
        return '✅';
      case ActivityType.deactivated:
        return '🚫';
      case ActivityType.reactivated:
        return '✨';
      case ActivityType.passwordReset:
        return '🔑';
      case ActivityType.profileUpdate:
        return '✏️';
      case ActivityType.passwordChanged:
        return '🔐';
      case ActivityType.profileUpdated:
        return '📝';
      case ActivityType.restaurantUpdated:
        return '🏪';
    }
  }
}
