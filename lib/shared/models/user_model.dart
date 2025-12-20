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
  const factory User({
    required String id,
    required String email,
    required String name,
    required UserRole role,
    required String restaurantId,
    required DateTime createdAt,
    DateTime? lastLoginAt,
    @Default(true) bool isActive,
    String? phoneNumber,
    String? profileImageUrl,
  }) = _User;

  factory User.fromJson(Map<String, dynamic> json) => _$UserFromJson(json);
}

/// Staff invite model
@freezed
class StaffInvite with _$StaffInvite {
  const factory StaffInvite({
    required String id,
    required String inviteCode,
    required String restaurantId,
    required String createdByUserId,
    required DateTime createdAt,
    required DateTime expiresAt,
    @Default(false) bool isUsed,
    DateTime? usedAt,
    String? usedByUserId,
  }) = _StaffInvite;

  factory StaffInvite.fromJson(Map<String, dynamic> json) => _$StaffInviteFromJson(json);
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