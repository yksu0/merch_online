# Password Reset Implementation Plan

## Overview
Implement a complete password reset flow for the GoTawee Merchant App using Supabase Auth's built-in password reset functionality.

## Current Status
- **Backend (SupabaseService):** Has `createPasswordResetRequest`, `getPendingPasswordResets`, `approvePasswordReset`, `denyPasswordReset` for staff password reset approval workflow
- **Database Table:** `password_reset_requests` exists for staff-initiated password reset requests (requires owner approval)
- **UI:** `_handleForgotPassword()` in LoginPage shows "coming soon" message
- **Missing:** User-facing password reset flow using Supabase Auth

## Implementation Strategy

### Approach: Use Supabase Auth Built-in Password Reset
Supabase Auth provides native password reset functionality via email:
1. User requests password reset → Supabase sends email with reset link/code
2. User clicks link or enters code → navigates to reset password page
3. User enters new password → Supabase Auth updates password
4. User can log in with new password

**Advantages:**
- Secure, tested, and maintained by Supabase
- Automatic email sending (no custom email service needed)
- Handles token generation, expiry, and validation
- Works seamlessly with existing auth system

### Database Schema
**Note:** We'll use Supabase Auth's built-in password reset, so no custom `password_reset_requests` table is needed for the user-facing flow. The existing `password_reset_requests` table is for staff-initiated requests that require owner approval (different use case).

### Backend Implementation (SupabaseService)

Add these methods to `supabase_service.dart`:

```dart
// =====================================================
// PASSWORD RESET (User-facing, Supabase Auth)
// =====================================================

/// Request password reset email
Future<void> requestPasswordReset(String email) async {
  await _client.auth.resetPasswordForEmail(
    email,
    redirectTo: 'your-app-url/reset-password', // Configure in Supabase dashboard
  );
}

/// Update password with new password (call after user clicks reset link)
Future<void> updatePassword(String newPassword) async {
  await _client.auth.updateUser(
    UserAttributes(password: newPassword),
  );
}

/// Verify if user session is from password reset flow
bool get isPasswordResetSession {
  final event = _client.auth.onAuthStateChange.value.event;
  return event == AuthChangeEvent.passwordRecovery;
}
```

### UI Implementation

#### 1. ForgotPasswordPage
- **Route:** `/forgot-password`
- **Features:**
  - Email input field
  - "Send Reset Email" button
  - Success message: "Check your email for reset instructions"
  - Link back to login

#### 2. ResetPasswordPage
- **Route:** `/reset-password`
- **Features:**
  - New password input
  - Confirm password input
  - "Reset Password" button
  - Success redirect to login

#### 3. Update LoginPage
- Wire up "Forgot Password?" button to navigate to ForgotPasswordPage

### Configuration Required

**Supabase Dashboard Settings:**
1. Go to Authentication → Email Templates
2. Customize "Reset Password" email template
3. Set redirect URL to your app's reset password page
4. Ensure email provider is configured (SendGrid, SMTP, etc.)

### Implementation Steps

1. ✅ Review current backend methods
2. ⏳ Add Supabase Auth password reset methods to SupabaseService
3. ⏳ Create ForgotPasswordPage UI
4. ⏳ Create ResetPasswordPage UI
5. ⏳ Wire up navigation from LoginPage
6. ⏳ Test complete flow
7. ⏳ Update DEVELOPMENT_PLAN.md

### Testing Checklist

- [ ] User can request password reset from login page
- [ ] User receives email with reset link
- [ ] User can click link and land on reset password page
- [ ] User can enter and confirm new password
- [ ] Password is updated in Supabase Auth
- [ ] User can log in with new password
- [ ] Error handling for invalid/expired tokens
- [ ] Error handling for weak passwords
- [ ] Email validation on forgot password page

### Security Considerations

- ✅ Supabase Auth handles token generation and expiry
- ✅ Reset tokens are single-use
- ✅ Tokens expire after configured time (default: 1 hour)
- ✅ Password validation enforced client-side and server-side
- ✅ No sensitive data in URL parameters

---

**Related Tables:**
- `merchant_users` (user accounts)
- `admin_users` (admin accounts)
- `password_reset_requests` (staff-initiated password resets requiring owner approval - different use case)

**Related Phase:**
- Phase 1: Core Authentication & User Management
