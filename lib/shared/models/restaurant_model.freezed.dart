// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'restaurant_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

OperatingHours _$OperatingHoursFromJson(Map<String, dynamic> json) {
  return _OperatingHours.fromJson(json);
}

/// @nodoc
mixin _$OperatingHours {
  TimeSlot get weekday => throw _privateConstructorUsedError;
  TimeSlot get weekend => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $OperatingHoursCopyWith<OperatingHours> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $OperatingHoursCopyWith<$Res> {
  factory $OperatingHoursCopyWith(
          OperatingHours value, $Res Function(OperatingHours) then) =
      _$OperatingHoursCopyWithImpl<$Res, OperatingHours>;
  @useResult
  $Res call({TimeSlot weekday, TimeSlot weekend});

  $TimeSlotCopyWith<$Res> get weekday;
  $TimeSlotCopyWith<$Res> get weekend;
}

/// @nodoc
class _$OperatingHoursCopyWithImpl<$Res, $Val extends OperatingHours>
    implements $OperatingHoursCopyWith<$Res> {
  _$OperatingHoursCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? weekday = null,
    Object? weekend = null,
  }) {
    return _then(_value.copyWith(
      weekday: null == weekday
          ? _value.weekday
          : weekday // ignore: cast_nullable_to_non_nullable
              as TimeSlot,
      weekend: null == weekend
          ? _value.weekend
          : weekend // ignore: cast_nullable_to_non_nullable
              as TimeSlot,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $TimeSlotCopyWith<$Res> get weekday {
    return $TimeSlotCopyWith<$Res>(_value.weekday, (value) {
      return _then(_value.copyWith(weekday: value) as $Val);
    });
  }

  @override
  @pragma('vm:prefer-inline')
  $TimeSlotCopyWith<$Res> get weekend {
    return $TimeSlotCopyWith<$Res>(_value.weekend, (value) {
      return _then(_value.copyWith(weekend: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$OperatingHoursImplCopyWith<$Res>
    implements $OperatingHoursCopyWith<$Res> {
  factory _$$OperatingHoursImplCopyWith(_$OperatingHoursImpl value,
          $Res Function(_$OperatingHoursImpl) then) =
      __$$OperatingHoursImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({TimeSlot weekday, TimeSlot weekend});

  @override
  $TimeSlotCopyWith<$Res> get weekday;
  @override
  $TimeSlotCopyWith<$Res> get weekend;
}

/// @nodoc
class __$$OperatingHoursImplCopyWithImpl<$Res>
    extends _$OperatingHoursCopyWithImpl<$Res, _$OperatingHoursImpl>
    implements _$$OperatingHoursImplCopyWith<$Res> {
  __$$OperatingHoursImplCopyWithImpl(
      _$OperatingHoursImpl _value, $Res Function(_$OperatingHoursImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? weekday = null,
    Object? weekend = null,
  }) {
    return _then(_$OperatingHoursImpl(
      weekday: null == weekday
          ? _value.weekday
          : weekday // ignore: cast_nullable_to_non_nullable
              as TimeSlot,
      weekend: null == weekend
          ? _value.weekend
          : weekend // ignore: cast_nullable_to_non_nullable
              as TimeSlot,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$OperatingHoursImpl implements _OperatingHours {
  const _$OperatingHoursImpl({required this.weekday, required this.weekend});

  factory _$OperatingHoursImpl.fromJson(Map<String, dynamic> json) =>
      _$$OperatingHoursImplFromJson(json);

  @override
  final TimeSlot weekday;
  @override
  final TimeSlot weekend;

  @override
  String toString() {
    return 'OperatingHours(weekday: $weekday, weekend: $weekend)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$OperatingHoursImpl &&
            (identical(other.weekday, weekday) || other.weekday == weekday) &&
            (identical(other.weekend, weekend) || other.weekend == weekend));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, weekday, weekend);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$OperatingHoursImplCopyWith<_$OperatingHoursImpl> get copyWith =>
      __$$OperatingHoursImplCopyWithImpl<_$OperatingHoursImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$OperatingHoursImplToJson(
      this,
    );
  }
}

abstract class _OperatingHours implements OperatingHours {
  const factory _OperatingHours(
      {required final TimeSlot weekday,
      required final TimeSlot weekend}) = _$OperatingHoursImpl;

  factory _OperatingHours.fromJson(Map<String, dynamic> json) =
      _$OperatingHoursImpl.fromJson;

  @override
  TimeSlot get weekday;
  @override
  TimeSlot get weekend;
  @override
  @JsonKey(ignore: true)
  _$$OperatingHoursImplCopyWith<_$OperatingHoursImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

TimeSlot _$TimeSlotFromJson(Map<String, dynamic> json) {
  return _TimeSlot.fromJson(json);
}

/// @nodoc
mixin _$TimeSlot {
  String get open => throw _privateConstructorUsedError;
  String get close => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $TimeSlotCopyWith<TimeSlot> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TimeSlotCopyWith<$Res> {
  factory $TimeSlotCopyWith(TimeSlot value, $Res Function(TimeSlot) then) =
      _$TimeSlotCopyWithImpl<$Res, TimeSlot>;
  @useResult
  $Res call({String open, String close});
}

/// @nodoc
class _$TimeSlotCopyWithImpl<$Res, $Val extends TimeSlot>
    implements $TimeSlotCopyWith<$Res> {
  _$TimeSlotCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? open = null,
    Object? close = null,
  }) {
    return _then(_value.copyWith(
      open: null == open
          ? _value.open
          : open // ignore: cast_nullable_to_non_nullable
              as String,
      close: null == close
          ? _value.close
          : close // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$TimeSlotImplCopyWith<$Res>
    implements $TimeSlotCopyWith<$Res> {
  factory _$$TimeSlotImplCopyWith(
          _$TimeSlotImpl value, $Res Function(_$TimeSlotImpl) then) =
      __$$TimeSlotImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String open, String close});
}

/// @nodoc
class __$$TimeSlotImplCopyWithImpl<$Res>
    extends _$TimeSlotCopyWithImpl<$Res, _$TimeSlotImpl>
    implements _$$TimeSlotImplCopyWith<$Res> {
  __$$TimeSlotImplCopyWithImpl(
      _$TimeSlotImpl _value, $Res Function(_$TimeSlotImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? open = null,
    Object? close = null,
  }) {
    return _then(_$TimeSlotImpl(
      open: null == open
          ? _value.open
          : open // ignore: cast_nullable_to_non_nullable
              as String,
      close: null == close
          ? _value.close
          : close // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$TimeSlotImpl implements _TimeSlot {
  const _$TimeSlotImpl({required this.open, required this.close});

  factory _$TimeSlotImpl.fromJson(Map<String, dynamic> json) =>
      _$$TimeSlotImplFromJson(json);

  @override
  final String open;
  @override
  final String close;

  @override
  String toString() {
    return 'TimeSlot(open: $open, close: $close)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TimeSlotImpl &&
            (identical(other.open, open) || other.open == open) &&
            (identical(other.close, close) || other.close == close));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, open, close);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$TimeSlotImplCopyWith<_$TimeSlotImpl> get copyWith =>
      __$$TimeSlotImplCopyWithImpl<_$TimeSlotImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$TimeSlotImplToJson(
      this,
    );
  }
}

abstract class _TimeSlot implements TimeSlot {
  const factory _TimeSlot(
      {required final String open,
      required final String close}) = _$TimeSlotImpl;

  factory _TimeSlot.fromJson(Map<String, dynamic> json) =
      _$TimeSlotImpl.fromJson;

  @override
  String get open;
  @override
  String get close;
  @override
  @JsonKey(ignore: true)
  _$$TimeSlotImplCopyWith<_$TimeSlotImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

Restaurant _$RestaurantFromJson(Map<String, dynamic> json) {
  return _Restaurant.fromJson(json);
}

/// @nodoc
mixin _$Restaurant {
  String get id => throw _privateConstructorUsedError;
  @JsonKey(name: 'owner_id')
  String get ownerId => throw _privateConstructorUsedError;
  @JsonKey(name: 'restaurant_name')
  String get restaurantName => throw _privateConstructorUsedError;
  @JsonKey(name: 'business_name')
  String get businessName => throw _privateConstructorUsedError;
  String get address => throw _privateConstructorUsedError;
  String get phone => throw _privateConstructorUsedError;
  String get email => throw _privateConstructorUsedError;
  String? get tin => throw _privateConstructorUsedError;
  @JsonKey(name: 'business_permit')
  String? get businessPermit => throw _privateConstructorUsedError;
  @JsonKey(name: 'logo_url')
  String? get logoUrl => throw _privateConstructorUsedError;
  String? get description => throw _privateConstructorUsedError;
  @JsonKey(name: 'cuisine_type')
  String? get cuisineType => throw _privateConstructorUsedError;
  @JsonKey(name: 'operating_hours')
  OperatingHours? get operatingHours => throw _privateConstructorUsedError;
  @JsonKey(name: 'accepts_orders')
  bool get acceptsOrders => throw _privateConstructorUsedError;
  @JsonKey(name: 'is_active')
  bool get isActive => throw _privateConstructorUsedError;
  @JsonKey(name: 'is_verified')
  bool get isVerified => throw _privateConstructorUsedError;
  @JsonKey(name: 'created_at')
  DateTime get createdAt => throw _privateConstructorUsedError;
  @JsonKey(name: 'updated_at')
  DateTime get updatedAt => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $RestaurantCopyWith<Restaurant> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $RestaurantCopyWith<$Res> {
  factory $RestaurantCopyWith(
          Restaurant value, $Res Function(Restaurant) then) =
      _$RestaurantCopyWithImpl<$Res, Restaurant>;
  @useResult
  $Res call(
      {String id,
      @JsonKey(name: 'owner_id') String ownerId,
      @JsonKey(name: 'restaurant_name') String restaurantName,
      @JsonKey(name: 'business_name') String businessName,
      String address,
      String phone,
      String email,
      String? tin,
      @JsonKey(name: 'business_permit') String? businessPermit,
      @JsonKey(name: 'logo_url') String? logoUrl,
      String? description,
      @JsonKey(name: 'cuisine_type') String? cuisineType,
      @JsonKey(name: 'operating_hours') OperatingHours? operatingHours,
      @JsonKey(name: 'accepts_orders') bool acceptsOrders,
      @JsonKey(name: 'is_active') bool isActive,
      @JsonKey(name: 'is_verified') bool isVerified,
      @JsonKey(name: 'created_at') DateTime createdAt,
      @JsonKey(name: 'updated_at') DateTime updatedAt});

  $OperatingHoursCopyWith<$Res>? get operatingHours;
}

/// @nodoc
class _$RestaurantCopyWithImpl<$Res, $Val extends Restaurant>
    implements $RestaurantCopyWith<$Res> {
  _$RestaurantCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? ownerId = null,
    Object? restaurantName = null,
    Object? businessName = null,
    Object? address = null,
    Object? phone = null,
    Object? email = null,
    Object? tin = freezed,
    Object? businessPermit = freezed,
    Object? logoUrl = freezed,
    Object? description = freezed,
    Object? cuisineType = freezed,
    Object? operatingHours = freezed,
    Object? acceptsOrders = null,
    Object? isActive = null,
    Object? isVerified = null,
    Object? createdAt = null,
    Object? updatedAt = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      ownerId: null == ownerId
          ? _value.ownerId
          : ownerId // ignore: cast_nullable_to_non_nullable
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
      email: null == email
          ? _value.email
          : email // ignore: cast_nullable_to_non_nullable
              as String,
      tin: freezed == tin
          ? _value.tin
          : tin // ignore: cast_nullable_to_non_nullable
              as String?,
      businessPermit: freezed == businessPermit
          ? _value.businessPermit
          : businessPermit // ignore: cast_nullable_to_non_nullable
              as String?,
      logoUrl: freezed == logoUrl
          ? _value.logoUrl
          : logoUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      description: freezed == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String?,
      cuisineType: freezed == cuisineType
          ? _value.cuisineType
          : cuisineType // ignore: cast_nullable_to_non_nullable
              as String?,
      operatingHours: freezed == operatingHours
          ? _value.operatingHours
          : operatingHours // ignore: cast_nullable_to_non_nullable
              as OperatingHours?,
      acceptsOrders: null == acceptsOrders
          ? _value.acceptsOrders
          : acceptsOrders // ignore: cast_nullable_to_non_nullable
              as bool,
      isActive: null == isActive
          ? _value.isActive
          : isActive // ignore: cast_nullable_to_non_nullable
              as bool,
      isVerified: null == isVerified
          ? _value.isVerified
          : isVerified // ignore: cast_nullable_to_non_nullable
              as bool,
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

  @override
  @pragma('vm:prefer-inline')
  $OperatingHoursCopyWith<$Res>? get operatingHours {
    if (_value.operatingHours == null) {
      return null;
    }

    return $OperatingHoursCopyWith<$Res>(_value.operatingHours!, (value) {
      return _then(_value.copyWith(operatingHours: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$RestaurantImplCopyWith<$Res>
    implements $RestaurantCopyWith<$Res> {
  factory _$$RestaurantImplCopyWith(
          _$RestaurantImpl value, $Res Function(_$RestaurantImpl) then) =
      __$$RestaurantImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      @JsonKey(name: 'owner_id') String ownerId,
      @JsonKey(name: 'restaurant_name') String restaurantName,
      @JsonKey(name: 'business_name') String businessName,
      String address,
      String phone,
      String email,
      String? tin,
      @JsonKey(name: 'business_permit') String? businessPermit,
      @JsonKey(name: 'logo_url') String? logoUrl,
      String? description,
      @JsonKey(name: 'cuisine_type') String? cuisineType,
      @JsonKey(name: 'operating_hours') OperatingHours? operatingHours,
      @JsonKey(name: 'accepts_orders') bool acceptsOrders,
      @JsonKey(name: 'is_active') bool isActive,
      @JsonKey(name: 'is_verified') bool isVerified,
      @JsonKey(name: 'created_at') DateTime createdAt,
      @JsonKey(name: 'updated_at') DateTime updatedAt});

  @override
  $OperatingHoursCopyWith<$Res>? get operatingHours;
}

/// @nodoc
class __$$RestaurantImplCopyWithImpl<$Res>
    extends _$RestaurantCopyWithImpl<$Res, _$RestaurantImpl>
    implements _$$RestaurantImplCopyWith<$Res> {
  __$$RestaurantImplCopyWithImpl(
      _$RestaurantImpl _value, $Res Function(_$RestaurantImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? ownerId = null,
    Object? restaurantName = null,
    Object? businessName = null,
    Object? address = null,
    Object? phone = null,
    Object? email = null,
    Object? tin = freezed,
    Object? businessPermit = freezed,
    Object? logoUrl = freezed,
    Object? description = freezed,
    Object? cuisineType = freezed,
    Object? operatingHours = freezed,
    Object? acceptsOrders = null,
    Object? isActive = null,
    Object? isVerified = null,
    Object? createdAt = null,
    Object? updatedAt = null,
  }) {
    return _then(_$RestaurantImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      ownerId: null == ownerId
          ? _value.ownerId
          : ownerId // ignore: cast_nullable_to_non_nullable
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
      email: null == email
          ? _value.email
          : email // ignore: cast_nullable_to_non_nullable
              as String,
      tin: freezed == tin
          ? _value.tin
          : tin // ignore: cast_nullable_to_non_nullable
              as String?,
      businessPermit: freezed == businessPermit
          ? _value.businessPermit
          : businessPermit // ignore: cast_nullable_to_non_nullable
              as String?,
      logoUrl: freezed == logoUrl
          ? _value.logoUrl
          : logoUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      description: freezed == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String?,
      cuisineType: freezed == cuisineType
          ? _value.cuisineType
          : cuisineType // ignore: cast_nullable_to_non_nullable
              as String?,
      operatingHours: freezed == operatingHours
          ? _value.operatingHours
          : operatingHours // ignore: cast_nullable_to_non_nullable
              as OperatingHours?,
      acceptsOrders: null == acceptsOrders
          ? _value.acceptsOrders
          : acceptsOrders // ignore: cast_nullable_to_non_nullable
              as bool,
      isActive: null == isActive
          ? _value.isActive
          : isActive // ignore: cast_nullable_to_non_nullable
              as bool,
      isVerified: null == isVerified
          ? _value.isVerified
          : isVerified // ignore: cast_nullable_to_non_nullable
              as bool,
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
class _$RestaurantImpl implements _Restaurant {
  const _$RestaurantImpl(
      {required this.id,
      @JsonKey(name: 'owner_id') required this.ownerId,
      @JsonKey(name: 'restaurant_name') required this.restaurantName,
      @JsonKey(name: 'business_name') required this.businessName,
      required this.address,
      required this.phone,
      required this.email,
      this.tin,
      @JsonKey(name: 'business_permit') this.businessPermit,
      @JsonKey(name: 'logo_url') this.logoUrl,
      this.description,
      @JsonKey(name: 'cuisine_type') this.cuisineType,
      @JsonKey(name: 'operating_hours') this.operatingHours,
      @JsonKey(name: 'accepts_orders') this.acceptsOrders = true,
      @JsonKey(name: 'is_active') this.isActive = true,
      @JsonKey(name: 'is_verified') this.isVerified = false,
      @JsonKey(name: 'created_at') required this.createdAt,
      @JsonKey(name: 'updated_at') required this.updatedAt});

  factory _$RestaurantImpl.fromJson(Map<String, dynamic> json) =>
      _$$RestaurantImplFromJson(json);

  @override
  final String id;
  @override
  @JsonKey(name: 'owner_id')
  final String ownerId;
  @override
  @JsonKey(name: 'restaurant_name')
  final String restaurantName;
  @override
  @JsonKey(name: 'business_name')
  final String businessName;
  @override
  final String address;
  @override
  final String phone;
  @override
  final String email;
  @override
  final String? tin;
  @override
  @JsonKey(name: 'business_permit')
  final String? businessPermit;
  @override
  @JsonKey(name: 'logo_url')
  final String? logoUrl;
  @override
  final String? description;
  @override
  @JsonKey(name: 'cuisine_type')
  final String? cuisineType;
  @override
  @JsonKey(name: 'operating_hours')
  final OperatingHours? operatingHours;
  @override
  @JsonKey(name: 'accepts_orders')
  final bool acceptsOrders;
  @override
  @JsonKey(name: 'is_active')
  final bool isActive;
  @override
  @JsonKey(name: 'is_verified')
  final bool isVerified;
  @override
  @JsonKey(name: 'created_at')
  final DateTime createdAt;
  @override
  @JsonKey(name: 'updated_at')
  final DateTime updatedAt;

  @override
  String toString() {
    return 'Restaurant(id: $id, ownerId: $ownerId, restaurantName: $restaurantName, businessName: $businessName, address: $address, phone: $phone, email: $email, tin: $tin, businessPermit: $businessPermit, logoUrl: $logoUrl, description: $description, cuisineType: $cuisineType, operatingHours: $operatingHours, acceptsOrders: $acceptsOrders, isActive: $isActive, isVerified: $isVerified, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$RestaurantImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.ownerId, ownerId) || other.ownerId == ownerId) &&
            (identical(other.restaurantName, restaurantName) ||
                other.restaurantName == restaurantName) &&
            (identical(other.businessName, businessName) ||
                other.businessName == businessName) &&
            (identical(other.address, address) || other.address == address) &&
            (identical(other.phone, phone) || other.phone == phone) &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.tin, tin) || other.tin == tin) &&
            (identical(other.businessPermit, businessPermit) ||
                other.businessPermit == businessPermit) &&
            (identical(other.logoUrl, logoUrl) || other.logoUrl == logoUrl) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.cuisineType, cuisineType) ||
                other.cuisineType == cuisineType) &&
            (identical(other.operatingHours, operatingHours) ||
                other.operatingHours == operatingHours) &&
            (identical(other.acceptsOrders, acceptsOrders) ||
                other.acceptsOrders == acceptsOrders) &&
            (identical(other.isActive, isActive) ||
                other.isActive == isActive) &&
            (identical(other.isVerified, isVerified) ||
                other.isVerified == isVerified) &&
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
      ownerId,
      restaurantName,
      businessName,
      address,
      phone,
      email,
      tin,
      businessPermit,
      logoUrl,
      description,
      cuisineType,
      operatingHours,
      acceptsOrders,
      isActive,
      isVerified,
      createdAt,
      updatedAt);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$RestaurantImplCopyWith<_$RestaurantImpl> get copyWith =>
      __$$RestaurantImplCopyWithImpl<_$RestaurantImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$RestaurantImplToJson(
      this,
    );
  }
}

abstract class _Restaurant implements Restaurant {
  const factory _Restaurant(
      {required final String id,
      @JsonKey(name: 'owner_id') required final String ownerId,
      @JsonKey(name: 'restaurant_name') required final String restaurantName,
      @JsonKey(name: 'business_name') required final String businessName,
      required final String address,
      required final String phone,
      required final String email,
      final String? tin,
      @JsonKey(name: 'business_permit') final String? businessPermit,
      @JsonKey(name: 'logo_url') final String? logoUrl,
      final String? description,
      @JsonKey(name: 'cuisine_type') final String? cuisineType,
      @JsonKey(name: 'operating_hours') final OperatingHours? operatingHours,
      @JsonKey(name: 'accepts_orders') final bool acceptsOrders,
      @JsonKey(name: 'is_active') final bool isActive,
      @JsonKey(name: 'is_verified') final bool isVerified,
      @JsonKey(name: 'created_at') required final DateTime createdAt,
      @JsonKey(name: 'updated_at')
      required final DateTime updatedAt}) = _$RestaurantImpl;

  factory _Restaurant.fromJson(Map<String, dynamic> json) =
      _$RestaurantImpl.fromJson;

  @override
  String get id;
  @override
  @JsonKey(name: 'owner_id')
  String get ownerId;
  @override
  @JsonKey(name: 'restaurant_name')
  String get restaurantName;
  @override
  @JsonKey(name: 'business_name')
  String get businessName;
  @override
  String get address;
  @override
  String get phone;
  @override
  String get email;
  @override
  String? get tin;
  @override
  @JsonKey(name: 'business_permit')
  String? get businessPermit;
  @override
  @JsonKey(name: 'logo_url')
  String? get logoUrl;
  @override
  String? get description;
  @override
  @JsonKey(name: 'cuisine_type')
  String? get cuisineType;
  @override
  @JsonKey(name: 'operating_hours')
  OperatingHours? get operatingHours;
  @override
  @JsonKey(name: 'accepts_orders')
  bool get acceptsOrders;
  @override
  @JsonKey(name: 'is_active')
  bool get isActive;
  @override
  @JsonKey(name: 'is_verified')
  bool get isVerified;
  @override
  @JsonKey(name: 'created_at')
  DateTime get createdAt;
  @override
  @JsonKey(name: 'updated_at')
  DateTime get updatedAt;
  @override
  @JsonKey(ignore: true)
  _$$RestaurantImplCopyWith<_$RestaurantImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

NotificationPreferences _$NotificationPreferencesFromJson(
    Map<String, dynamic> json) {
  return _NotificationPreferences.fromJson(json);
}

/// @nodoc
mixin _$NotificationPreferences {
  String get id => throw _privateConstructorUsedError;
  @JsonKey(name: 'user_id')
  String get userId => throw _privateConstructorUsedError;
  @JsonKey(name: 'email_notifications')
  bool get emailNotifications => throw _privateConstructorUsedError;
  @JsonKey(name: 'order_alerts')
  bool get orderAlerts => throw _privateConstructorUsedError;
  @JsonKey(name: 'staff_activity')
  bool get staffActivity => throw _privateConstructorUsedError;
  @JsonKey(name: 'daily_reports')
  bool get dailyReports => throw _privateConstructorUsedError;
  @JsonKey(name: 'low_stock_alerts')
  bool get lowStockAlerts => throw _privateConstructorUsedError;
  @JsonKey(name: 'created_at')
  DateTime get createdAt => throw _privateConstructorUsedError;
  @JsonKey(name: 'updated_at')
  DateTime get updatedAt => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $NotificationPreferencesCopyWith<NotificationPreferences> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $NotificationPreferencesCopyWith<$Res> {
  factory $NotificationPreferencesCopyWith(NotificationPreferences value,
          $Res Function(NotificationPreferences) then) =
      _$NotificationPreferencesCopyWithImpl<$Res, NotificationPreferences>;
  @useResult
  $Res call(
      {String id,
      @JsonKey(name: 'user_id') String userId,
      @JsonKey(name: 'email_notifications') bool emailNotifications,
      @JsonKey(name: 'order_alerts') bool orderAlerts,
      @JsonKey(name: 'staff_activity') bool staffActivity,
      @JsonKey(name: 'daily_reports') bool dailyReports,
      @JsonKey(name: 'low_stock_alerts') bool lowStockAlerts,
      @JsonKey(name: 'created_at') DateTime createdAt,
      @JsonKey(name: 'updated_at') DateTime updatedAt});
}

/// @nodoc
class _$NotificationPreferencesCopyWithImpl<$Res,
        $Val extends NotificationPreferences>
    implements $NotificationPreferencesCopyWith<$Res> {
  _$NotificationPreferencesCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? userId = null,
    Object? emailNotifications = null,
    Object? orderAlerts = null,
    Object? staffActivity = null,
    Object? dailyReports = null,
    Object? lowStockAlerts = null,
    Object? createdAt = null,
    Object? updatedAt = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      userId: null == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String,
      emailNotifications: null == emailNotifications
          ? _value.emailNotifications
          : emailNotifications // ignore: cast_nullable_to_non_nullable
              as bool,
      orderAlerts: null == orderAlerts
          ? _value.orderAlerts
          : orderAlerts // ignore: cast_nullable_to_non_nullable
              as bool,
      staffActivity: null == staffActivity
          ? _value.staffActivity
          : staffActivity // ignore: cast_nullable_to_non_nullable
              as bool,
      dailyReports: null == dailyReports
          ? _value.dailyReports
          : dailyReports // ignore: cast_nullable_to_non_nullable
              as bool,
      lowStockAlerts: null == lowStockAlerts
          ? _value.lowStockAlerts
          : lowStockAlerts // ignore: cast_nullable_to_non_nullable
              as bool,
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
abstract class _$$NotificationPreferencesImplCopyWith<$Res>
    implements $NotificationPreferencesCopyWith<$Res> {
  factory _$$NotificationPreferencesImplCopyWith(
          _$NotificationPreferencesImpl value,
          $Res Function(_$NotificationPreferencesImpl) then) =
      __$$NotificationPreferencesImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      @JsonKey(name: 'user_id') String userId,
      @JsonKey(name: 'email_notifications') bool emailNotifications,
      @JsonKey(name: 'order_alerts') bool orderAlerts,
      @JsonKey(name: 'staff_activity') bool staffActivity,
      @JsonKey(name: 'daily_reports') bool dailyReports,
      @JsonKey(name: 'low_stock_alerts') bool lowStockAlerts,
      @JsonKey(name: 'created_at') DateTime createdAt,
      @JsonKey(name: 'updated_at') DateTime updatedAt});
}

/// @nodoc
class __$$NotificationPreferencesImplCopyWithImpl<$Res>
    extends _$NotificationPreferencesCopyWithImpl<$Res,
        _$NotificationPreferencesImpl>
    implements _$$NotificationPreferencesImplCopyWith<$Res> {
  __$$NotificationPreferencesImplCopyWithImpl(
      _$NotificationPreferencesImpl _value,
      $Res Function(_$NotificationPreferencesImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? userId = null,
    Object? emailNotifications = null,
    Object? orderAlerts = null,
    Object? staffActivity = null,
    Object? dailyReports = null,
    Object? lowStockAlerts = null,
    Object? createdAt = null,
    Object? updatedAt = null,
  }) {
    return _then(_$NotificationPreferencesImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      userId: null == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String,
      emailNotifications: null == emailNotifications
          ? _value.emailNotifications
          : emailNotifications // ignore: cast_nullable_to_non_nullable
              as bool,
      orderAlerts: null == orderAlerts
          ? _value.orderAlerts
          : orderAlerts // ignore: cast_nullable_to_non_nullable
              as bool,
      staffActivity: null == staffActivity
          ? _value.staffActivity
          : staffActivity // ignore: cast_nullable_to_non_nullable
              as bool,
      dailyReports: null == dailyReports
          ? _value.dailyReports
          : dailyReports // ignore: cast_nullable_to_non_nullable
              as bool,
      lowStockAlerts: null == lowStockAlerts
          ? _value.lowStockAlerts
          : lowStockAlerts // ignore: cast_nullable_to_non_nullable
              as bool,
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
class _$NotificationPreferencesImpl implements _NotificationPreferences {
  const _$NotificationPreferencesImpl(
      {required this.id,
      @JsonKey(name: 'user_id') required this.userId,
      @JsonKey(name: 'email_notifications') this.emailNotifications = true,
      @JsonKey(name: 'order_alerts') this.orderAlerts = true,
      @JsonKey(name: 'staff_activity') this.staffActivity = false,
      @JsonKey(name: 'daily_reports') this.dailyReports = true,
      @JsonKey(name: 'low_stock_alerts') this.lowStockAlerts = true,
      @JsonKey(name: 'created_at') required this.createdAt,
      @JsonKey(name: 'updated_at') required this.updatedAt});

  factory _$NotificationPreferencesImpl.fromJson(Map<String, dynamic> json) =>
      _$$NotificationPreferencesImplFromJson(json);

  @override
  final String id;
  @override
  @JsonKey(name: 'user_id')
  final String userId;
  @override
  @JsonKey(name: 'email_notifications')
  final bool emailNotifications;
  @override
  @JsonKey(name: 'order_alerts')
  final bool orderAlerts;
  @override
  @JsonKey(name: 'staff_activity')
  final bool staffActivity;
  @override
  @JsonKey(name: 'daily_reports')
  final bool dailyReports;
  @override
  @JsonKey(name: 'low_stock_alerts')
  final bool lowStockAlerts;
  @override
  @JsonKey(name: 'created_at')
  final DateTime createdAt;
  @override
  @JsonKey(name: 'updated_at')
  final DateTime updatedAt;

  @override
  String toString() {
    return 'NotificationPreferences(id: $id, userId: $userId, emailNotifications: $emailNotifications, orderAlerts: $orderAlerts, staffActivity: $staffActivity, dailyReports: $dailyReports, lowStockAlerts: $lowStockAlerts, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$NotificationPreferencesImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.emailNotifications, emailNotifications) ||
                other.emailNotifications == emailNotifications) &&
            (identical(other.orderAlerts, orderAlerts) ||
                other.orderAlerts == orderAlerts) &&
            (identical(other.staffActivity, staffActivity) ||
                other.staffActivity == staffActivity) &&
            (identical(other.dailyReports, dailyReports) ||
                other.dailyReports == dailyReports) &&
            (identical(other.lowStockAlerts, lowStockAlerts) ||
                other.lowStockAlerts == lowStockAlerts) &&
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
      userId,
      emailNotifications,
      orderAlerts,
      staffActivity,
      dailyReports,
      lowStockAlerts,
      createdAt,
      updatedAt);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$NotificationPreferencesImplCopyWith<_$NotificationPreferencesImpl>
      get copyWith => __$$NotificationPreferencesImplCopyWithImpl<
          _$NotificationPreferencesImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$NotificationPreferencesImplToJson(
      this,
    );
  }
}

abstract class _NotificationPreferences implements NotificationPreferences {
  const factory _NotificationPreferences(
          {required final String id,
          @JsonKey(name: 'user_id') required final String userId,
          @JsonKey(name: 'email_notifications') final bool emailNotifications,
          @JsonKey(name: 'order_alerts') final bool orderAlerts,
          @JsonKey(name: 'staff_activity') final bool staffActivity,
          @JsonKey(name: 'daily_reports') final bool dailyReports,
          @JsonKey(name: 'low_stock_alerts') final bool lowStockAlerts,
          @JsonKey(name: 'created_at') required final DateTime createdAt,
          @JsonKey(name: 'updated_at') required final DateTime updatedAt}) =
      _$NotificationPreferencesImpl;

  factory _NotificationPreferences.fromJson(Map<String, dynamic> json) =
      _$NotificationPreferencesImpl.fromJson;

  @override
  String get id;
  @override
  @JsonKey(name: 'user_id')
  String get userId;
  @override
  @JsonKey(name: 'email_notifications')
  bool get emailNotifications;
  @override
  @JsonKey(name: 'order_alerts')
  bool get orderAlerts;
  @override
  @JsonKey(name: 'staff_activity')
  bool get staffActivity;
  @override
  @JsonKey(name: 'daily_reports')
  bool get dailyReports;
  @override
  @JsonKey(name: 'low_stock_alerts')
  bool get lowStockAlerts;
  @override
  @JsonKey(name: 'created_at')
  DateTime get createdAt;
  @override
  @JsonKey(name: 'updated_at')
  DateTime get updatedAt;
  @override
  @JsonKey(ignore: true)
  _$$NotificationPreferencesImplCopyWith<_$NotificationPreferencesImpl>
      get copyWith => throw _privateConstructorUsedError;
}
