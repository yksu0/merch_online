// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'merchant_approval_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

MerchantApprovalRequest _$MerchantApprovalRequestFromJson(
    Map<String, dynamic> json) {
  return _MerchantApprovalRequest.fromJson(json);
}

/// @nodoc
mixin _$MerchantApprovalRequest {
  String get id => throw _privateConstructorUsedError;
  String? get merchantUserId => throw _privateConstructorUsedError;
  String? get restaurantId => throw _privateConstructorUsedError;
  ApprovalRequestType get requestType => throw _privateConstructorUsedError;
  ApprovalStatus get status => throw _privateConstructorUsedError;
  Map<String, dynamic>? get submittedData => throw _privateConstructorUsedError;
  String? get adminNotes => throw _privateConstructorUsedError;
  String? get reviewedBy => throw _privateConstructorUsedError;
  DateTime? get reviewedAt => throw _privateConstructorUsedError;
  String? get rejectionReason => throw _privateConstructorUsedError;
  DateTime get createdAt => throw _privateConstructorUsedError;
  DateTime get updatedAt => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $MerchantApprovalRequestCopyWith<MerchantApprovalRequest> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MerchantApprovalRequestCopyWith<$Res> {
  factory $MerchantApprovalRequestCopyWith(MerchantApprovalRequest value,
          $Res Function(MerchantApprovalRequest) then) =
      _$MerchantApprovalRequestCopyWithImpl<$Res, MerchantApprovalRequest>;
  @useResult
  $Res call(
      {String id,
      String? merchantUserId,
      String? restaurantId,
      ApprovalRequestType requestType,
      ApprovalStatus status,
      Map<String, dynamic>? submittedData,
      String? adminNotes,
      String? reviewedBy,
      DateTime? reviewedAt,
      String? rejectionReason,
      DateTime createdAt,
      DateTime updatedAt});
}

/// @nodoc
class _$MerchantApprovalRequestCopyWithImpl<$Res,
        $Val extends MerchantApprovalRequest>
    implements $MerchantApprovalRequestCopyWith<$Res> {
  _$MerchantApprovalRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? merchantUserId = freezed,
    Object? restaurantId = freezed,
    Object? requestType = null,
    Object? status = null,
    Object? submittedData = freezed,
    Object? adminNotes = freezed,
    Object? reviewedBy = freezed,
    Object? reviewedAt = freezed,
    Object? rejectionReason = freezed,
    Object? createdAt = null,
    Object? updatedAt = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      merchantUserId: freezed == merchantUserId
          ? _value.merchantUserId
          : merchantUserId // ignore: cast_nullable_to_non_nullable
              as String?,
      restaurantId: freezed == restaurantId
          ? _value.restaurantId
          : restaurantId // ignore: cast_nullable_to_non_nullable
              as String?,
      requestType: null == requestType
          ? _value.requestType
          : requestType // ignore: cast_nullable_to_non_nullable
              as ApprovalRequestType,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as ApprovalStatus,
      submittedData: freezed == submittedData
          ? _value.submittedData
          : submittedData // ignore: cast_nullable_to_non_nullable
              as Map<String, dynamic>?,
      adminNotes: freezed == adminNotes
          ? _value.adminNotes
          : adminNotes // ignore: cast_nullable_to_non_nullable
              as String?,
      reviewedBy: freezed == reviewedBy
          ? _value.reviewedBy
          : reviewedBy // ignore: cast_nullable_to_non_nullable
              as String?,
      reviewedAt: freezed == reviewedAt
          ? _value.reviewedAt
          : reviewedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      rejectionReason: freezed == rejectionReason
          ? _value.rejectionReason
          : rejectionReason // ignore: cast_nullable_to_non_nullable
              as String?,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      updatedAt: null == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$MerchantApprovalRequestImplCopyWith<$Res>
    implements $MerchantApprovalRequestCopyWith<$Res> {
  factory _$$MerchantApprovalRequestImplCopyWith(
          _$MerchantApprovalRequestImpl value,
          $Res Function(_$MerchantApprovalRequestImpl) then) =
      __$$MerchantApprovalRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String? merchantUserId,
      String? restaurantId,
      ApprovalRequestType requestType,
      ApprovalStatus status,
      Map<String, dynamic>? submittedData,
      String? adminNotes,
      String? reviewedBy,
      DateTime? reviewedAt,
      String? rejectionReason,
      DateTime createdAt,
      DateTime updatedAt});
}

