import 'package:supabase_flutter/supabase_flutter.dart' hide User;
import '../../shared/models/user_model.dart';
import '../../shared/models/restaurant_model.dart';
import '../../shared/models/password_reset_model.dart';
import '../../shared/models/activity_log_model.dart';

/// Supabase service for database operations
class SupabaseService {
  final SupabaseClient _client;

  SupabaseService(this._client);

  /// Get Supabase client instance
  SupabaseClient get client => _client;

  /// Get current user ID from auth
  String? get currentUserId => _client.auth.currentUser?.id;

  /// Check if user is authenticated
  bool get isAuthenticated => _client.auth.currentUser != null;

  // =====================================================
  // AUTHENTICATION
  // =====================================================

  /// Sign in with email and password
  Future<AuthResponse> signIn({
    required String email,
    required String password,
  }) async {
    return await _client.auth.signInWithPassword(
      email: email,
      password: password,
    );
  }

  /// Sign out current user
  Future<void> signOut() async {
    await _client.auth.signOut();
  }

  /// Sign up new owner with restaurant
  Future<AuthResponse> signUpOwner({
    required String email,
    required String password,
    required String firstName,
    required String lastName,
    required String restaurantName,
    required String businessName,
    required String address,
    required String phone,
    bool isActive = false, // Default to inactive, pending admin approval
  }) async {
    final authResponse = await _client.auth.signUp(
      email: email,
      password: password,
    );

    if (authResponse.user != null) {
      // Create restaurant
      final restaurant = await createRestaurant(
        ownerId: authResponse.user!.id,
        restaurantName: restaurantName,
        businessName: businessName,
        address: address,
        phone: phone,
        email: email,
      );

      // Create merchant user profile (inactive by default)
      await createMerchantUser(
        authId: authResponse.user!.id,
        restaurantId: restaurant.id,
        email: email,
        firstName: firstName,
        lastName: lastName,
        role: UserRole.owner,
        phoneNumber: phone,
        isActive: isActive,
      );
    }

    return authResponse;
  }

  /// Register staff with invite code
  Future<User> registerStaff({
    required String inviteCode,
    required String email,
    required String password,
    required String firstName,
    required String lastName,
    String? phoneNumber,
  }) async {
    // Verify invite code
    final invite = await getStaffInviteByCode(inviteCode);
    
    if (invite == null) {
      throw Exception('Invalid invite code');
    }
    
    if (!invite.isValid) {
      throw Exception('Invite code is expired or already used');
    }

    // Sign up user
    final authResponse = await _client.auth.signUp(
      email: email,
      password: password,
    );

    if (authResponse.user == null) {
      throw Exception('Failed to create user account');
    }

    // Create merchant user profile
    final user = await createMerchantUser(
      authId: authResponse.user!.id,
      restaurantId: invite.restaurantId,
      email: email,
      firstName: firstName,
      lastName: lastName,
      role: UserRole.staff,
      phoneNumber: phoneNumber,
    );

    // Mark invite as used
    await markInviteAsUsed(invite.id, user.id);

    // Log activity
    await logActivity(
      userId: user.id,
      restaurantId: invite.restaurantId,
      activityType: ActivityType.registered,
      description: '$firstName $lastName registered with code $inviteCode',
    );

    return user;
  }

  // =====================================================
  // MERCHANT USERS
  // =====================================================

  /// Create merchant user profile
  Future<User> createMerchantUser({
    required String authId,
    required String restaurantId,
    required String email,
    required String firstName,
    required String lastName,
    required UserRole role,
    String? phoneNumber,
    String? profileImageUrl,
    bool isActive = true,
  }) async {
    // Use SECURITY DEFINER function to bypass RLS during registration
    final response = await _client.rpc('create_merchant_user_for_registration', params: {
      'p_auth_id': authId,
      'p_restaurant_id': restaurantId,
      'p_email': email,
      'p_first_name': firstName,
      'p_last_name': lastName,
      'p_role': role.name,
      'p_phone_number': phoneNumber,
      'p_profile_image_url': profileImageUrl,
      'p_is_active': isActive,
    }).single();

    return User.fromJson(response);
  }

  /// Get merchant user by auth ID
  Future<User?> getMerchantUserByAuthId(String authId) async {
    final response = await _client
        .from('merchant_users')
        .select()
        .eq('auth_id', authId)
        .maybeSingle();

    return response != null ? User.fromJson(response) : null;
  }

  /// Get merchant user by ID
  Future<User?> getMerchantUserById(String userId) async {
    final response = await _client
        .from('merchant_users')
        .select()
        .eq('id', userId)
        .maybeSingle();

    return response != null ? User.fromJson(response) : null;
  }

