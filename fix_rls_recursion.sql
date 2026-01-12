-- =====================================================
-- FIX INFINITE RECURSION IN MERCHANT_USERS RLS POLICY
-- =====================================================
-- Run this in your Supabase SQL Editor immediately

BEGIN;

-- Drop the problematic recursive policy
DROP POLICY IF EXISTS "Users can view users in their restaurant" ON merchant_users;

-- Recreate it WITHOUT recursion using a function approach
CREATE OR REPLACE FUNCTION auth_user_restaurant_id()
RETURNS UUID AS $$
  SELECT restaurant_id FROM merchant_users WHERE auth_id = auth.uid() LIMIT 1;
$$ LANGUAGE sql SECURITY DEFINER STABLE SET search_path = public, pg_temp;

-- Create the corrected policy
CREATE POLICY "Users can view users in their restaurant"
ON merchant_users FOR SELECT
USING (restaurant_id = auth_user_restaurant_id());

-- Also fix the update policy to be consistent
DROP POLICY IF EXISTS "Users can update their own profile" ON merchant_users;
CREATE POLICY "Users can update their own profile"
ON merchant_users FOR UPDATE
USING (auth_id = auth.uid());

-- Add missing SELECT policy for own profile (needed for login)
DROP POLICY IF EXISTS "Users can view own profile" ON merchant_users;
CREATE POLICY "Users can view own profile"
ON merchant_users FOR SELECT
USING (auth_id = auth.uid());

COMMIT;

-- Verify policies
SELECT 
  schemaname,
  tablename,
  policyname,
  permissive,
  roles,
  cmd,
  qual
FROM pg_policies 
WHERE tablename = 'merchant_users'
ORDER BY policyname;
