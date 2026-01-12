// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'restaurant_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$OperatingHoursImpl _$$OperatingHoursImplFromJson(Map<String, dynamic> json) =>
    _$OperatingHoursImpl(
      weekday: TimeSlot.fromJson(json['weekday'] as Map<String, dynamic>),
      weekend: TimeSlot.fromJson(json['weekend'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$OperatingHoursImplToJson(
        _$OperatingHoursImpl instance) =>
    <String, dynamic>{
      'weekday': instance.weekday,
      'weekend': instance.weekend,
    };

_$TimeSlotImpl _$$TimeSlotImplFromJson(Map<String, dynamic> json) =>
    _$TimeSlotImpl(
      open: json['open'] as String,
      close: json['close'] as String,
    );

Map<String, dynamic> _$$TimeSlotImplToJson(_$TimeSlotImpl instance) =>
    <String, dynamic>{
      'open': instance.open,
      'close': instance.close,
    };

_$RestaurantImpl _$$RestaurantImplFromJson(Map<String, dynamic> json) =>
    _$RestaurantImpl(
      id: json['id'] as String,
      ownerId: json['owner_id'] as String,
      restaurantName: json['restaurant_name'] as String,
      businessName: json['business_name'] as String,
      address: json['address'] as String,
      phone: json['phone'] as String,
      email: json['email'] as String,
      tin: json['tin'] as String?,
      businessPermit: json['business_permit'] as String?,
      logoUrl: json['logo_url'] as String?,
      description: json['description'] as String?,
      cuisineType: json['cuisine_type'] as String?,
      operatingHours: json['operating_hours'] == null
          ? null
          : OperatingHours.fromJson(
              json['operating_hours'] as Map<String, dynamic>),
      acceptsOrders: json['accepts_orders'] as bool? ?? true,
      isActive: json['is_active'] as bool? ?? true,
      isVerified: json['is_verified'] as bool? ?? false,
      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: DateTime.parse(json['updated_at'] as String),
    );

Map<String, dynamic> _$$RestaurantImplToJson(_$RestaurantImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'owner_id': instance.ownerId,
      'restaurant_name': instance.restaurantName,
      'business_name': instance.businessName,
      'address': instance.address,
      'phone': instance.phone,
      'email': instance.email,
      'tin': instance.tin,
      'business_permit': instance.businessPermit,
      'logo_url': instance.logoUrl,
      'description': instance.description,
      'cuisine_type': instance.cuisineType,
      'operating_hours': instance.operatingHours,
      'accepts_orders': instance.acceptsOrders,
      'is_active': instance.isActive,
      'is_verified': instance.isVerified,
      'created_at': instance.createdAt.toIso8601String(),
      'updated_at': instance.updatedAt.toIso8601String(),
    };

_$NotificationPreferencesImpl _$$NotificationPreferencesImplFromJson(
        Map<String, dynamic> json) =>
    _$NotificationPreferencesImpl(
      id: json['id'] as String,
      userId: json['user_id'] as String,
      emailNotifications: json['email_notifications'] as bool? ?? true,
      orderAlerts: json['order_alerts'] as bool? ?? true,
      staffActivity: json['staff_activity'] as bool? ?? false,
      dailyReports: json['daily_reports'] as bool? ?? true,
      lowStockAlerts: json['low_stock_alerts'] as bool? ?? true,
      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: DateTime.parse(json['updated_at'] as String),
    );

Map<String, dynamic> _$$NotificationPreferencesImplToJson(
        _$NotificationPreferencesImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'user_id': instance.userId,
      'email_notifications': instance.emailNotifications,
      'order_alerts': instance.orderAlerts,
      'staff_activity': instance.staffActivity,
      'daily_reports': instance.dailyReports,
      'low_stock_alerts': instance.lowStockAlerts,
      'created_at': instance.createdAt.toIso8601String(),
      'updated_at': instance.updatedAt.toIso8601String(),
    };
