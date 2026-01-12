import 'package:freezed_annotation/freezed_annotation.dart';

part 'restaurant_model.freezed.dart';
part 'restaurant_model.g.dart';

/// Operating hours model
@freezed
class OperatingHours with _$OperatingHours {
  const factory OperatingHours({
    required TimeSlot weekday,
    required TimeSlot weekend,
  }) = _OperatingHours;

  factory OperatingHours.fromJson(Map<String, dynamic> json) =>
      _$OperatingHoursFromJson(json);
}

/// Time slot model
@freezed
class TimeSlot with _$TimeSlot {
  const factory TimeSlot({
    required String open,
    required String close,
  }) = _TimeSlot;

  factory TimeSlot.fromJson(Map<String, dynamic> json) =>
      _$TimeSlotFromJson(json);
}

/// Restaurant model
@freezed
class Restaurant with _$Restaurant {
  const factory Restaurant({
    required String id,
    @JsonKey(name: 'owner_id') required String ownerId,
    @JsonKey(name: 'restaurant_name') required String restaurantName,
    @JsonKey(name: 'business_name') required String businessName,
    required String address,
    required String phone,
    required String email,
    String? tin,
    @JsonKey(name: 'business_permit') String? businessPermit,
    @JsonKey(name: 'logo_url') String? logoUrl,
    String? description,
    @JsonKey(name: 'cuisine_type') String? cuisineType,
    @JsonKey(name: 'operating_hours') OperatingHours? operatingHours,
    @JsonKey(name: 'accepts_orders') @Default(true) bool acceptsOrders,
    @JsonKey(name: 'is_active') @Default(true) bool isActive,
    @JsonKey(name: 'is_verified') @Default(false) bool isVerified,
    @JsonKey(name: 'created_at') required DateTime createdAt,
    @JsonKey(name: 'updated_at') required DateTime updatedAt,
  }) = _Restaurant;

  factory Restaurant.fromJson(Map<String, dynamic> json) =>
      _$RestaurantFromJson(json);
}

/// Notification preferences model
@freezed
class NotificationPreferences with _$NotificationPreferences {
  const factory NotificationPreferences({
    required String id,
    @JsonKey(name: 'user_id') required String userId,
    @JsonKey(name: 'email_notifications') @Default(true) bool emailNotifications,
    @JsonKey(name: 'order_alerts') @Default(true) bool orderAlerts,
    @JsonKey(name: 'staff_activity') @Default(false) bool staffActivity,
    @JsonKey(name: 'daily_reports') @Default(true) bool dailyReports,
    @JsonKey(name: 'low_stock_alerts') @Default(true) bool lowStockAlerts,
    @JsonKey(name: 'created_at') required DateTime createdAt,
    @JsonKey(name: 'updated_at') required DateTime updatedAt,
  }) = _NotificationPreferences;

  factory NotificationPreferences.fromJson(Map<String, dynamic> json) =>
      _$NotificationPreferencesFromJson(json);
}
