# Password Reset Testing Guide

## Prerequisites
Before testing the password reset flow, ensure the following are configured in your Supabase project:

### 1. Supabase Email Configuration
1. Go to Supabase Dashboard → Project Settings → Authentication
2. Navigate to "Email Templates" → "Reset Password"
3. Customize the email template (optional)
4. Ensure "Enable email confirmations" is ON
5. Configure SMTP settings or use Supabase's default email service

### 2. Redirect URL Configuration
1. Go to Authentication → URL Configuration
2. Add these redirect URLs to the allowlist:
   - Development: `http://localhost:5000/#/reset-password`
   - Production: `https://your-domain.com/#/reset-password`

### 3. Update SupabaseService Redirect URL
If you're deploying to production, update the redirect URL in `supabase_service.dart`:

```dart
Future<void> requestPasswordReset(String email) async {
  await _client.auth.resetPasswordForEmail(
    email,
    redirectTo: 'https://your-domain.com/#/reset-password', // Update this
  );
}
```

---

## Testing Steps

### Test 1: Request Password Reset
1. **Launch the app**
   ```bash
   flutter run -d chrome
   ```

2. **Navigate to Forgot Password**
   - On the login page, click "Forgot Password?"
   - You should be redirected to the Forgot Password page

3. **Enter email address**
   - Enter a valid email that exists in your `merchant_users` or `admin_users` table
   - Click "Send Reset Email"

4. **Verify success screen**
   - You should see a success message with the email address
   - Instructions on next steps should be displayed

5. **Check email inbox**
   - Check the inbox of the email address you entered
   - You should receive an email from Supabase with a reset link
   - **Note:** Check spam folder if not received within 2 minutes

### Test 2: Reset Password via Email Link
1. **Open the reset email**
   - Click the reset link in the email
   - You should be redirected to the Reset Password page in your app

2. **Enter new password**
   - Enter a new password (must meet requirements):
     - At least 8 characters
     - Contains uppercase letter
     - Contains lowercase letter
     - Contains number
   - Re-enter the same password in "Confirm New Password"
   - Click "Reset Password"

3. **Verify success**
   - You should see a success message
   - The app should automatically redirect to the login page after 2 seconds

4. **Login with new password**
   - Enter your email and the NEW password
   - Click "Sign In"
   - You should be successfully logged in

### Test 3: Error Scenarios

#### 3.1 Invalid Email Format
1. Go to Forgot Password page
2. Enter invalid email (e.g., "notanemail")
3. Click "Send Reset Email"
4. **Expected:** Validation error "Please enter a valid email"

#### 3.2 Non-existent Email
1. Go to Forgot Password page
2. Enter email that doesn't exist in your database
3. Click "Send Reset Email"
4. **Expected:** Success message (security best practice - don't reveal if email exists)
5. **Verify:** No email is sent to non-existent address

#### 3.3 Weak Password
1. Get a reset link from email
2. On Reset Password page, enter weak password (e.g., "pass")
3. Click "Reset Password"
4. **Expected:** Validation errors for password requirements

#### 3.4 Password Mismatch
1. On Reset Password page
2. Enter new password: "NewPass123"
3. Confirm password: "DifferentPass456"
4. Click "Reset Password"
5. **Expected:** Validation error "Passwords do not match"

#### 3.5 Expired Reset Link
1. Request password reset email
2. Wait for the link to expire (default: 1 hour, configurable in Supabase)
3. Click the expired link
4. Try to reset password
5. **Expected:** Error message about expired/invalid token
6. **Action:** User should request a new reset email

#### 3.6 Reused Reset Link
1. Request password reset email
2. Use the link to reset password successfully
3. Try to use the same link again
4. **Expected:** Error message (tokens are single-use)

---

## Manual Testing Checklist

### UI/UX Tests
- [ ] Forgot Password page loads correctly
- [ ] Email input field validates properly
- [ ] Success screen displays after sending reset email
- [ ] "Back to Sign In" link works
- [ ] "Use a different email" link works
- [ ] Reset Password page loads from email link
- [ ] Password visibility toggle works
- [ ] Password strength indicators display (if implemented)
- [ ] Success screen shows after password reset
- [ ] Auto-redirect to login works

### Functional Tests
- [ ] Reset email is sent to valid email addresses
- [ ] Reset link redirects to correct page
- [ ] Password is updated in database
- [ ] User can login with new password
- [ ] Old password no longer works
- [ ] Email is sent within reasonable time (< 2 minutes)
- [ ] Reset token expires after configured time
- [ ] Reset token can only be used once

### Security Tests
- [ ] Password validation enforces strong passwords
- [ ] No sensitive data in URLs or logs
- [ ] Reset tokens are cryptographically secure
- [ ] Email addresses are not revealed for non-existent accounts
- [ ] Rate limiting prevents abuse (Supabase default)

---

## Troubleshooting

### Email Not Received
1. **Check Supabase logs:**
   - Go to Supabase Dashboard → Logs → Auth Logs
   - Look for "password_recovery" events

2. **Verify SMTP configuration:**
   - Go to Project Settings → Authentication
   - Check SMTP settings are correct

3. **Check email provider:**
   - Some email providers (Gmail, Outlook) may filter Supabase emails
   - Check spam/junk folder
   - Add Supabase to safe senders list

### Reset Link Not Working
1. **Verify redirect URL:**
   - Check Supabase Dashboard → Authentication → URL Configuration
   - Ensure your app URL is in the allowlist

2. **Check route configuration:**
   - Verify `/reset-password` route exists in `main.dart`
   - Ensure `ResetPasswordPage` is imported

3. **Browser cache:**
   - Clear browser cache and try again
   - Test in incognito/private mode

### Password Update Fails
1. **Check Supabase Auth status:**
   - Ensure user session is active
   - Verify `isPasswordResetSession` returns true

2. **Check password requirements:**
   - Supabase may have additional password policies
   - Go to Dashboard → Authentication → Policies

3. **Review error logs:**
   - Check browser console for errors
   - Check Supabase logs for auth errors

---

## Production Deployment Checklist

Before deploying to production:

- [ ] Update redirect URL in `supabase_service.dart` to production URL
- [ ] Add production URL to Supabase redirect URL allowlist
- [ ] Configure custom SMTP (optional, recommended for production)
- [ ] Customize email templates with branding
- [ ] Set appropriate token expiry time (default: 1 hour)
- [ ] Enable rate limiting for password reset requests
- [ ] Test password reset flow in production environment
- [ ] Monitor Supabase logs for any issues
- [ ] Set up alerts for failed password reset attempts

---

## Configuration Reference

### Supabase Auth Settings
- **Token Expiry:** 3600 seconds (1 hour) - configurable in Dashboard
- **Rate Limiting:** 4 requests per hour per email - Supabase default
- **Email Provider:** Supabase default or custom SMTP
- **Password Policy:** Minimum 6 characters - can be customized

### App Settings
- **Redirect URL:** `http://localhost:5000/#/reset-password` (development)
- **Auto-redirect Delay:** 2 seconds after successful password reset
- **Password Requirements:**
  - Minimum 8 characters
  - At least 1 uppercase letter
  - At least 1 lowercase letter
  - At least 1 number

---

## Next Steps After Testing

1. ✅ Complete testing checklist
2. ✅ Document any issues found
3. ✅ Update DEVELOPMENT_PLAN.md
4. Move to next Phase 1 task: Session Management
