import 'dart:io';
import 'dart:math';
import 'package:supabase_flutter/supabase_flutter.dart' hide User;
import '../../shared/models/user_model.dart';
import '../../shared/models/restaurant_model.dart';
import '../../shared/models/password_reset_model.dart';
import '../../shared/models/activity_log_model.dart';
import '../../shared/models/profile_models.dart';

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

  /// Request password reset email (User-facing password reset)
  Future<void> requestPasswordReset(String email) async {
    await _client.auth.resetPasswordForEmail(
      email,
      redirectTo: 'http://localhost:5000/#/reset-password', // Update for production
    );
  }

  /// Update password with new password (after password reset)
  Future<void> updatePassword(String newPassword) async {
    await _client.auth.updateUser(
      UserAttributes(password: newPassword),
    );
  }

  // =====================================================
  // USER PROFILE MANAGEMENT
  // =====================================================

  /// Get current user profile
  Future<User?> getCurrentUserProfile() async {
    final authUser = _client.auth.currentUser;
    if (authUser == null) return null;
    
    return await getMerchantUserByAuthId(authUser.id);
  }

  /// Update current user profile
  Future<User> updateCurrentUserProfile(UpdateProfileRequest request) async {
    final authUser = _client.auth.currentUser;
    if (authUser == null) {
      throw Exception('No authenticated user');
    }

    final user = await getMerchantUserByAuthId(authUser.id);
    if (user == null) {
      throw Exception('User profile not found');
    }

    final updateMap = <String, dynamic>{};
    if (request.firstName != null) updateMap['first_name'] = request.firstName;
    if (request.lastName != null) updateMap['last_name'] = request.lastName;
    if (request.phoneNumber != null) updateMap['phone_number'] = request.phoneNumber;
    if (request.profileImageUrl != null) updateMap['profile_image_url'] = request.profileImageUrl;
    
    if (updateMap.isEmpty) {
      return user; // Nothing to update
    }

    final response = await _client
        .from('merchant_users')
        .update(updateMap)
        .eq('id', user.id)
        .select()
        .single();

    // Log activity
    await logActivity(
      userId: user.id,
      restaurantId: user.restaurantId,
      activityType: ActivityType.profileUpdated,
      description: 'Updated profile: ${updateMap.keys.join(", ")}',
    );

    return User.fromJson(response);
  }

  /// Upload profile image to Supabase Storage
  Future<String> uploadProfileImage(File imageFile, String userId) async {
    final fileExt = imageFile.path.split('.').last;
    final fileName = '$userId-${DateTime.now().millisecondsSinceEpoch}.$fileExt';
    final filePath = 'profile_images/$fileName';

    // Upload to Supabase Storage
    await _client.storage
        .from('merchant-assets')
        .upload(filePath, imageFile);

    // Get public URL
    final imageUrl = _client.storage
        .from('merchant-assets')
        .getPublicUrl(filePath);

    return imageUrl;
  }

  /// Change password (requires current password verification)
  Future<void> changePassword(ChangePasswordRequest request) async {
    final authUser = _client.auth.currentUser;
    if (authUser == null) {
      throw Exception('No authenticated user');
    }

    // Validate request
    if (request.currentPassword.isEmpty) {
      throw Exception('Current password is required');
    }
    if (request.newPassword.isEmpty) {
      throw Exception('New password is required');
    }
    if (request.newPassword.length < 8) {
      throw Exception('New password must be at least 8 characters');
    }
    if (!RegExp(r'[A-Z]').hasMatch(request.newPassword)) {
      throw Exception('New password must contain at least one uppercase letter');
    }
    if (!RegExp(r'[a-z]').hasMatch(request.newPassword)) {
      throw Exception('New password must contain at least one lowercase letter');
    }
    if (!RegExp(r'[0-9]').hasMatch(request.newPassword)) {
      throw Exception('New password must contain at least one number');
    }
    if (request.newPassword != request.confirmPassword) {
      throw Exception('Passwords do not match');
    }
    if (request.currentPassword == request.newPassword) {
      throw Exception('New password must be different from current password');
    }

    // Verify current password by attempting to sign in
    try {
      await _client.auth.signInWithPassword(
        email: authUser.email!,
        password: request.currentPassword,
      );
    } catch (e) {
      throw Exception('Current password is incorrect');
    }

    // Update password
    await _client.auth.updateUser(
      UserAttributes(password: request.newPassword),
    );

    // Log activity
    final user = await getMerchantUserByAuthId(authUser.id);
    if (user != null) {
      await logActivity(
        userId: user.id,
        restaurantId: user.restaurantId,
        activityType: ActivityType.passwordChanged,
        description: 'Password changed via profile settings',
      );
    }
  }

  // =====================================================
  // RESTAURANT PROFILE MANAGEMENT
  // =====================================================

  /// Update restaurant profile
  Future<Restaurant> updateRestaurantProfile(
    String restaurantId,
    UpdateRestaurantRequest request,
  ) async {
    final updateMap = <String, dynamic>{};
    if (request.restaurantName != null) updateMap['restaurant_name'] = request.restaurantName;
    if (request.businessName != null) updateMap['business_name'] = request.businessName;
    if (request.address != null) updateMap['address'] = request.address;
    if (request.phone != null) updateMap['phone'] = request.phone;
    if (request.email != null) updateMap['email'] = request.email;
    if (request.tin != null) updateMap['tin'] = request.tin;
    if (request.businessPermit != null) updateMap['business_permit'] = request.businessPermit;
    if (request.logoUrl != null) updateMap['logo_url'] = request.logoUrl;
    if (request.description != null) updateMap['description'] = request.description;
    if (request.cuisineType != null) updateMap['cuisine_type'] = request.cuisineType;
    if (request.acceptsOrders != null) updateMap['accepts_orders'] = request.acceptsOrders;
    if (request.operatingHours != null) updateMap['operating_hours'] = request.operatingHours;
    
    if (updateMap.isEmpty) {
      final restaurant = await getRestaurantById(restaurantId);
      if (restaurant == null) {
        throw Exception('Restaurant not found');
      }
      return restaurant;
    }

    final response = await _client
        .from('restaurants')
        .update(updateMap)
        .eq('id', restaurantId)
        .select()
        .single();

    // Log activity
    final authUser = _client.auth.currentUser;
    if (authUser != null) {
      final user = await getMerchantUserByAuthId(authUser.id);
      if (user != null) {
        await logActivity(
          userId: user.id,
          restaurantId: restaurantId,
          activityType: ActivityType.restaurantUpdated,
          description: 'Updated restaurant: ${updateMap.keys.join(", ")}',
        );
      }
    }

    return Restaurant.fromJson(response);
  }

  /// Toggle restaurant accepting orders status
  Future<void> toggleAcceptingOrders(String restaurantId, bool accepting) async {
    await _client
        .from('restaurants')
        .update({'accepts_orders': accepting})
        .eq('id', restaurantId);

    // Log activity
    final authUser = _client.auth.currentUser;
    if (authUser != null) {
      final user = await getMerchantUserByAuthId(authUser.id);
      if (user != null) {
        await logActivity(
          userId: user.id,
          restaurantId: restaurantId,
          activityType: ActivityType.restaurantUpdated,
          description: accepting 
              ? 'Restaurant now accepting orders' 
              : 'Restaurant paused accepting orders',
        );
      }
    }
  }

  /// Upload restaurant logo/image to Supabase Storage
  Future<String> uploadRestaurantImage(File imageFile, String restaurantId) async {
    final fileExt = imageFile.path.split('.').last;
    final fileName = '$restaurantId-${DateTime.now().millisecondsSinceEpoch}.$fileExt';
    final filePath = 'restaurant_images/$fileName';

    // Upload to Supabase Storage
    await _client.storage
        .from('merchant-assets')
        .upload(filePath, imageFile);

    // Get public URL
    final imageUrl = _client.storage
        .from('merchant-assets')
        .getPublicUrl(filePath);

    return imageUrl;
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
      // Provide more detailed error message
      final error = authResponse.session == null 
          ? 'Failed to create user account. The email might already be registered or there was a server error.'
          : 'Failed to create user account';
      throw Exception(error);
    }

    // Auto-confirm email for staff using admin API
    // This allows staff to login immediately without email verification
    try {
      await _client.auth.admin.updateUserById(
        authResponse.user!.id,
        attributes: AdminUserAttributes(
          emailConfirm: true,
        ),
      );
    } catch (e) {
      print('Failed to auto-confirm email (non-critical): $e');
      // Continue even if confirmation fails - user can verify via email
    }

    // Create merchant user profile
    User user;
    try {
      user = await createMerchantUser(
        authId: authResponse.user!.id,
        restaurantId: invite.restaurantId,
        email: email,
        firstName: firstName,
        lastName: lastName,
        role: UserRole.staff,
        phoneNumber: phoneNumber,
        isActive: true, // Staff with valid invite codes are immediately active
      );
    } catch (e) {
      // If merchant user creation fails, delete the auth user to prevent orphaned accounts
      if (e.toString().contains('duplicate key') || e.toString().contains('23505')) {
        // Clean up: delete the auth user we just created
        try {
          await _client.auth.admin.deleteUser(authResponse.user!.id);
        } catch (cleanupError) {
          print('Failed to cleanup auth user: $cleanupError');
        }
        throw Exception('This email is already registered. Please delete the existing user from the database first, or contact support.');
      }
      rethrow;
    }

    // Mark invite as used
    await markInviteAsUsed(invite.id, user.id);

    // Log activity (non-blocking - don't fail registration if logging fails)
    try {
      await logActivity(
        userId: user.id,
        restaurantId: invite.restaurantId,
        activityType: ActivityType.registered,
        description: '$firstName $lastName registered with code $inviteCode',
      );
    } catch (e) {
      // Ignore logging errors during registration
      print('Failed to log staff registration activity: $e');
    }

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
    // Generate a random 6-character alphanumeric code (uppercase letters and numbers)
    final random = Random();
    const chars = 'ABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789';
    String code = '';
    
    for (int i = 0; i < 6; i++) {
      code += chars[random.nextInt(chars.length)];
    }
    
    // Check if code already exists
    final existing = await _client
        .from('staff_invites')
        .select('invite_code')
        .eq('invite_code', code)
        .eq('is_used', false)
        .maybeSingle();
    
    // If code exists, generate a new one recursively
    if (existing != null) {
      return generateInviteCode();
    }
    
    return code;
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
