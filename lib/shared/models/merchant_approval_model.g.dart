// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'merchant_approval_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$MerchantApprovalRequestImpl _$$MerchantApprovalRequestImplFromJson(
        Map<String, dynamic> json) =>
    _$MerchantApprovalRequestImpl(
      id: json['id'] as String,
      merchantUserId: json['merchantUserId'] as String?,
      restaurantId: json['restaurantId'] as String?,
      requestType:
          $enumDecode(_$ApprovalRequestTypeEnumMap, json['requestType']),
      status: $enumDecode(_$ApprovalStatusEnumMap, json['status']),
      submittedData: json['submittedData'] as Map<String, dynamic>?,
      adminNotes: json['adminNotes'] as String?,
      reviewedBy: json['reviewedBy'] as String?,
      reviewedAt: json['reviewedAt'] == null
          ? null
          : DateTime.parse(json['reviewedAt'] as String),
      rejectionReason: json['rejectionReason'] as String?,
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
    );

Map<String, dynamic> _$$MerchantApprovalRequestImplToJson(
        _$MerchantApprovalRequestImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'merchantUserId': instance.merchantUserId,
      'restaurantId': instance.restaurantId,
      'requestType': _$ApprovalRequestTypeEnumMap[instance.requestType]!,
      'status': _$ApprovalStatusEnumMap[instance.status]!,
      'submittedData': instance.submittedData,
      'adminNotes': instance.adminNotes,
      'reviewedBy': instance.reviewedBy,
      'reviewedAt': instance.reviewedAt?.toIso8601String(),
      'rejectionReason': instance.rejectionReason,
      'createdAt': instance.createdAt.toIso8601String(),
      'updatedAt': instance.updatedAt.toIso8601String(),
    };

const _$ApprovalRequestTypeEnumMap = {
  ApprovalRequestType.newRegistration: 'new_registration',
  ApprovalRequestType.verification: 'verification',
  ApprovalRequestType.reactivation: 'reactivation',
};

const _$ApprovalStatusEnumMap = {
  ApprovalStatus.pending: 'pending',
  ApprovalStatus.approved: 'approved',
  ApprovalStatus.rejected: 'rejected',
  ApprovalStatus.underReview: 'under_review',
};

_$MerchantRegistrationDataImpl _$$MerchantRegistrationDataImplFromJson(
        Map<String, dynamic> json) =>
    _$MerchantRegistrationDataImpl(
      email: json['email'] as String,
      firstName: json['firstName'] as String,
      lastName: json['lastName'] as String,
      restaurantName: json['restaurantName'] as String,
      businessName: json['businessName'] as String,
      address: json['address'] as String,
      phone: json['phone'] as String,
      tin: json['tin'] as String?,
      businessPermit: json['businessPermit'] as String?,
      operatingHours: json['operatingHours'] as Map<String, dynamic>?,
    );

Map<String, dynamic> _$$MerchantRegistrationDataImplToJson(
        _$MerchantRegistrationDataImpl instance) =>
    <String, dynamic>{
      'email': instance.email,
      'firstName': instance.firstName,
      'lastName': instance.lastName,
      'restaurantName': instance.restaurantName,
      'businessName': instance.businessName,
      'address': instance.address,
      'phone': instance.phone,
      'tin': instance.tin,
      'businessPermit': instance.businessPermit,
      'operatingHours': instance.operatingHours,
    };