  /// Get all active staff for a restaurant
  Future<List<User>> getActiveStaff(String restaurantId) async {
    final response = await _client
        .from('merchant_users')
        .select()
        .eq('restaurant_id', restaurantId)
        .eq('role', 'staff')
        .eq('is_active', true)
        .order('created_at', ascending: false);

    return (response as List).map((json) => User.fromJson(json)).toList();
  }

  /// Get all users for a restaurant (including deactivated)
  Future<List<User>> getAllRestaurantUsers(String restaurantId) async {
    final response = await _client
        .from('merchant_users')
        .select()
        .eq('restaurant_id', restaurantId)
        .order('created_at', ascending: false);

    return (response as List).map((json) => User.fromJson(json)).toList();
  }

  /// Update merchant user
  Future<User> updateMerchantUser(String userId, Map<String, dynamic> updates) async {
    final response = await _client
        .from('merchant_users')
        .update(updates)
        .eq('id', userId)
        .select()
        .single();

    return User.fromJson(response);
  }

  /// Deactivate user
  Future<void> deactivateUser(String userId) async {
    await _client.from('merchant_users').update({
      'is_active': false,
      'deactivated_at': DateTime.now().toIso8601String(),
    }).eq('id', userId);
  }

  /// Reactivate user
  Future<void> reactivateUser(String userId) async {
    await _client.from('merchant_users').update({
      'is_active': true,
      'deactivated_at': null,
    }).eq('id', userId);
  }

  /// Update user online status
  Future<void> updateOnlineStatus(String userId, bool isOnline) async {
    await _client.from('merchant_users').update({
      'is_online': isOnline,
      'last_seen_at': DateTime.now().toIso8601String(),
    }).eq('id', userId);
  }

  /// Search users by name
  Future<List<User>> searchUsers(String restaurantId, String query) async {
    final response = await _client
        .from('merchant_users')
        .select()
        .eq('restaurant_id', restaurantId)
        .or('first_name.ilike.%$query%,last_name.ilike.%$query%')
        .order('created_at', ascending: false);

    return (response as List).map((json) => User.fromJson(json)).toList();
  }

  // =====================================================
  // RESTAURANTS
  // =====================================================

  /// Create restaurant
  Future<Restaurant> createRestaurant({
    required String ownerId,
    required String restaurantName,
    required String businessName,
    required String address,
    required String phone,
    required String email,
    String? tin,
    String? businessPermit,
  }) async {
    // Use SECURITY DEFINER function to bypass RLS during registration
    // Function now returns the full restaurant data
    final response = await _client.rpc('create_restaurant_for_owner', params: {
      'p_owner_id': ownerId,
      'p_restaurant_name': restaurantName,
      'p_business_name': businessName,
      'p_address': address,
      'p_phone': phone,
      'p_email': email,
      'p_tin': tin,
      'p_business_permit': businessPermit,
      'p_operating_hours': null,
    }).single();

    return Restaurant.fromJson(response);
  }

  /// Get restaurant by ID
  Future<Restaurant?> getRestaurantById(String restaurantId) async {
    final response = await _client
        .from('restaurants')
        .select()
        .eq('id', restaurantId)
        .maybeSingle();

    return response != null ? Restaurant.fromJson(response) : null;
  }

  /// Update restaurant
  Future<Restaurant> updateRestaurant(
    String restaurantId,
    Map<String, dynamic> updates,
  ) async {
    final response = await _client
        .from('restaurants')
        .update(updates)
        .eq('id', restaurantId)
        .select()
        .single();

    return Restaurant.fromJson(response);
  }

  // =====================================================
  // STAFF INVITES
  // =====================================================

  /// Generate staff invite code
  Future<String> generateInviteCode() async {
    final response = await _client.rpc('generate_invite_code');
    return response as String;
  }

  /// Create staff invite
  Future<StaffInvite> createStaffInvite({
    required String restaurantId,
    required String createdByUserId,
    int expiryDays = 7,
  }) async {
    final inviteCode = await generateInviteCode();
    final expiresAt = DateTime.now().add(Duration(days: expiryDays));

    final response = await _client.from('staff_invites').insert({
      'restaurant_id': restaurantId,
      'created_by_user_id': createdByUserId,
      'invite_code': inviteCode,
      'expires_at': expiresAt.toIso8601String(),
    }).select().single();

    return StaffInvite.fromJson(response);
  }

