# Supabase Database Tables Summary

## Complete Database Schema for Phase 1

### ✅ Authentication & User Management Tables

#### 1. **merchant_users** (Main user table)
**Purpose:** Stores owner and staff user profiles  
**Key Columns:**
- `id` (UUID, PK)
- `auth_id` (UUID) - Links to Supabase Auth
- `restaurant_id` (UUID, FK) - Links to restaurants table
- `email` (VARCHAR)
- `first_name`, `last_name` (VARCHAR)
- `role` (ENUM: 'owner' | 'staff')
- `phone_number` (VARCHAR, nullable)
- `profile_image_url` (VARCHAR, nullable)
- `permissions` (TEXT[], nullable)
- `is_active` (BOOLEAN, default: true)
- `is_online` (BOOLEAN, default: false)
- `last_login_at`, `last_seen_at` (TIMESTAMP, nullable)
- `created_at`, `updated_at` (TIMESTAMP)
- `deactivated_at` (TIMESTAMP, nullable)

**Status:** ✅ Fully Implemented  
**Model:** `user_model.dart`

---

#### 2. **restaurants** (Restaurant/Business table)
**Purpose:** Stores restaurant business information  
**Key Columns:**
- `id` (UUID, PK)
- `owner_id` (UUID, FK) - Links to merchant_users
- `restaurant_name` (VARCHAR)
- `business_name` (VARCHAR)
- `address` (VARCHAR)
- `phone` (VARCHAR)
- `email` (VARCHAR)
- `tin` (VARCHAR, nullable)
- `business_permit` (VARCHAR, nullable)
- `operating_hours` (JSONB, nullable)
- `is_active` (BOOLEAN, default: true)
- `is_verified` (BOOLEAN, default: false)
- `created_at`, `updated_at` (TIMESTAMP)

**Status:** ✅ Fully Implemented  
**Model:** `restaurant_model.dart`

---

#### 3. **staff_invites** (Staff invitation codes)
**Purpose:** Manages invite codes for staff registration  
**Key Columns:**
- `id` (UUID, PK)
- `restaurant_id` (UUID, FK)
- `created_by_user_id` (UUID, FK) - Owner who created invite
- `invite_code` (VARCHAR(6), UNIQUE) - 6-character alphanumeric code
- `is_used` (BOOLEAN, default: false)
- `used_at` (TIMESTAMP, nullable)
- `used_by_user_id` (UUID, FK, nullable) - Staff who used the code
- `created_at` (TIMESTAMP)
- `expires_at` (TIMESTAMP)

**Constraint:** `CHECK (invite_code ~ '^[A-Z0-9]{6}$')`  
**Status:** ✅ Fully Implemented  
**Model:** `user_model.dart` (StaffInvite class)

**Note:** Remember to run `update_invite_code_format.sql` to update the constraint!

---

#### 4. **password_reset_requests** (Password reset workflow)
**Purpose:** Manages password reset requests (approval-based system)  
**Key Columns:**
- `id` (UUID, PK)
- `user_id` (UUID, FK)
- `restaurant_id` (UUID, FK)
- `reason` (TEXT, nullable)
- `status` (ENUM: 'pending' | 'approved' | 'denied')
- `resolved_by_user_id` (UUID, FK, nullable) - Owner who approved/denied
- `resolved_at` (TIMESTAMP, nullable)
- `resolution_notes` (TEXT, nullable)
- `created_at`, `updated_at` (TIMESTAMP)

**Status:** ⚠️ Backend methods exist, UI not implemented  
**Model:** `password_reset_model.dart`

**Workflow:**
1. Staff requests password reset (creates pending request)
2. Owner reviews and approves/denies
3. If approved, staff can set new password
4. System logs the activity

---

#### 5. **merchant_approval_requests** (Owner registration approval)
**Purpose:** Admin approval workflow for new restaurant registrations  
**Key Columns:**
- `id` (UUID, PK)
- `request_type` (VARCHAR) - 'new_registration'
- `submitted_data` (JSONB) - Email, name, restaurant details
- `status` (ENUM: 'pending' | 'approved' | 'denied')
- `reviewed_by` (VARCHAR, nullable) - Admin who reviewed
- `reviewed_at` (TIMESTAMP, nullable)
- `review_notes` (TEXT, nullable)
- `created_at`, `updated_at` (TIMESTAMP)

**Status:** ✅ Implemented in admin web  
**Model:** `merchant_approval_model.dart`

**Note:** Admin web handles approval, not merchant app

---

### 📊 Activity & Logging Tables

#### 6. **user_activity_log** (Audit trail)
**Purpose:** Tracks user actions (login, logout, registration, etc.)  
**Key Columns:**
- `id` (UUID, PK)
- `user_id` (UUID, FK)
- `restaurant_id` (UUID, FK)
- `activity_type` (ENUM: 'login' | 'logout' | 'registered' | 'deactivated' | 'reactivated' | 'password_reset' | 'profile_update')
- `description` (VARCHAR)
- `metadata` (JSONB, nullable)
- `ip_address` (VARCHAR, nullable)
- `user_agent` (TEXT, nullable)
- `created_at` (TIMESTAMP)

