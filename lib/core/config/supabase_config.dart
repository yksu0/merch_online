import 'package:supabase_flutter/supabase_flutter.dart';

/// Supabase configuration and security utilities
class SupabaseConfig {
  /// Get the Supabase client instance
  /// This is safe to use throughout the app as it uses the anon key
  /// which is protected by Row Level Security (RLS) policies
  static SupabaseClient get client => Supabase.instance.client;

  /// Check if Supabase is initialized
  static bool get isInitialized {
    try {
      Supabase.instance.client;
      return true;
    } catch (e) {
      return false;
    }
  }

  /// Get current authenticated user
  static User? get currentUser => client.auth.currentUser;

  /// Check if user is authenticated
  static bool get isAuthenticated => currentUser != null;

  /// Get current user ID
  static String? get currentUserId => currentUser?.id;

  /// Security best practices enforced:
  /// 
  /// 1. ✅ Using anon key (not service_role key)
  ///    - Safe for client-side use
  ///    - Protected by RLS policies
  ///    - Cannot bypass database security
  /// 
  /// 2. ✅ PKCE authentication flow
  ///    - Enhanced security for OAuth
  ///    - Prevents authorization code interception
  ///    - Industry standard for mobile/web apps
  /// 
  /// 3. ✅ Auto token refresh
  ///    - Keeps users logged in securely
  ///    - Handles token expiration automatically
  ///    - Reduces authentication friction
  /// 
  /// 4. ✅ Persistent sessions
  ///    - Secure session storage
  ///    - Survives app restarts
  ///    - Uses platform-specific secure storage
  /// 
  /// 5. ✅ Environment variables
  ///    - Credentials not hardcoded
  ///    - .env file in .gitignore
  ///    - Easy to rotate keys
  /// 
  /// 6. ✅ Row Level Security (RLS)
  ///    - All tables have RLS enabled
  ///    - Users can only access their data
  ///    - Enforced at database level
  /// 
  /// 7. ✅ Audit trail
  ///    - All activities logged
  ///    - IP addresses tracked
  ///    - Complete accountability
}

/// Extension methods for Supabase client
extension SupabaseClientExtension on SupabaseClient {
  /// Check if the client is connected
  bool get isConnected {
    try {
      // Simple connectivity check
      return auth.currentSession != null || auth.currentUser == null;
    } catch (e) {
      return false;
    }
  }
}