/// @nodoc
class __$$MerchantApprovalRequestImplCopyWithImpl<$Res>
    extends _$MerchantApprovalRequestCopyWithImpl<$Res,
        _$MerchantApprovalRequestImpl>
    implements _$$MerchantApprovalRequestImplCopyWith<$Res> {
  __$$MerchantApprovalRequestImplCopyWithImpl(
      _$MerchantApprovalRequestImpl _value,
      $Res Function(_$MerchantApprovalRequestImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? merchantUserId = freezed,
    Object? restaurantId = freezed,
    Object? requestType = null,
    Object? status = null,
    Object? submittedData = freezed,
    Object? adminNotes = freezed,
    Object? reviewedBy = freezed,
    Object? reviewedAt = freezed,
    Object? rejectionReason = freezed,
    Object? createdAt = null,
    Object? updatedAt = null,
  }) {
    return _then(_$MerchantApprovalRequestImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      merchantUserId: freezed == merchantUserId
          ? _value.merchantUserId
          : merchantUserId // ignore: cast_nullable_to_non_nullable
              as String?,
      restaurantId: freezed == restaurantId
          ? _value.restaurantId
          : restaurantId // ignore: cast_nullable_to_non_nullable
              as String?,
      requestType: null == requestType
          ? _value.requestType
          : requestType // ignore: cast_nullable_to_non_nullable
              as ApprovalRequestType,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as ApprovalStatus,
      submittedData: freezed == submittedData
          ? _value._submittedData
          : submittedData // ignore: cast_nullable_to_non_nullable
              as Map<String, dynamic>?,
      adminNotes: freezed == adminNotes
          ? _value.adminNotes
          : adminNotes // ignore: cast_nullable_to_non_nullable
              as String?,
      reviewedBy: freezed == reviewedBy
          ? _value.reviewedBy
          : reviewedBy // ignore: cast_nullable_to_non_nullable
              as String?,
      reviewedAt: freezed == reviewedAt
          ? _value.reviewedAt
          : reviewedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      rejectionReason: freezed == rejectionReason
          ? _value.rejectionReason
          : rejectionReason // ignore: cast_nullable_to_non_nullable
              as String?,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      updatedAt: null == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$MerchantApprovalRequestImpl implements _MerchantApprovalRequest {
  const _$MerchantApprovalRequestImpl(
      {required this.id,
      this.merchantUserId,
      this.restaurantId,
      required this.requestType,
      required this.status,
      final Map<String, dynamic>? submittedData,
      this.adminNotes,
      this.reviewedBy,
      this.reviewedAt,
      this.rejectionReason,
      required this.createdAt,
      required this.updatedAt})
      : _submittedData = submittedData;

  factory _$MerchantApprovalRequestImpl.fromJson(Map<String, dynamic> json) =>
      _$$MerchantApprovalRequestImplFromJson(json);

  @override
  final String id;
  @override
  final String? merchantUserId;
  @override
  final String? restaurantId;
  @override
  final ApprovalRequestType requestType;
  @override
  final ApprovalStatus status;
  final Map<String, dynamic>? _submittedData;
  @override
  Map<String, dynamic>? get submittedData {
    final value = _submittedData;
    if (value == null) return null;
    if (_submittedData is EqualUnmodifiableMapView) return _submittedData;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(value);
  }

  @override
  final String? adminNotes;
  @override
  final String? reviewedBy;
  @override
  final DateTime? reviewedAt;
  @override
  final String? rejectionReason;
  @override
  final DateTime createdAt;
  @override
  final DateTime updatedAt;

  @override
  String toString() {
    return 'MerchantApprovalRequest(id: $id, merchantUserId: $merchantUserId, restaurantId: $restaurantId, requestType: $requestType, status: $status, submittedData: $submittedData, adminNotes: $adminNotes, reviewedBy: $reviewedBy, reviewedAt: $reviewedAt, rejectionReason: $rejectionReason, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MerchantApprovalRequestImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.merchantUserId, merchantUserId) ||
                other.merchantUserId == merchantUserId) &&
            (identical(other.restaurantId, restaurantId) ||
                other.restaurantId == restaurantId) &&
            (identical(other.requestType, requestType) ||
                other.requestType == requestType) &&
            (identical(other.status, status) || other.status == status) &&
            const DeepCollectionEquality()
                .equals(other._submittedData, _submittedData) &&
            (identical(other.adminNotes, adminNotes) ||
                other.adminNotes == adminNotes) &&
            (identical(other.reviewedBy, reviewedBy) ||
                other.reviewedBy == reviewedBy) &&
            (identical(other.reviewedAt, reviewedAt) ||
                other.reviewedAt == reviewedAt) &&
            (identical(other.rejectionReason, rejectionReason) ||
                other.rejectionReason == rejectionReason) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      merchantUserId,
      restaurantId,
      requestType,
      status,
      const DeepCollectionEquality().hash(_submittedData),
      adminNotes,
      reviewedBy,
      reviewedAt,
      rejectionReason,
      createdAt,
      updatedAt);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$MerchantApprovalRequestImplCopyWith<_$MerchantApprovalRequestImpl>
      get copyWith => __$$MerchantApprovalRequestImplCopyWithImpl<
          _$MerchantApprovalRequestImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$MerchantApprovalRequestImplToJson(
      this,
    );
  }
}

abstract class _MerchantApprovalRequest implements MerchantApprovalRequest {
  const factory _MerchantApprovalRequest(
      {required final String id,
      final String? merchantUserId,
      final String? restaurantId,
      required final ApprovalRequestType requestType,
      required final ApprovalStatus status,
      final Map<String, dynamic>? submittedData,
      final String? adminNotes,
      final String? reviewedBy,
      final DateTime? reviewedAt,
      final String? rejectionReason,
      required final DateTime createdAt,
      required final DateTime updatedAt}) = _$MerchantApprovalRequestImpl;

  factory _MerchantApprovalRequest.fromJson(Map<String, dynamic> json) =
      _$MerchantApprovalRequestImpl.fromJson;

  @override
  String get id;
  @override
  String? get merchantUserId;
  @override
  String? get restaurantId;
  @override
  ApprovalRequestType get requestType;
  @override
  ApprovalStatus get status;
  @override
  Map<String, dynamic>? get submittedData;
  @override
  String? get adminNotes;
  @override
  String? get reviewedBy;
  @override
  DateTime? get reviewedAt;
  @override
  String? get rejectionReason;
  @override
  DateTime get createdAt;
  @override
  DateTime get updatedAt;
  @override
  @JsonKey(ignore: true)
  _$$MerchantApprovalRequestImplCopyWith<_$MerchantApprovalRequestImpl>
      get copyWith => throw _privateConstructorUsedError;
}

MerchantRegistrationData _$MerchantRegistrationDataFromJson(
    Map<String, dynamic> json) {
  return _MerchantRegistrationData.fromJson(json);
}

/// @nodoc
mixin _$MerchantRegistrationData {
  String get email => throw _privateConstructorUsedError;
  String get firstName => throw _privateConstructorUsedError;
  String get lastName => throw _privateConstructorUsedError;
  String get restaurantName => throw _privateConstructorUsedError;
  String get businessName => throw _privateConstructorUsedError;
  String get address => throw _privateConstructorUsedError;
  String get phone => throw _privateConstructorUsedError;
  String? get tin => throw _privateConstructorUsedError;
  String? get businessPermit => throw _privateConstructorUsedError;
  Map<String, dynamic>? get operatingHours =>
      throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $MerchantRegistrationDataCopyWith<MerchantRegistrationData> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MerchantRegistrationDataCopyWith<$Res> {
  factory $MerchantRegistrationDataCopyWith(MerchantRegistrationData value,
          $Res Function(MerchantRegistrationData) then) =
      _$MerchantRegistrationDataCopyWithImpl<$Res, MerchantRegistrationData>;
  @useResult
  $Res call(
      {String email,
      String firstName,
      String lastName,
      String restaurantName,
      String businessName,
      String address,
      String phone,
      String? tin,
      String? businessPermit,
      Map<String, dynamic>? operatingHours});
}

/// @nodoc
class _$MerchantRegistrationDataCopyWithImpl<$Res,
        $Val extends MerchantRegistrationData>
    implements $MerchantRegistrationDataCopyWith<$Res> {
  _$MerchantRegistrationDataCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? email = null,
    Object? firstName = null,
    Object? lastName = null,
    Object? restaurantName = null,
    Object? businessName = null,
    Object? address = null,
    Object? phone = null,
    Object? tin = freezed,
    Object? businessPermit = freezed,
    Object? operatingHours = freezed,
  }) {
    return _then(_value.copyWith(
      email: null == email
          ? _value.email
          : email // ignore: cast_nullable_to_non_nullable
              as String,
      firstName: null == firstName
          ? _value.firstName
          : firstName // ignore: cast_nullable_to_non_nullable
              as String,
      lastName: null == lastName
          ? _value.lastName
          : lastName // ignore: cast_nullable_to_non_nullable
              as String,
      restaurantName: null == restaurantName
          ? _value.restaurantName
          : restaurantName // ignore: cast_nullable_to_non_nullable
              as String,
      businessName: null == businessName
          ? _value.businessName
          : businessName // ignore: cast_nullable_to_non_nullable
              as String,
      address: null == address
          ? _value.address
          : address // ignore: cast_nullable_to_non_nullable
              as String,
      phone: null == phone
          ? _value.phone
          : phone // ignore: cast_nullable_to_non_nullable
              as String,
      tin: freezed == tin
          ? _value.tin
          : tin // ignore: cast_nullable_to_non_nullable
              as String?,
      businessPermit: freezed == businessPermit
          ? _value.businessPermit
          : businessPermit // ignore: cast_nullable_to_non_nullable
              as String?,
      operatingHours: freezed == operatingHours
          ? _value.operatingHours
          : operatingHours // ignore: cast_nullable_to_non_nullable
              as Map<String, dynamic>?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$MerchantRegistrationDataImplCopyWith<$Res>
    implements $MerchantRegistrationDataCopyWith<$Res> {
  factory _$$MerchantRegistrationDataImplCopyWith(
          _$MerchantRegistrationDataImpl value,
          $Res Function(_$MerchantRegistrationDataImpl) then) =
      __$$MerchantRegistrationDataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String email,
      String firstName,
      String lastName,
      String restaurantName,
      String businessName,
      String address,
      String phone,
      String? tin,
      String? businessPermit,
      Map<String, dynamic>? operatingHours});
}

/// @nodoc
class __$$MerchantRegistrationDataImplCopyWithImpl<$Res>
    extends _$MerchantRegistrationDataCopyWithImpl<$Res,
        _$MerchantRegistrationDataImpl>
    implements _$$MerchantRegistrationDataImplCopyWith<$Res> {
  __$$MerchantRegistrationDataImplCopyWithImpl(
      _$MerchantRegistrationDataImpl _value,
      $Res Function(_$MerchantRegistrationDataImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? email = null,
    Object? firstName = null,
    Object? lastName = null,
    Object? restaurantName = null,
    Object? businessName = null,
    Object? address = null,
    Object? phone = null,
    Object? tin = freezed,
    Object? businessPermit = freezed,
    Object? operatingHours = freezed,
  }) {
    return _then(_$MerchantRegistrationDataImpl(
      email: null == email
          ? _value.email
          : email // ignore: cast_nullable_to_non_nullable
              as String,
      firstName: null == firstName
          ? _value.firstName
          : firstName // ignore: cast_nullable_to_non_nullable
              as String,
      lastName: null == lastName
          ? _value.lastName
          : lastName // ignore: cast_nullable_to_non_nullable
              as String,
      restaurantName: null == restaurantName
          ? _value.restaurantName
          : restaurantName // ignore: cast_nullable_to_non_nullable
              as String,
      businessName: null == businessName
          ? _value.businessName
          : businessName // ignore: cast_nullable_to_non_nullable
              as String,
      address: null == address
          ? _value.address
          : address // ignore: cast_nullable_to_non_nullable
              as String,
      phone: null == phone
          ? _value.phone
          : phone // ignore: cast_nullable_to_non_nullable
              as String,
      tin: freezed == tin
          ? _value.tin
          : tin // ignore: cast_nullable_to_non_nullable
              as String?,
      businessPermit: freezed == businessPermit
          ? _value.businessPermit
          : businessPermit // ignore: cast_nullable_to_non_nullable
              as String?,
      operatingHours: freezed == operatingHours
          ? _value._operatingHours
          : operatingHours // ignore: cast_nullable_to_non_nullable
              as Map<String, dynamic>?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$MerchantRegistrationDataImpl implements _MerchantRegistrationData {
  const _$MerchantRegistrationDataImpl(
      {required this.email,
      required this.firstName,
      required this.lastName,
      required this.restaurantName,
      required this.businessName,
      required this.address,
      required this.phone,
      this.tin,
      this.businessPermit,
      final Map<String, dynamic>? operatingHours})
      : _operatingHours = operatingHours;

  factory _$MerchantRegistrationDataImpl.fromJson(Map<String, dynamic> json) =>
      _$$MerchantRegistrationDataImplFromJson(json);

  @override
  final String email;
  @override
  final String firstName;
  @override
  final String lastName;
  @override
  final String restaurantName;
  @override
  final String businessName;
  @override
  final String address;
  @override
  final String phone;
  @override
  final String? tin;
  @override
  final String? businessPermit;
  final Map<String, dynamic>? _operatingHours;
  @override
  Map<String, dynamic>? get operatingHours {
    final value = _operatingHours;
    if (value == null) return null;
    if (_operatingHours is EqualUnmodifiableMapView) return _operatingHours;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(value);
  }

  @override
  String toString() {
    return 'MerchantRegistrationData(email: $email, firstName: $firstName, lastName: $lastName, restaurantName: $restaurantName, businessName: $businessName, address: $address, phone: $phone, tin: $tin, businessPermit: $businessPermit, operatingHours: $operatingHours)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MerchantRegistrationDataImpl &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.firstName, firstName) ||
                other.firstName == firstName) &&
            (identical(other.lastName, lastName) ||
                other.lastName == lastName) &&
            (identical(other.restaurantName, restaurantName) ||
                other.restaurantName == restaurantName) &&
            (identical(other.businessName, businessName) ||
                other.businessName == businessName) &&
            (identical(other.address, address) || other.address == address) &&
            (identical(other.phone, phone) || other.phone == phone) &&
            (identical(other.tin, tin) || other.tin == tin) &&
            (identical(other.businessPermit, businessPermit) ||
                other.businessPermit == businessPermit) &&
            const DeepCollectionEquality()
                .equals(other._operatingHours, _operatingHours));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      email,
      firstName,
      lastName,
      restaurantName,
      businessName,
      address,
      phone,
      tin,
      businessPermit,
      const DeepCollectionEquality().hash(_operatingHours));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$MerchantRegistrationDataImplCopyWith<_$MerchantRegistrationDataImpl>
      get copyWith => __$$MerchantRegistrationDataImplCopyWithImpl<
          _$MerchantRegistrationDataImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$MerchantRegistrationDataImplToJson(
      this,
    );
  }
}

abstract class _MerchantRegistrationData implements MerchantRegistrationData {
  const factory _MerchantRegistrationData(
          {required final String email,
          required final String firstName,
          required final String lastName,
          required final String restaurantName,
          required final String businessName,
          required final String address,
          required final String phone,
          final String? tin,
          final String? businessPermit,
          final Map<String, dynamic>? operatingHours}) =
      _$MerchantRegistrationDataImpl;

  factory _MerchantRegistrationData.fromJson(Map<String, dynamic> json) =
      _$MerchantRegistrationDataImpl.fromJson;

  @override
  String get email;
  @override
  String get firstName;
  @override
  String get lastName;
  @override
  String get restaurantName;
  @override
  String get businessName;
  @override
  String get address;
  @override
  String get phone;
  @override
  String? get tin;
  @override
  String? get businessPermit;
  @override
  Map<String, dynamic>? get operatingHours;
  @override
  @JsonKey(ignore: true)
  _$$MerchantRegistrationDataImplCopyWith<_$MerchantRegistrationDataImpl>
      get copyWith => throw _privateConstructorUsedError;
}
