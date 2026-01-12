import 'package:freezed_annotation/freezed_annotation.dart';

part 'merchant_approval_model.freezed.dart';
part 'merchant_approval_model.g.dart';

enum ApprovalRequestType {
  @JsonValue('new_registration')
  newRegistration,
  @JsonValue('verification')
  verification,
  @JsonValue('reactivation')
  reactivation,
}

enum ApprovalStatus {
  @JsonValue('pending')
  pending,
  @JsonValue('approved')
  approved,
  @JsonValue('rejected')
  rejected,
  @JsonValue('under_review')
  underReview,
}

@freezed
class MerchantApprovalRequest with _$MerchantApprovalRequest {
  const factory MerchantApprovalRequest({
    required String id,
    String? merchantUserId,
    String? restaurantId,
    required ApprovalRequestType requestType,
    required ApprovalStatus status,
    Map<String, dynamic>? submittedData,
    String? adminNotes,
    String? reviewedBy,
    DateTime? reviewedAt,
    String? rejectionReason,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _MerchantApprovalRequest;

  factory MerchantApprovalRequest.fromJson(Map<String, dynamic> json) =>
      _$MerchantApprovalRequestFromJson(json);
}

@freezed
class MerchantRegistrationData with _$MerchantRegistrationData {
  const factory MerchantRegistrationData({
    required String email,
    required String firstName,
    required String lastName,
    required String restaurantName,
    required String businessName,
    required String address,
    required String phone,
    String? tin,
    String? businessPermit,
    Map<String, dynamic>? operatingHours,
  }) = _MerchantRegistrationData;

  factory MerchantRegistrationData.fromJson(Map<String, dynamic> json) =>
      _$MerchantRegistrationDataFromJson(json);
}
