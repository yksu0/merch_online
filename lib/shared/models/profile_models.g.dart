// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'profile_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$UpdateProfileRequestImpl _$$UpdateProfileRequestImplFromJson(
        Map<String, dynamic> json) =>
    _$UpdateProfileRequestImpl(
      firstName: json['firstName'] as String?,
      lastName: json['lastName'] as String?,
      phoneNumber: json['phoneNumber'] as String?,
      profileImageUrl: json['profileImageUrl'] as String?,
    );

Map<String, dynamic> _$$UpdateProfileRequestImplToJson(
        _$UpdateProfileRequestImpl instance) =>
    <String, dynamic>{
      'firstName': instance.firstName,
      'lastName': instance.lastName,
      'phoneNumber': instance.phoneNumber,
      'profileImageUrl': instance.profileImageUrl,
    };

_$UpdateRestaurantRequestImpl _$$UpdateRestaurantRequestImplFromJson(
        Map<String, dynamic> json) =>
    _$UpdateRestaurantRequestImpl(
      restaurantName: json['restaurantName'] as String?,
      businessName: json['businessName'] as String?,
      address: json['address'] as String?,
      phone: json['phone'] as String?,
      email: json['email'] as String?,
      tin: json['tin'] as String?,
      businessPermit: json['businessPermit'] as String?,
      logoUrl: json['logoUrl'] as String?,
      description: json['description'] as String?,
      cuisineType: json['cuisineType'] as String?,
      acceptsOrders: json['acceptsOrders'] as bool?,
      operatingHours: json['operatingHours'] as Map<String, dynamic>?,
    );

Map<String, dynamic> _$$UpdateRestaurantRequestImplToJson(
        _$UpdateRestaurantRequestImpl instance) =>
    <String, dynamic>{
      'restaurantName': instance.restaurantName,
      'businessName': instance.businessName,
      'address': instance.address,
      'phone': instance.phone,
      'email': instance.email,
      'tin': instance.tin,
      'businessPermit': instance.businessPermit,
      'logoUrl': instance.logoUrl,
      'description': instance.description,
      'cuisineType': instance.cuisineType,
      'acceptsOrders': instance.acceptsOrders,
      'operatingHours': instance.operatingHours,
    };

_$ChangePasswordRequestImpl _$$ChangePasswordRequestImplFromJson(
        Map<String, dynamic> json) =>
    _$ChangePasswordRequestImpl(
      currentPassword: json['currentPassword'] as String,
      newPassword: json['newPassword'] as String,
      confirmPassword: json['confirmPassword'] as String,
    );

Map<String, dynamic> _$$ChangePasswordRequestImplToJson(
        _$ChangePasswordRequestImpl instance) =>
    <String, dynamic>{
      'currentPassword': instance.currentPassword,
      'newPassword': instance.newPassword,
      'confirmPassword': instance.confirmPassword,
    };
