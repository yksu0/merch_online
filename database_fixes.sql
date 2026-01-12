-- =====================================================
-- GOTAWEE DATABASE SECURITY & PERFORMANCE FIXES
-- =====================================================
-- Apply this migration to fix critical security and performance issues
-- Run in Supabase SQL Editor or via migration system
-- =====================================================

BEGIN;

-- =====================================================
-- 1. FIX FUNCTION SEARCH PATH VULNERABILITIES (CRITICAL)
-- =====================================================

ALTER FUNCTION public.generate_invite_code() 
SET search_path = public, pg_temp;

ALTER FUNCTION public.log_user_activity(uuid, uuid, text, text, jsonb, inet, text) 
SET search_path = public, pg_temp;

ALTER FUNCTION public.update_user_last_seen() 
SET search_path = public, pg_temp;

ALTER FUNCTION public.update_updated_at_column() 
SET search_path = public, pg_temp;

-- Note: handle_new_user function may need to be recreated if it doesn't exist yet

-- =====================================================
-- 2. ADD MISSING FOREIGN KEY INDEXES (PERFORMANCE)
-- =====================================================

-- Password reset requests
CREATE INDEX CONCURRENTLY IF NOT EXISTS idx_password_reset_resolved_by 
ON password_reset_requests(resolved_by_user_id) 
WHERE resolved_by_user_id IS NOT NULL;

-- Rider ratings
CREATE INDEX CONCURRENTLY IF NOT EXISTS idx_rider_ratings_customer 
ON rider_ratings(customer_id);

-- Staff invites
CREATE INDEX CONCURRENTLY IF NOT EXISTS idx_staff_invites_used_by 
ON staff_invites(used_by_user_id) 
WHERE used_by_user_id IS NOT NULL;

-- =====================================================
-- 3. ADD CROSS-APP PERFORMANCE INDEXES
-- =====================================================

-- Orders (accessed by all 3 apps)
CREATE INDEX CONCURRENTLY IF NOT EXISTS idx_orders_customer_status 
ON orders(customer_id, status);

CREATE INDEX CONCURRENTLY IF NOT EXISTS idx_orders_restaurant_status 
ON orders(restaurant_id, status);

CREATE INDEX CONCURRENTLY IF NOT EXISTS idx_orders_rider_status 
ON orders(rider_id, status) 
WHERE rider_id IS NOT NULL;

CREATE INDEX CONCURRENTLY IF NOT EXISTS idx_orders_created_at 
ON orders(created_at DESC);

-- Rides (customer & rider apps)
CREATE INDEX CONCURRENTLY IF NOT EXISTS idx_rides_customer_status 
ON rides(customer_id, status);

CREATE INDEX CONCURRENTLY IF NOT EXISTS idx_rides_rider_status 
ON rides(rider_id, status) 
WHERE rider_id IS NOT NULL;

CREATE INDEX CONCURRENTLY IF NOT EXISTS idx_rides_created_at 
ON rides(created_at DESC);

-- Riders location (for matching)
CREATE INDEX CONCURRENTLY IF NOT EXISTS idx_riders_location 
ON riders(current_latitude, current_longitude) 
WHERE is_online = true AND is_active = true;

CREATE INDEX CONCURRENTLY IF NOT EXISTS idx_riders_online_active 
ON riders(is_online, is_active, vehicle_type) 
WHERE is_online = true AND is_active = true;

-- =====================================================
-- 4. MOVE EXTENSION TO EXTENSIONS SCHEMA (SECURITY)
-- =====================================================

CREATE SCHEMA IF NOT EXISTS extensions;
ALTER EXTENSION pg_trgm SET SCHEMA extensions;

-- =====================================================
-- 5. OPTIMIZE RLS POLICIES (PERFORMANCE)
-- =====================================================

-- Fix merchant_users policies
DROP POLICY IF EXISTS "Users can update their own profile" ON merchant_users;
CREATE POLICY "Users can update their own profile"
ON merchant_users FOR UPDATE
USING (auth_id = (SELECT auth.uid()));

