# Password Reset Flow Diagram

```
┌─────────────────────────────────────────────────────────────────────┐
│                        PASSWORD RESET FLOW                          │
└─────────────────────────────────────────────────────────────────────┘

┌───────────────┐
│  Login Page   │
│               │
│  [Sign In]    │
│  [Forgot      │◄─────────────────────────┐
│   Password?]  │                          │
└───────┬───────┘                          │
        │ Click "Forgot Password?"         │
        ▼                                  │
┌───────────────────┐                      │
│ Forgot Password   │                      │
│ Page              │                      │
│                   │                      │
│ Enter Email:      │                      │
│ [____________]    │                      │
│                   │                      │
│ [Send Reset Email]│                      │
└───────┬───────────┘                      │
        │ Submit email                     │
        ▼                                  │
┌───────────────────┐                      │
│ Success Screen    │                      │
│                   │                      │
│ ✓ Email Sent!     │                      │
│                   │                      │
│ Check your inbox  │                      │
│ user@email.com    │                      │
│                   │                      │
│ [Back to Sign In] │──────────────────────┘
│ [Different Email] │
└───────────────────┘
        │
        │ Supabase sends email
        ▼
┌───────────────────┐
│   User's Email    │
│   Inbox           │
│                   │
│ ✉ Password Reset  │
│   Request         │
│                   │
│ Click here to     │
│ reset password ───┼──┐
└───────────────────┘  │
                       │ Click reset link
                       ▼
┌───────────────────────────┐
│ Reset Password Page       │
│                           │
│ New Password:             │
│ [____________] 👁         │
│                           │
│ Confirm Password:         │
│ [____________] 👁         │
│                           │
│ ℹ Requirements:           │
│ • 8+ characters           │
│ • Uppercase & lowercase   │
│ • Numbers                 │
│                           │
│ [Reset Password]          │
└───────┬───────────────────┘
        │ Submit new password
        ▼
┌───────────────────┐
│ Success Screen    │
│                   │
│ ✓ Password Reset! │
│                   │
│ Redirecting...    │
│ ⟳                 │
└───────┬───────────┘
        │ Auto-redirect (2s)
        ▼
┌───────────────┐
│  Login Page   │
│               │
│  [Sign In]    │
│  with new     │
│  password     │
└───────────────┘
```

---

## Technical Flow

```
User Actions                 App                      Supabase
─────────────               ───                      ────────

Click "Forgot              Navigate to
Password?"  ────────────►  ForgotPasswordPage
                                │
Enter email &                   │
click "Send"  ──────────────────┤
                                │
                           Validate email
                                │
                           Call supabaseService
                           .requestPasswordReset()
                                │
                                └──────────────────► resetPasswordForEmail()
                                                            │
                                                     Generate secure token
                                                            │
                                                     Store token in auth.users
                                                            │
                                                     Send email with link:
                                                     app-url/reset-password
                                                     ?token=abc123&type=recovery
                                                            │
Check email  ◄─────────────────────────────────────────────┘
inbox
    │
Click reset
link in email ──────────────────►  Supabase redirects to:
                                   app-url/reset-password
                                   with token in URL
                                        │
                                   App navigates to
                                   ResetPasswordPage
                                        │
Enter new                               │
password &  ─────────────────────────────┤
click "Reset"                           │
                                   Validate password
                                   (strength check)
                                        │
                                   Call supabaseService
                                   .updatePassword()
                                        │
                                        └──────────────────► updateUser()
                                                                  │
                                                           Verify token
                                                                  │
                                                           Update password
                                                           in auth.users
                                                                  │
                                                           Invalidate token
                                                                  │
Success! ◄──────────────────────────────────────────────────────┘
    │
Auto-redirect
to login
    │
Login with
new password ──────────────────►  signInWithPassword()
                                        │
                                        └──────────────────► Authenticate
                                                                  │
Logged in! ◄──────────────────────────────────────────────────────┘
```

---

## Error Scenarios

### 1. Invalid Email Format
```
User enters: "notanemail"
              ↓
App validates: ❌ "Please enter a valid email"
              ↓
User corrects email and retries
```

