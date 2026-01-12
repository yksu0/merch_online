import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../services/supabase_service.dart';
import '../../shared/models/user_model.dart';
import 'supabase_providers.dart';

/// Auth state notifier for managing authentication state
class AuthNotifier extends StateNotifier<AsyncValue<User?>> {
  final SupabaseService _supabaseService;

  AuthNotifier(this._supabaseService) : super(const AsyncValue.loading()) {
    _initialize();
  }

  Future<void> _initialize() async {
    try {
      final authUser = _supabaseService.client.auth.currentUser;
      if (authUser != null) {
        final merchantUser = await _supabaseService.getMerchantUserByAuthId(authUser.id);
        state = AsyncValue.data(merchantUser);
      } else {
        state = const AsyncValue.data(null);
      }
    } catch (e, stack) {
      state = AsyncValue.error(e, stack);
    }
  }

  /// Login with email and password
  Future<User?> login(String email, String password) async {
    try {
      state = const AsyncValue.loading();
      
      final response = await _supabaseService.signIn(
        email: email,
        password: password,
      );

      if (response.user == null) {
        throw Exception('Login failed: No user returned');
      }

      final merchantUser = await _supabaseService.getMerchantUserByAuthId(
        response.user!.id,
      );

      if (merchantUser == null) {
        await _supabaseService.signOut();
        throw Exception('Account not found. Please contact admin.');
      }

      if (!merchantUser.isActive) {
        await _supabaseService.signOut();
        throw Exception('Account deactivated. Contact support.');
      }

      // Log successful login
      await _supabaseService.logActivity(
        userId: merchantUser.id,
        restaurantId: merchantUser.restaurantId,
        action: 'login',
        details: {'email': email, 'role': merchantUser.role.toString()},
      );

      state = AsyncValue.data(merchantUser);
      return merchantUser;
    } catch (e, stack) {
      state = AsyncValue.error(e, stack);
      rethrow;
    }
  }

  /// Logout current user
  Future<void> logout() async {
    try {
      final currentUser = state.value;
      
      if (currentUser != null) {
        // Log logout activity
        await _supabaseService.logActivity(
          userId: currentUser.id,
          restaurantId: currentUser.restaurantId,
          action: 'logout',
          details: {'email': currentUser.email},
        );
      }

      await _supabaseService.signOut();
      state = const AsyncValue.data(null);
    } catch (e, stack) {
      state = AsyncValue.error(e, stack);
      rethrow;
    }
  }

  /// Refresh current user data
  Future<void> refresh() async {
    try {
      final authUser = _supabaseService.client.auth.currentUser;
      if (authUser != null) {
        final merchantUser = await _supabaseService.getMerchantUserByAuthId(authUser.id);
        state = AsyncValue.data(merchantUser);
      } else {
        state = const AsyncValue.data(null);
      }
    } catch (e, stack) {
      state = AsyncValue.error(e, stack);
    }
  }
}

/// Auth state provider
final authProvider = StateNotifierProvider<AuthNotifier, AsyncValue<User?>>((ref) {
  final supabaseService = ref.watch(supabaseServiceProvider);
  return AuthNotifier(supabaseService);
});

/// Current user provider (convenience)
final currentUserProvider = Provider<User?>((ref) {
  return ref.watch(authProvider).value;
});

/// Is authenticated provider
final isAuthenticatedProvider = Provider<bool>((ref) {
  return ref.watch(authProvider).value != null;
});