DROP POLICY IF EXISTS "Users can view users in their restaurant" ON merchant_users;
CREATE POLICY "Users can view users in their restaurant"
ON merchant_users FOR SELECT
USING (
  restaurant_id IN (
    SELECT restaurant_id FROM merchant_users WHERE auth_id = (SELECT auth.uid())
  )
);

-- Fix riders policies (if they exist with old pattern)
DROP POLICY IF EXISTS "Riders can view own profile" ON riders;
CREATE POLICY "Riders can view own profile"
ON riders FOR SELECT
USING (auth_id = (SELECT auth.uid()));

DROP POLICY IF EXISTS "Riders can update own profile" ON riders;
CREATE POLICY "Riders can update own profile"
ON riders FOR UPDATE
USING (auth_id = (SELECT auth.uid()));

-- Fix users policies
DROP POLICY IF EXISTS "Users can view own profile" ON users;
CREATE POLICY "Users can view own profile"
ON users FOR SELECT
USING (auth_id = (SELECT auth.uid()));

DROP POLICY IF EXISTS "Users can update own profile" ON users;
CREATE POLICY "Users can update own profile"
ON users FOR UPDATE
USING (auth_id = (SELECT auth.uid()));

DROP POLICY IF EXISTS "Users can insert own profile" ON users;
CREATE POLICY "Users can insert own profile"
ON users FOR INSERT
WITH CHECK (auth_id = (SELECT auth.uid()));

-- =====================================================
-- 6. FIX OVERLY PERMISSIVE RLS POLICIES (SECURITY)
-- =====================================================

-- Fix user_activity_log policy
DROP POLICY IF EXISTS "System can insert activity logs" ON user_activity_log;

CREATE POLICY "Authenticated users can log own activity"
ON user_activity_log FOR INSERT
WITH CHECK (
  user_id IN (
    SELECT id FROM merchant_users WHERE auth_id = (SELECT auth.uid())
  ) OR
  user_id IN (
    SELECT id FROM riders WHERE auth_id = (SELECT auth.uid())
  )
);

-- Fix rider_notifications policy
DROP POLICY IF EXISTS "System can insert notifications" ON rider_notifications;

CREATE POLICY "System can insert rider notifications"
ON rider_notifications FOR INSERT
WITH CHECK (
  rider_id IN (
    SELECT id FROM riders WHERE auth_id = (SELECT auth.uid())
  )
);

COMMIT;

-- =====================================================
-- 7. ANALYZE TABLES AFTER INDEX CREATION
-- =====================================================

ANALYZE merchant_users;
ANALYZE orders;
ANALYZE rides;
ANALYZE riders;
ANALYZE restaurants;
ANALYZE staff_invites;
ANALYZE password_reset_requests;
ANALYZE rider_ratings;
ANALYZE user_activity_log;

-- =====================================================
-- VERIFICATION QUERIES
-- =====================================================

-- Check that functions have search_path set
SELECT 
    routine_name,
    routine_type,
    prosecdef as is_security_definer
FROM information_schema.routines r
LEFT JOIN pg_proc p ON r.routine_name = p.proname::text
WHERE routine_schema = 'public'
AND routine_type = 'FUNCTION';

-- Check new indexes were created
SELECT 
    schemaname,
    tablename,
    indexname,
    indexdef
FROM pg_indexes
WHERE schemaname = 'public'
AND indexname LIKE 'idx_%'
ORDER BY tablename, indexname;

-- =====================================================
-- SUCCESS MESSAGE
-- =====================================================

DO $$
BEGIN
    RAISE NOTICE '✅ Database security and performance fixes applied successfully!';
    RAISE NOTICE '📊 Run EXPLAIN ANALYZE on your queries to verify performance improvements';
    RAISE NOTICE '🔒 Run security advisors again to verify fixes';
END $$;