### 2. Password Too Weak
```
User enters: "pass"
              ↓
App validates: ❌ "Password must be at least 8 characters"
              ↓
User enters stronger password
```

### 3. Password Mismatch
```
New Password: "NewPass123"
Confirm:      "DifferentPass456"
              ↓
App validates: ❌ "Passwords do not match"
              ↓
User corrects and retries
```

### 4. Expired Token
```
User clicks old reset link (>1 hour)
              ↓
Supabase: ❌ Token expired
              ↓
App shows: "Reset link expired. Please request a new one."
              ↓
User requests new reset email
```

### 5. Token Already Used
```
User uses reset link successfully
              ↓
User tries to use same link again
              ↓
Supabase: ❌ Token already used
              ↓
App shows: "This reset link has been used. Please request a new one."
```

---

## Database & Authentication Flow

```
┌──────────────────────┐
│   auth.users         │  ◄── Managed by Supabase Auth
│   (Supabase table)   │
├──────────────────────┤
│ - id (UUID)          │
│ - email              │
│ - encrypted_password │  ◄── Updated on password reset
│ - recovery_token     │  ◄── Generated for reset
│ - recovery_sent_at   │  ◄── Timestamp for expiry check
└──────────────────────┘
        │
        │ References
        ▼
┌──────────────────────┐
│  merchant_users      │  ◄── Custom user profile table
│  (public schema)     │
├──────────────────────┤
│ - id (UUID)          │
│ - auth_id (FK)       │  ◄── Links to auth.users.id
│ - email              │
│ - first_name         │
│ - last_name          │
│ - role               │
│ - is_active          │
└──────────────────────┘
```

**Note:** Password reset ONLY affects `auth.users` table (Supabase Auth).
The `password_reset_requests` table is for a DIFFERENT use case (staff-initiated password reset requests requiring owner approval).

---

## Security Measures

```
┌─────────────────────────────────────────────────────────┐
│                    SECURITY LAYERS                      │
├─────────────────────────────────────────────────────────┤
│                                                         │
│  1. Token Generation                                    │
│     ✓ Cryptographically secure random tokens           │
│     ✓ Stored hashed in database                        │
│                                                         │
│  2. Token Validation                                    │
│     ✓ Check if token exists                            │
│     ✓ Check if token expired (<1 hour)                 │
│     ✓ Check if token already used                      │
│                                                         │
│  3. Password Requirements                               │
│     ✓ Minimum 8 characters                             │
│     ✓ At least 1 uppercase letter                      │
│     ✓ At least 1 lowercase letter                      │
│     ✓ At least 1 number                                │
│                                                         │
│  4. Rate Limiting                                       │
│     ✓ Max 4 reset requests per hour per email          │
│     ✓ Prevents brute force attacks                     │
│                                                         │
│  5. Email Validation                                    │
│     ✓ Valid email format required                      │
│     ✓ No enumeration (same message for valid/invalid)  │
│                                                         │
│  6. HTTPS/SSL                                           │
│     ✓ All communication encrypted                      │
│     ✓ Tokens never exposed in plain text               │
│                                                         │
└─────────────────────────────────────────────────────────┘
```

---

## Files & Routes Map

```
Routes:
  / (root)              → LoginPage
  /reset-password       → ResetPasswordPage
  (programmatic)        → ForgotPasswordPage

Files Created:
  lib/features/auth/presentation/pages/
    ├─ forgot_password_page.dart      (378 lines)
    └─ reset_password_page.dart       (357 lines)

Files Modified:
  lib/features/auth/presentation/pages/
    └─ login_page.dart                (+1 import, navigation)
  lib/core/services/
    └─ supabase_service.dart          (+3 methods)
  lib/
    └─ main.dart                      (route config)

Documentation:
  ├─ PASSWORD_RESET_IMPLEMENTATION.md
  ├─ PASSWORD_RESET_TESTING_GUIDE.md
  ├─ PASSWORD_RESET_SUMMARY.md
  └─ PASSWORD_RESET_FLOW_DIAGRAM.md  (this file)
```
