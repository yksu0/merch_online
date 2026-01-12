import 'package:freezed_annotation/freezed_annotation.dart';

part 'user_model.freezed.dart';
part 'user_model.g.dart';

/// User role enum
enum UserRole {
  @JsonValue('owner')
  owner,
  @JsonValue('staff')
  staff,
}

/// User model for authentication and user management
@freezed
class User with _$User {
  const User._();
  
  const factory User({
    required String id,
    @JsonKey(name: 'auth_id') required String authId,
    @JsonKey(name: 'restaurant_id') required String restaurantId,
    required String email,
    @JsonKey(name: 'first_name') required String firstName,
    @JsonKey(name: 'last_name') required String lastName,
    required UserRole role,
    @JsonKey(name: 'phone_number') String? phoneNumber,
    @JsonKey(name: 'profile_image_url') String? profileImageUrl,
    List<String>? permissions,
    @JsonKey(name: 'is_active') @Default(true) bool isActive,
    @JsonKey(name: 'is_online') @Default(false) bool isOnline,
    @JsonKey(name: 'last_login_at') DateTime? lastLoginAt,
    @JsonKey(name: 'last_seen_at') DateTime? lastSeenAt,
    @JsonKey(name: 'created_at') required DateTime createdAt,
    @JsonKey(name: 'updated_at') required DateTime updatedAt,
    @JsonKey(name: 'deactivated_at') DateTime? deactivatedAt,
  }) = _User;

  factory User.fromJson(Map<String, dynamic> json) => _$UserFromJson(json);
  
  /// Helper getter for full name
  String get fullName => '$firstName $lastName';
}

/// Staff invite model
@freezed
class StaffInvite with _$StaffInvite {
  const StaffInvite._();
  
  const factory StaffInvite({
    required String id,
    @JsonKey(name: 'restaurant_id') required String restaurantId,
    @JsonKey(name: 'created_by_user_id') required String createdByUserId,
    @JsonKey(name: 'invite_code') required String inviteCode,
    @JsonKey(name: 'is_used') @Default(false) bool isUsed,
    @JsonKey(name: 'used_at') DateTime? usedAt,
    @JsonKey(name: 'used_by_user_id') String? usedByUserId,
    @JsonKey(name: 'created_at') required DateTime createdAt,
    @JsonKey(name: 'expires_at') required DateTime expiresAt,
  }) = _StaffInvite;

  factory StaffInvite.fromJson(Map<String, dynamic> json) => _$StaffInviteFromJson(json);
  
  /// Check if invite is expired
  bool get isExpired => DateTime.now().isAfter(expiresAt);
  
  /// Check if invite is valid (not used and not expired)
  bool get isValid => !isUsed && !isExpired;
}

/// Authentication state model
@freezed
class AuthState with _$AuthState {
  const factory AuthState({
    User? user,
    String? token,
    @Default(false) bool isLoading,
    @Default(false) bool isAuthenticated,
    String? error,
  }) = _AuthState;

  factory AuthState.fromJson(Map<String, dynamic> json) => _$AuthStateFromJson(json);
}