  /// Get staff invite by code
  Future<StaffInvite?> getStaffInviteByCode(String inviteCode) async {
    final response = await _client
        .from('staff_invites')
        .select()
        .eq('invite_code', inviteCode)
        .maybeSingle();

    return response != null ? StaffInvite.fromJson(response) : null;
  }

  /// Get all invites for a restaurant
  Future<List<StaffInvite>> getRestaurantInvites(String restaurantId) async {
    final response = await _client
        .from('staff_invites')
        .select()
        .eq('restaurant_id', restaurantId)
        .order('created_at', ascending: false);

    return (response as List).map((json) => StaffInvite.fromJson(json)).toList();
  }

  /// Get unused invites for a restaurant
  Future<List<StaffInvite>> getUnusedInvites(String restaurantId) async {
    final response = await _client
        .from('staff_invites')
        .select()
        .eq('restaurant_id', restaurantId)
        .eq('is_used', false)
        .order('created_at', ascending: false);

    return (response as List).map((json) => StaffInvite.fromJson(json)).toList();
  }

  /// Mark invite as used
  Future<void> markInviteAsUsed(String inviteId, String usedByUserId) async {
    await _client.from('staff_invites').update({
      'is_used': true,
      'used_at': DateTime.now().toIso8601String(),
      'used_by_user_id': usedByUserId,
    }).eq('id', inviteId);
  }

  /// Delete invite
  Future<void> deleteInvite(String inviteId) async {
    await _client.from('staff_invites').delete().eq('id', inviteId);
  }

  // =====================================================
  // PASSWORD RESET REQUESTS
  // =====================================================

  /// Create password reset request
  Future<PasswordResetRequest> createPasswordResetRequest({
    required String userId,
    required String restaurantId,
    String? reason,
  }) async {
    final response = await _client.from('password_reset_requests').insert({
      'user_id': userId,
      'restaurant_id': restaurantId,
      'reason': reason,
    }).select().single();

    return PasswordResetRequest.fromJson(response);
  }

  /// Get pending password reset requests for a restaurant
  Future<List<PasswordResetRequest>> getPendingPasswordResets(
    String restaurantId,
  ) async {
    final response = await _client
        .from('password_reset_requests')
        .select()
        .eq('restaurant_id', restaurantId)
        .eq('status', 'pending')
        .order('created_at', ascending: false);

    return (response as List)
        .map((json) => PasswordResetRequest.fromJson(json))
        .toList();
  }

  /// Approve password reset request
  Future<void> approvePasswordReset({
    required String requestId,
    required String resolvedByUserId,
    String? resolutionNotes,
  }) async {
    await _client.from('password_reset_requests').update({
      'status': 'approved',
      'resolved_by_user_id': resolvedByUserId,
      'resolved_at': DateTime.now().toIso8601String(),
      'resolution_notes': resolutionNotes,
    }).eq('id', requestId);
  }

  /// Deny password reset request
  Future<void> denyPasswordReset({
    required String requestId,
    required String resolvedByUserId,
    String? resolutionNotes,
  }) async {
    await _client.from('password_reset_requests').update({
      'status': 'denied',
      'resolved_by_user_id': resolvedByUserId,
      'resolved_at': DateTime.now().toIso8601String(),
      'resolution_notes': resolutionNotes,
    }).eq('id', requestId);
  }

  // =====================================================
  // USER ACTIVITY LOG
  // =====================================================

  /// Log user activity
  Future<UserActivityLog> logActivity({
    required String userId,
    required String restaurantId,
    required ActivityType activityType,
    required String description,
    Map<String, dynamic>? metadata,
    String? ipAddress,
    String? userAgent,
  }) async {
    final response = await _client.from('user_activity_log').insert({
      'user_id': userId,
      'restaurant_id': restaurantId,
      'activity_type': activityType.name,
      'description': description,
      'metadata': metadata,
      'ip_address': ipAddress,
      'user_agent': userAgent,
    }).select().single();

    return UserActivityLog.fromJson(response);
  }

  /// Get recent activity for a restaurant
  Future<List<UserActivityLog>> getRecentActivity(
    String restaurantId, {
    int limit = 50,
  }) async {
    final response = await _client
        .from('user_activity_log')
        .select()
        .eq('restaurant_id', restaurantId)
        .order('created_at', ascending: false)
        .limit(limit);

    return (response as List)
        .map((json) => UserActivityLog.fromJson(json))
        .toList();
  }

  /// Get activity for a specific user
  Future<List<UserActivityLog>> getUserActivity(
    String userId, {
    int limit = 50,
  }) async {
    final response = await _client
        .from('user_activity_log')
        .select()
        .eq('user_id', userId)
        .order('created_at', ascending: false)
        .limit(limit);

    return (response as List)
        .map((json) => UserActivityLog.fromJson(json))
        .toList();
  }

