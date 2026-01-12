import 'package:freezed_annotation/freezed_annotation.dart';

part 'password_reset_model.freezed.dart';
part 'password_reset_model.g.dart';

/// Password reset status enum
enum PasswordResetStatus {
  @JsonValue('pending')
  pending,
  @JsonValue('approved')
  approved,
  @JsonValue('denied')
  denied,
}

/// Password reset request model
@freezed
class PasswordResetRequest with _$PasswordResetRequest {
  const PasswordResetRequest._();
  
  const factory PasswordResetRequest({
    required String id,
    @JsonKey(name: 'user_id') required String userId,
    @JsonKey(name: 'restaurant_id') required String restaurantId,
    String? reason,
    @Default(PasswordResetStatus.pending) PasswordResetStatus status,
    @JsonKey(name: 'resolved_by_user_id') String? resolvedByUserId,
    @JsonKey(name: 'resolved_at') DateTime? resolvedAt,
    @JsonKey(name: 'resolution_notes') String? resolutionNotes,
    @JsonKey(name: 'created_at') required DateTime createdAt,
    @JsonKey(name: 'updated_at') required DateTime updatedAt,
  }) = _PasswordResetRequest;

  factory PasswordResetRequest.fromJson(Map<String, dynamic> json) =>
      _$PasswordResetRequestFromJson(json);
  
  /// Check if request is pending
  bool get isPending => status == PasswordResetStatus.pending;
  
  /// Check if request is resolved
  bool get isResolved => status != PasswordResetStatus.pending;
}
