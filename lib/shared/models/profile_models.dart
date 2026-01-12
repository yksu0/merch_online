import 'package:freezed_annotation/freezed_annotation.dart';

part 'profile_models.freezed.dart';
part 'profile_models.g.dart';

/// Request model for updating user profile
@freezed
class UpdateProfileRequest with _$UpdateProfileRequest {
  const factory UpdateProfileRequest({
    String? firstName,
    String? lastName,
    String? phoneNumber,
    String? profileImageUrl,
  }) = _UpdateProfileRequest;

  factory UpdateProfileRequest.fromJson(Map<String, dynamic> json) =>
      _$UpdateProfileRequestFromJson(json);
}

/// Request model for updating restaurant profile
@freezed
class UpdateRestaurantRequest with _$UpdateRestaurantRequest {
  const factory UpdateRestaurantRequest({
    String? restaurantName,
    String? businessName,
    String? address,
    String? phone,
    String? email,
    String? tin,
    String? businessPermit,
    String? logoUrl,
    String? description,
    String? cuisineType,
    bool? acceptsOrders,
    Map<String, dynamic>? operatingHours,
  }) = _UpdateRestaurantRequest;

  factory UpdateRestaurantRequest.fromJson(Map<String, dynamic> json) =>
      _$UpdateRestaurantRequestFromJson(json);
}

/// Request model for changing password
@freezed
class ChangePasswordRequest with _$ChangePasswordRequest {
  const factory ChangePasswordRequest({
    required String currentPassword,
    required String newPassword,
    required String confirmPassword,
  }) = _ChangePasswordRequest;

  factory ChangePasswordRequest.fromJson(Map<String, dynamic> json) =>
      _$ChangePasswordRequestFromJson(json);
}
