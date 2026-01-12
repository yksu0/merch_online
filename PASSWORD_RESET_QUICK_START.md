# Password Reset - Quick Start Guide

## 🚀 Ready to Test? Follow These Steps!

### Step 1: Configure Supabase (One-time Setup)
1. Go to your Supabase Dashboard: https://app.supabase.com
2. Select your project
3. Navigate to **Authentication** → **URL Configuration**
4. Add this URL to the "Redirect URLs" allowlist:
   ```
   http://localhost:5000/#/reset-password
   ```
5. Click "Save"

### Step 2: Verify Email Configuration
1. In Supabase Dashboard, go to **Authentication** → **Email Templates**
2. Ensure "Reset Password" template is enabled
3. **For Production:** Configure custom SMTP (optional but recommended)
4. **For Development:** Supabase's default email service works fine

### Step 3: Run the App
```bash
flutter run -d chrome
```

### Step 4: Test Password Reset
1. **On Login Page:**
   - Click "Forgot Password?" link

2. **On Forgot Password Page:**
   - Enter your email (must exist in database)
   - Click "Send Reset Email"
   - Wait for success message

3. **Check Your Email:**
   - Open your email inbox
   - Look for email from Supabase
   - Check spam folder if not found within 2 minutes

4. **Click Reset Link:**
   - Click the link in the email
   - You'll be redirected to the Reset Password page

5. **Enter New Password:**
   - Enter a strong password (8+ chars, uppercase, lowercase, numbers)
   - Confirm the password
   - Click "Reset Password"

6. **Login with New Password:**
   - After success message and auto-redirect
   - Login with your email and NEW password
   - Success! ✅

---

## ⚡ Quick Test Checklist

- [ ] Supabase redirect URL configured
- [ ] App is running on Chrome
- [ ] Email exists in database (owner or staff)
- [ ] "Forgot Password?" link works
- [ ] Email input validates correctly
- [ ] Reset email received within 2 minutes
- [ ] Reset link redirects to app
- [ ] Password validation works
- [ ] New password is accepted
- [ ] Can login with new password

---

## 🐛 Troubleshooting

### Email Not Received?
- Check spam/junk folder
- Verify email exists in database
- Check Supabase Dashboard → Logs → Auth Logs
- Ensure email provider is configured in Supabase

### Reset Link Not Working?
- Verify redirect URL is in Supabase allowlist
- Clear browser cache
- Try in incognito mode
- Check browser console for errors

### Password Reset Fails?
- Ensure password meets requirements (8+ chars, mixed case, numbers)
- Check if token expired (links expire after 1 hour)
- Request new reset email if token is old

---

## 📋 Password Requirements

Your new password must have:
- ✓ At least 8 characters
- ✓ At least 1 uppercase letter (A-Z)
- ✓ At least 1 lowercase letter (a-z)
- ✓ At least 1 number (0-9)

Example valid passwords:
- `Password123`
- `SecurePass2024`
- `MyNewPwd456`

---

## 🎯 Next Steps

After testing password reset:
1. Review PASSWORD_RESET_TESTING_GUIDE.md for comprehensive testing
2. Test error scenarios (weak passwords, expired tokens, etc.)
3. Update redirect URL for production deployment
4. Move to next Phase 1 task: Session Management

---

## 📚 Documentation Files

For more details, see:
- **PASSWORD_RESET_SUMMARY.md** - Implementation overview
- **PASSWORD_RESET_TESTING_GUIDE.md** - Comprehensive testing
- **PASSWORD_RESET_FLOW_DIAGRAM.md** - Visual flow diagrams
- **PASSWORD_RESET_IMPLEMENTATION.md** - Technical details

---

## 💡 Pro Tips

1. **For Faster Testing:**
   - Use a temporary email service (e.g., Mailinator, Temp-Mail)
   - Or configure a real email you have access to

2. **For Production:**
   - Configure custom SMTP for professional emails
   - Customize email template with your branding
   - Update redirect URL to production domain

3. **Security:**
   - Never share reset links
   - Links expire after 1 hour
   - Tokens are single-use only

---

**Status:** ✅ Implementation Complete - Ready to Test!
**Estimated Testing Time:** 5-10 minutes
**Difficulty:** Easy 🟢
