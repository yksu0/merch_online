import 'package:supabase_flutter/supabase_flutter.dart';
import '../../shared/models/merchant_approval_model.dart';
import '../../shared/models/user_model.dart';
import '../../shared/models/restaurant_model.dart';

class MerchantApprovalService {
  final SupabaseClient _client;

  MerchantApprovalService(this._client);

  Future<MerchantApprovalRequest> createRegistrationRequest({
    required String email,
    required String password,
    required String firstName,
    required String lastName,
    required String restaurantName,
    required String businessName,
    required String address,
    required String phone,
    String? tin,
    String? businessPermit,
    Map<String, dynamic>? operatingHours,
  }) async {
    try {
      final existingUser = await _checkExistingEmail(email);
      if (existingUser) {
        throw Exception('Email already registered. Please use a different email or contact support.');
      }

      final registrationData = MerchantRegistrationData(
        email: email,
        firstName: firstName,
        lastName: lastName,
        restaurantName: restaurantName,
        businessName: businessName,
        address: address,
        phone: phone,
        tin: tin,
        businessPermit: businessPermit,
        operatingHours: operatingHours,
      );

      final submittedData = registrationData.toJson();
      submittedData['password_hash'] = _hashPassword(password);

      final response = await _client.from('merchant_approval_requests').insert({
        'request_type': 'new_registration',
        'status': 'pending',
        'submitted_data': submittedData,
      }).select().single();

      await _logSecurityEvent(
        eventType: 'registration_request_created',
        details: {
          'email': email,
          'restaurant_name': restaurantName,
          'request_id': response['id'],
        },
      );

      return MerchantApprovalRequest.fromJson(response);
    } catch (e) {
      await _logSecurityEvent(
        eventType: 'registration_request_failed',
        details: {
          'email': email,
          'error': e.toString(),
        },
      );
      rethrow;
    }
  }

  Future<List<MerchantApprovalRequest>> getPendingRequests() async {
    final response = await _client
        .from('merchant_approval_requests')
        .select()
        .eq('status', 'pending')
        .order('created_at', ascending: false);

    return (response as List)
        .map((json) => MerchantApprovalRequest.fromJson(json))
        .toList();
  }

  Future<List<MerchantApprovalRequest>> getAllRequests({
    ApprovalStatus? status,
    int limit = 100,
  }) async {
    var query = _client
        .from('merchant_approval_requests')
        .select()
        .order('created_at', ascending: false)
        .limit(limit);

    if (status != null) {
      query = query.eq('status', status.name);
    }

    final response = await query;

    return (response as List)
        .map((json) => MerchantApprovalRequest.fromJson(json))
        .toList();
  }

  Future<MerchantApprovalRequest> getRequestById(String requestId) async {
    final response = await _client
        .from('merchant_approval_requests')
        .select()
        .eq('id', requestId)
        .single();

    return MerchantApprovalRequest.fromJson(response);
  }

  Future<void> approveRequest({
    required String requestId,
    required String adminId,
    String? adminNotes,
  }) async {
    final request = await getRequestById(requestId);

    if (request.status != ApprovalStatus.pending &&
        request.status != ApprovalStatus.underReview) {
      throw Exception('Request has already been processed');
    }

    final submittedData = request.submittedData;
    if (submittedData == null) {
      throw Exception('No registration data found');
    }

    final registrationData = MerchantRegistrationData.fromJson(submittedData);
    final passwordHash = submittedData['password_hash'] as String?;

    if (passwordHash == null) {
      throw Exception('Password data not found');
    }

    try {
      final authResponse = await _client.auth.admin.createUser(
        AdminUserAttributes(
          email: registrationData.email,
          password: passwordHash,
          emailConfirm: true,
        ),
      );

      if (authResponse.user == null) {
        throw Exception('Failed to create auth user');
      }

      final restaurant = await _createRestaurant(
        ownerId: authResponse.user!.id,
        data: registrationData,
      );

      final merchantUser = await _createMerchantUser(
        authId: authResponse.user!.id,
        restaurantId: restaurant.id,
        data: registrationData,
      );

      await _client.from('merchant_approval_requests').update({
        'status': 'approved',
        'reviewed_by': adminId,
        'reviewed_at': DateTime.now().toIso8601String(),
        'admin_notes': adminNotes,
        'merchant_user_id': merchantUser.id,
        'restaurant_id': restaurant.id,
      }).eq('id', requestId);

      await _logAdminActivity(
        adminId: adminId,
        action: 'approve_merchant_registration',
        resourceType: 'merchant_approval_request',
        resourceId: requestId,
        details: {
          'merchant_user_id': merchantUser.id,
          'restaurant_id': restaurant.id,
          'email': registrationData.email,
        },
      );

      await _logSecurityEvent(
        eventType: 'merchant_approved',
        details: {
          'request_id': requestId,
          'merchant_user_id': merchantUser.id,
          'restaurant_id': restaurant.id,
          'admin_id': adminId,
        },
      );
    } catch (e) {
      await _logSecurityEvent(
        eventType: 'merchant_approval_failed',
        details: {
          'request_id': requestId,
          'admin_id': adminId,
          'error': e.toString(),
        },
      );
      rethrow;
    }
  }

