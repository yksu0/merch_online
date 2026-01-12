import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart' hide User;
import 'package:supabase_flutter/supabase_flutter.dart' as supabase;
import '../services/supabase_service.dart';
import '../../shared/models/user_model.dart';
import '../../shared/models/restaurant_model.dart';

/// Supabase client provider
final supabaseClientProvider = Provider<SupabaseClient>((ref) {
  return Supabase.instance.client;
});

/// Supabase service provider
final supabaseServiceProvider = Provider<SupabaseService>((ref) {
  final client = ref.watch(supabaseClientProvider);
  return SupabaseService(client);
});

/// Current auth user provider
final currentAuthUserProvider = StreamProvider<supabase.User?>((ref) {
  final client = ref.watch(supabaseClientProvider);
  return client.auth.onAuthStateChange.map((event) => event.session?.user);
});

/// Current merchant user provider
final currentMerchantUserProvider = FutureProvider<User?>((ref) async {
  final service = ref.watch(supabaseServiceProvider);
  final authUser = await ref.watch(currentAuthUserProvider.future);
  
  if (authUser == null) return null;
  
  return await service.getMerchantUserByAuthId(authUser.id);
});

/// Current restaurant provider
final currentRestaurantProvider = FutureProvider<Restaurant?>((ref) async {
  final service = ref.watch(supabaseServiceProvider);
  final user = await ref.watch(currentMerchantUserProvider.future);
  
  if (user == null) return null;
  
  return await service.getRestaurantById(user.restaurantId);
});

/// Active staff provider for current restaurant
final activeStaffProvider = FutureProvider<List<User>>((ref) async {
  final service = ref.watch(supabaseServiceProvider);
  final user = await ref.watch(currentMerchantUserProvider.future);
  
  if (user == null) return [];
  
  return await service.getActiveStaff(user.restaurantId);
});

/// Staff statistics provider
final staffStatisticsProvider = FutureProvider<Map<String, int>>((ref) async {
  final service = ref.watch(supabaseServiceProvider);
  final user = await ref.watch(currentMerchantUserProvider.future);
  
  if (user == null) return {};
  
  return await service.getStaffStatistics(user.restaurantId);
});

/// Unused invites provider
final unusedInvitesProvider = FutureProvider.autoDispose((ref) async {
  final service = ref.watch(supabaseServiceProvider);
  final user = await ref.watch(currentMerchantUserProvider.future);
  
  if (user == null) return [];
  
  return await service.getUnusedInvites(user.restaurantId);
});

/// Pending password resets provider
final pendingPasswordResetsProvider = FutureProvider.autoDispose((ref) async {
  final service = ref.watch(supabaseServiceProvider);
  final user = await ref.watch(currentMerchantUserProvider.future);
  
  if (user == null) return [];
  
  return await service.getPendingPasswordResets(user.restaurantId);
});

/// Recent activity provider
final recentActivityProvider = FutureProvider.autoDispose.family<List<dynamic>, int>(
  (ref, limit) async {
    final service = ref.watch(supabaseServiceProvider);
    final user = await ref.watch(currentMerchantUserProvider.future);
    
    if (user == null) return [];
    
    return await service.getRecentActivity(user.restaurantId, limit: limit);
  },
);

/// Notification preferences provider
final notificationPreferencesProvider = FutureProvider.autoDispose((ref) async {
  final service = ref.watch(supabaseServiceProvider);
  final user = await ref.watch(currentMerchantUserProvider.future);
  
  if (user == null) return null;
  
  return await service.getNotificationPreferences(user.id);
});