**Status:** ✅ Backend methods exist  
**Model:** `activity_log_model.dart`

---

#### 7. **notification_preferences** (User notification settings)
**Purpose:** Stores user notification preferences  
**Key Columns:**
- `id` (UUID, PK)
- `user_id` (UUID, FK)
- `email_notifications` (BOOLEAN, default: true)
- `order_alerts` (BOOLEAN, default: true)
- `staff_activity` (BOOLEAN, default: false)
- `daily_reports` (BOOLEAN, default: true)
- `low_stock_alerts` (BOOLEAN, default: true)
- `created_at`, `updated_at` (TIMESTAMP)

**Status:** ✅ Backend methods exist  
**Model:** `restaurant_model.dart` (NotificationPreferences class)

---

## Phase 1 Completion Checklist

### ✅ Completed Tables & Features:
- [x] `merchant_users` - User profiles (owner + staff)
- [x] `restaurants` - Restaurant information
- [x] `staff_invites` - Staff invite code system
- [x] `merchant_approval_requests` - Owner registration approval (admin web)
- [x] Login authentication
- [x] Staff registration with invite codes
- [x] Copy/delete invite codes

### ⚠️ Partially Implemented (Backend Ready, UI Pending):
- [ ] `password_reset_requests` - Password reset workflow UI
- [ ] `user_activity_log` - Activity logging (auto-logs but no UI to view)
- [ ] `notification_preferences` - Settings page

### 🔄 Required for Phase 1 Completion:

#### Password Reset Flow (Priority: HIGH)
**Tables:** `password_reset_requests`  
**Needed:**
1. UI for staff to request password reset
2. UI for owner to review/approve requests
3. UI for approved user to set new password
4. Activity logging integration

#### Session Management (Priority: MEDIUM)
**Tables:** `merchant_users` (update `last_login_at`, `last_seen_at`, `is_online`)  
**Needed:**
1. Auto-refresh auth tokens
2. Handle session expiry
3. Update online status
4. Logout cleanup

---

## Database Operations Already Implemented

### SupabaseService Methods Available:

**Authentication:**
- `signIn()` ✅
- `signOut()` ✅
- `signUpOwner()` ✅
- `registerStaff()` ✅

**User Management:**
- `createMerchantUser()` ✅
- `getMerchantUserByAuthId()` ✅
- `getMerchantUserById()` ✅
- `getMerchantUserByEmail()` ✅
- `getStaffByRestaurant()` ✅
- `updateUserProfile()` ✅
- `updateUserStatus()` ✅
- `updateOnlineStatus()` ✅
- `toggleStaffStatus()` ✅

**Restaurant:**
- `createRestaurant()` ✅
- `getRestaurant()` ✅
- `updateRestaurant()` ✅

**Staff Invites:**
- `generateInviteCode()` ✅
- `createStaffInvite()` ✅
- `getStaffInviteByCode()` ✅
- `getStaffInvitesByRestaurant()` ✅
- `markInviteAsUsed()` ✅
- `deleteInvite()` ✅

**Password Reset:**
- `createPasswordResetRequest()` ✅
- `getPendingPasswordResets()` ✅
- `approvePasswordReset()` ✅
- `denyPasswordReset()` ✅

**Activity Log:**
- `logActivity()` ✅
- `getRecentActivity()` ✅
- `getUserActivity()` ✅

**Notification Preferences:**
- `getNotificationPreferences()` ✅
- `updateNotificationPreferences()` ✅

---

## Next Steps to Complete Phase 1

### 1. Password Reset Flow Implementation
**Files to create/modify:**
- `lib/features/auth/presentation/pages/password_reset_request_page.dart` (Staff UI)
- `lib/features/staff/presentation/pages/password_reset_review_page.dart` (Owner UI)
- `lib/features/auth/presentation/pages/set_new_password_page.dart` (Post-approval)

### 2. Session Management
**Files to modify:**
- `lib/core/services/supabase_service.dart` (Add session refresh)
- `lib/features/auth/presentation/providers/auth_provider.dart` (Handle expiry)

### 3. Update Development Plan
Mark completed items and update progress tracking.

---

## Important Notes

⚠️ **RLS Policies Required:**
- Ensure all tables have proper Row Level Security policies
- Staff should only see their restaurant's data
- Owners can manage their restaurant's staff
- Activity logs respect privacy boundaries

⚠️ **Database Updates Needed:**
1. Run `update_invite_code_format.sql` to update invite code constraint
2. Verify RLS policies for `user_activity_log` (currently causing errors)
3. Add RLS delete policy for `staff_invites` (for delete button)

⚠️ **Email Confirmation:**
- Currently enabled in Supabase Auth
- Consider disabling for staff (they have invite codes as verification)
- Keep enabled for owners (security)