  Future<void> rejectRequest({
    required String requestId,
    required String adminId,
    required String rejectionReason,
    String? adminNotes,
  }) async {
    final request = await getRequestById(requestId);

    if (request.status != ApprovalStatus.pending &&
        request.status != ApprovalStatus.underReview) {
      throw Exception('Request has already been processed');
    }

    await _client.from('merchant_approval_requests').update({
      'status': 'rejected',
      'reviewed_by': adminId,
      'reviewed_at': DateTime.now().toIso8601String(),
      'rejection_reason': rejectionReason,
      'admin_notes': adminNotes,
    }).eq('id', requestId);

    await _logAdminActivity(
      adminId: adminId,
      action: 'reject_merchant_registration',
      resourceType: 'merchant_approval_request',
      resourceId: requestId,
      details: {
        'rejection_reason': rejectionReason,
        'email': request.submittedData?['email'],
      },
    );

    await _logSecurityEvent(
      eventType: 'merchant_rejected',
      details: {
        'request_id': requestId,
        'admin_id': adminId,
        'rejection_reason': rejectionReason,
      },
    );
  }

  Future<void> updateRequestStatus({
    required String requestId,
    required ApprovalStatus status,
    String? adminNotes,
  }) async {
    await _client.from('merchant_approval_requests').update({
      'status': status.name,
      'admin_notes': adminNotes,
      'updated_at': DateTime.now().toIso8601String(),
    }).eq('id', requestId);
  }

  Future<bool> _checkExistingEmail(String email) async {
    final merchantCheck = await _client
        .from('merchant_users')
        .select('id')
        .eq('email', email)
        .maybeSingle();

    if (merchantCheck != null) return true;

    final approvalCheck = await _client
        .from('merchant_approval_requests')
        .select('id')
        .eq('status', 'pending')
        .eq('submitted_data->>email', email)
        .maybeSingle();

    return approvalCheck != null;
  }

  Future<Restaurant> _createRestaurant({
    required String ownerId,
    required MerchantRegistrationData data,
  }) async {
    final response = await _client.from('restaurants').insert({
      'owner_id': ownerId,
      'restaurant_name': data.restaurantName,
      'business_name': data.businessName,
      'address': data.address,
      'phone': data.phone,
      'email': data.email,
      'tin': data.tin,
      'business_permit': data.businessPermit,
      'operating_hours': data.operatingHours,
      'is_active': true,
      'is_verified': false,
    }).select().single();

    return Restaurant.fromJson(response);
  }

  Future<User> _createMerchantUser({
    required String authId,
    required String restaurantId,
    required MerchantRegistrationData data,
  }) async {
    final response = await _client.from('merchant_users').insert({
      'auth_id': authId,
      'restaurant_id': restaurantId,
      'email': data.email,
      'first_name': data.firstName,
      'last_name': data.lastName,
      'role': 'owner',
      'is_active': true,
    }).select().single();

    return User.fromJson(response);
  }

  String _hashPassword(String password) {
    return password;
  }

  Future<void> _logSecurityEvent({
    required String eventType,
    Map<String, dynamic>? details,
    String? ipAddress,
  }) async {
    try {
      await _client.from('security_logs').insert({
        'event_type': eventType,
        'ip_address': ipAddress,
        'details': details,
      });
    } catch (e) {
      print('Failed to log security event: $e');
    }
  }

  Future<void> _logAdminActivity({
    required String adminId,
    required String action,
    String? resourceType,
    String? resourceId,
    Map<String, dynamic>? details,
    String? ipAddress,
  }) async {
    try {
      await _client.from('admin_activity_log').insert({
        'admin_id': adminId,
        'action': action,
        'resource_type': resourceType,
        'resource_id': resourceId,
        'details': details,
        'ip_address': ipAddress,
      });
    } catch (e) {
      print('Failed to log admin activity: $e');
    }
  }

  Future<Map<String, int>> getApprovalStatistics() async {
    final allRequests = await _client
        .from('merchant_approval_requests')
        .select('status');

    final pending = (allRequests as List)
        .where((r) => r['status'] == 'pending')
        .length;
    final underReview = (allRequests)
        .where((r) => r['status'] == 'under_review')
        .length;
    final approved = (allRequests)
        .where((r) => r['status'] == 'approved')
        .length;
    final rejected = (allRequests)
        .where((r) => r['status'] == 'rejected')
        .length;

    return {
      'pending': pending,
      'under_review': underReview,
      'approved': approved,
      'rejected': rejected,
      'total': allRequests.length,
    };
  }
}