  // =====================================================
  // NOTIFICATION PREFERENCES
  // =====================================================

  /// Get notification preferences for a user
  Future<NotificationPreferences?> getNotificationPreferences(
    String userId,
  ) async {
    final response = await _client
        .from('notification_preferences')
        .select()
        .eq('user_id', userId)
        .maybeSingle();

    return response != null ? NotificationPreferences.fromJson(response) : null;
  }

  /// Create notification preferences
  Future<NotificationPreferences> createNotificationPreferences(
    String userId,
  ) async {
    final response = await _client.from('notification_preferences').insert({
      'user_id': userId,
    }).select().single();

    return NotificationPreferences.fromJson(response);
  }

  /// Update notification preferences
  Future<NotificationPreferences> updateNotificationPreferences(
    String userId,
    Map<String, dynamic> updates,
  ) async {
    final response = await _client
        .from('notification_preferences')
        .update(updates)
        .eq('user_id', userId)
        .select()
        .single();

    return NotificationPreferences.fromJson(response);
  }

  // =====================================================
  // STATISTICS & ANALYTICS
  // =====================================================

  /// Get staff statistics for a restaurant
  Future<Map<String, int>> getStaffStatistics(String restaurantId) async {
    final allUsers = await getAllRestaurantUsers(restaurantId);
    
    final activeStaff = allUsers.where((u) => 
      u.role == UserRole.staff && u.isActive
    ).length;
    
    final onlineStaff = allUsers.where((u) => 
      u.role == UserRole.staff && u.isOnline
    ).length;
    
    final pendingInvites = await getUnusedInvites(restaurantId);
    
    return {
      'total_active_staff': activeStaff,
      'currently_online': onlineStaff,
      'pending_invites': pendingInvites.length,
    };
  }

  // =====================================================
  // MERCHANT APPROVAL REQUESTS
  // =====================================================

  /// Check if email already exists in system
  Future<bool> checkEmailExists(String email) async {
    try {
      // Check pending approval requests (accessible to anon)
      final approvalCheck = await _client
          .from('merchant_approval_requests')
          .select('id')
          .eq('status', 'pending')
          .eq('submitted_data->>email', email)
          .maybeSingle();

      if (approvalCheck != null) return true;

      // Use RPC function to check merchant_users (bypasses RLS)
      final result = await _client.rpc('check_email_exists', params: {
        'check_email': email,
      });

      return result as bool? ?? false;
    } catch (e) {
      // If RPC doesn't exist, just check approval requests
      final approvalCheck = await _client
          .from('merchant_approval_requests')
          .select('id')
          .eq('status', 'pending')
          .eq('submitted_data->>email', email)
          .maybeSingle();

      return approvalCheck != null;
    }
  }

  /// Create merchant registration approval request
  Future<Map<String, dynamic>> createMerchantApprovalRequest({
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
    final emailExists = await checkEmailExists(email);
    if (emailExists) {
      throw Exception('Email already registered or has a pending request');
    }

    final submittedData = {
      'email': email,
      'password_hash': password,
      'first_name': firstName,
      'last_name': lastName,
      'restaurant_name': restaurantName,
      'business_name': businessName,
      'address': address,
      'phone': phone,
      'tin': tin,
      'business_permit': businessPermit,
      'operating_hours': operatingHours,
    };

    final response = await _client.from('merchant_approval_requests').insert({
      'request_type': 'new_registration',
      'status': 'pending',
      'submitted_data': submittedData,
    }).select().single();

    await _logSecurityEvent(
      eventType: 'merchant_registration_request',
      details: {
        'email': email,
        'restaurant_name': restaurantName,
        'request_id': response['id'],
      },
    );

    return response;
  }

  /// Get approval request status by email
  Future<Map<String, dynamic>?> getApprovalRequestByEmail(String email) async {
    final response = await _client
        .from('merchant_approval_requests')
        .select()
        .eq('submitted_data->>email', email)
        .order('created_at', ascending: false)
        .maybeSingle();

    return response;
  }

  /// Log security event
  Future<void> _logSecurityEvent({
    required String eventType,
    Map<String, dynamic>? details,
    String? ipAddress,
    String? userId,
  }) async {
    try {
      await _client.from('security_logs').insert({
        'event_type': eventType,
        'ip_address': ipAddress,
        'user_id': userId,
        'details': details,
      });
    } catch (e) {
      // Silent fail for logging
    }
  }
}
