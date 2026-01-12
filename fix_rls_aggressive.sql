-- =====================================================
-- AGGRESSIVE FIX FOR INFINITE RECURSION
-- =====================================================
-- This completely rebuilds the merchant_users RLS policies

BEGIN;

-- STEP 1: Drop ALL existing policies on merchant_users
DROP POLICY IF EXISTS "Users can view users in their restaurant" ON merchant_users;
DROP POLICY IF EXISTS "Users can update their own profile" ON merchant_users;
DROP POLICY IF EXISTS "Users can view own profile" ON merchant_users;
DROP POLICY IF EXISTS "authenticated_can_insert_own_profile" ON merchant_users;
DROP POLICY IF EXISTS "users_can_view_own_profile" ON merchant_users;
DROP POLICY IF EXISTS "users_can_update_own_profile" ON merchant_users;
DROP POLICY IF EXISTS "owners_can_view_restaurant_users" ON merchant_users;
DROP POLICY IF EXISTS "owners_can_update_staff" ON merchant_users;

-- STEP 2: Create a simple, non-recursive function
CREATE OR REPLACE FUNCTION get_user_restaurant_id(user_auth_id UUID)
RETURNS UUID AS $$
  SELECT restaurant_id FROM merchant_users WHERE auth_id = user_auth_id LIMIT 1;
$$ LANGUAGE sql SECURITY DEFINER STABLE SET search_path = public;

-- STEP 3: Create simple, non-recursive policies
-- Policy 1: Users can view their OWN profile (no recursion - direct auth.uid())
CREATE POLICY "users_select_own"
ON merchant_users FOR SELECT
USING (auth_id = auth.uid());

-- Policy 2: Users can update their OWN profile (no recursion - direct auth.uid())
CREATE POLICY "users_update_own"
ON merchant_users FOR UPDATE
USING (auth_id = auth.uid());

-- Policy 3: Allow insert (needed for registration)
CREATE POLICY "users_insert_own"
ON merchant_users FOR INSERT
WITH CHECK (auth_id = auth.uid());

COMMIT;

-- Verify policies are created
SELECT policyname, cmd FROM pg_policies WHERE tablename = 'merchant_users';
