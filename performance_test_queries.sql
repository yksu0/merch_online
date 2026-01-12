-- =====================================================
-- GOTAWEE DATABASE PERFORMANCE TEST QUERIES
-- =====================================================
-- Run these in Supabase SQL Editor to test query performance
-- EXPLAIN ANALYZE shows actual execution time and query plan
-- =====================================================

-- =====================================================
-- 1. TEST MERCHANT USER QUERIES (Your App)
-- =====================================================

-- Test 1: Get user by auth_id (login query)
EXPLAIN ANALYZE
SELECT * FROM merchant_users 
WHERE auth_id = '00000000-0000-0000-0000-000000000000'::uuid;
-- Expected: Index Scan on idx_merchant_users_auth_id
-- Target: < 1ms

-- Test 2: Get all users in a restaurant (staff list)
EXPLAIN ANALYZE
SELECT * FROM merchant_users 
WHERE restaurant_id = '00000000-0000-0000-0000-000000000000'::uuid
AND is_active = true;
-- Expected: Index Scan on idx_merchant_users_restaurant_id
-- Target: < 5ms

-- Test 3: Search users by name (with trigram index)
EXPLAIN ANALYZE
SELECT * FROM merchant_users 
WHERE first_name || ' ' || last_name ILIKE '%john%'
LIMIT 20;
-- Expected: Uses idx_merchant_users_name_trgm
-- Target: < 10ms

-- =====================================================
-- 2. TEST CROSS-APP QUERIES (Orders)
-- =====================================================

-- Test 4: Get customer orders with status (new index)
EXPLAIN ANALYZE
SELECT * FROM orders 
WHERE customer_id = '00000000-0000-0000-0000-000000000000'::uuid
AND status = 'pending'
ORDER BY created_at DESC
LIMIT 20;
-- Expected: Index Scan on idx_orders_customer_status
-- Target: < 5ms

-- Test 5: Get restaurant orders (merchant app)
EXPLAIN ANALYZE
SELECT * FROM orders 
WHERE restaurant_id = '00000000-0000-0000-0000-000000000000'::uuid
AND status IN ('pending', 'preparing', 'ready')
ORDER BY created_at DESC;
-- Expected: Index Scan on idx_orders_restaurant_status
-- Target: < 10ms

-- Test 6: Get rider assigned orders (rider app)
EXPLAIN ANALYZE
SELECT * FROM orders 
WHERE rider_id = '00000000-0000-0000-0000-000000000000'::uuid
AND status IN ('ready', 'delivering')
ORDER BY created_at DESC;
-- Expected: Index Scan on idx_orders_rider_status
-- Target: < 5ms

-- =====================================================
-- 3. TEST RIDE QUERIES (Customer & Rider Apps)
-- =====================================================

-- Test 7: Get customer rides
EXPLAIN ANALYZE
SELECT * FROM rides 
WHERE customer_id = '00000000-0000-0000-0000-000000000000'::uuid
AND status = 'active'
ORDER BY created_at DESC;
-- Expected: Index Scan on idx_rides_customer_status
-- Target: < 5ms

-- Test 8: Get rider assigned rides
EXPLAIN ANALYZE
SELECT * FROM rides 
WHERE rider_id = '00000000-0000-0000-0000-000000000000'::uuid
AND status IN ('active', 'picking_up')
ORDER BY created_at DESC;
-- Expected: Index Scan on idx_rides_rider_status
-- Target: < 5ms

-- =====================================================
-- 4. TEST LOCATION-BASED QUERIES (Rider Matching)
-- =====================================================

-- Test 9: Find online riders near location
EXPLAIN ANALYZE
SELECT * FROM riders 
WHERE is_online = true 
AND is_active = true
AND current_latitude BETWEEN 14.5 AND 14.6
AND current_longitude BETWEEN 120.9 AND 121.0
LIMIT 10;
-- Expected: Index Scan on idx_riders_location
-- Target: < 10ms

-- Test 10: Find available riders by vehicle type
EXPLAIN ANALYZE
SELECT * FROM riders 
WHERE is_online = true 
AND is_active = true
AND vehicle_type = 'motorcycle'
LIMIT 20;
-- Expected: Index Scan on idx_riders_online_active
-- Target: < 5ms

-- =====================================================
-- 5. TEST RLS POLICY PERFORMANCE
-- =====================================================

-- Test 11: RLS policy with optimized auth.uid() (merchant_users)
-- First, set a test user context
SET request.jwt.claims = '{"sub": "00000000-0000-0000-0000-000000000000"}';

EXPLAIN ANALYZE
SELECT * FROM merchant_users 
WHERE restaurant_id IN (
  SELECT restaurant_id FROM merchant_users 
  WHERE auth_id = (SELECT auth.uid())
);
-- Expected: Uses subquery efficiently (InitPlan)
-- Target: < 10ms

-- Test 12: Compare with old pattern (re-evaluates for each row)
-- This is what we FIXED - don't use this pattern anymore
EXPLAIN ANALYZE
SELECT * FROM merchant_users 
WHERE restaurant_id IN (
  SELECT restaurant_id FROM merchant_users 
  WHERE auth_id = auth.uid()  -- BAD: re-evaluates for each row
);
-- Expected: Slower due to repeated function calls
-- Target: Shows why we needed the fix

-- =====================================================
-- 6. TEST JOIN PERFORMANCE (With New Indexes)
-- =====================================================

-- Test 13: Orders with customer info
EXPLAIN ANALYZE
SELECT o.*, u.email, u.first_name, u.last_name
FROM orders o
JOIN users u ON o.customer_id = u.id
WHERE o.restaurant_id = '00000000-0000-0000-0000-000000000000'::uuid
AND o.status = 'pending'
ORDER BY o.created_at DESC
LIMIT 20;
-- Expected: Uses both indexes efficiently
-- Target: < 15ms

-- Test 14: Password reset requests with user info
EXPLAIN ANALYZE
SELECT pr.*, mu.first_name, mu.last_name, mu.email
FROM password_reset_requests pr
JOIN merchant_users mu ON pr.user_id = mu.id
WHERE pr.status = 'pending'
AND pr.restaurant_id = '00000000-0000-0000-0000-000000000000'::uuid
ORDER BY pr.created_at DESC;
-- Expected: Uses idx_password_reset_status and joins efficiently
-- Target: < 10ms

-- Test 15: Staff invites with creator info (uses new index)
EXPLAIN ANALYZE
SELECT si.*, 
       creator.first_name as created_by_name,
       used_by.first_name as used_by_name
FROM staff_invites si
JOIN merchant_users creator ON si.created_by_user_id = creator.id
LEFT JOIN merchant_users used_by ON si.used_by_user_id = used_by.id
WHERE si.restaurant_id = '00000000-0000-0000-0000-000000000000'::uuid
ORDER BY si.created_at DESC;
-- Expected: Uses idx_staff_invites_used_by for LEFT JOIN
-- Target: < 15ms

-- =====================================================
-- 7. TEST ACTIVITY LOG QUERIES
-- =====================================================

-- Test 16: Recent activity for restaurant
EXPLAIN ANALYZE
SELECT * FROM user_activity_log
WHERE restaurant_id = '00000000-0000-0000-0000-000000000000'::uuid
ORDER BY created_at DESC
LIMIT 50;
-- Expected: Index Scan on idx_activity_log_restaurant_id + created_at
-- Target: < 10ms

-- Test 17: Activity by type
EXPLAIN ANALYZE
SELECT * FROM user_activity_log
WHERE restaurant_id = '00000000-0000-0000-0000-000000000000'::uuid
AND activity_type = 'login'
ORDER BY created_at DESC
LIMIT 20;
-- Expected: Uses idx_activity_log_type
-- Target: < 5ms

-- =====================================================
-- 8. AGGREGATE QUERIES (Statistics)
-- =====================================================

-- Test 18: Count orders by status (merchant dashboard)
EXPLAIN ANALYZE
SELECT status, COUNT(*) as count
FROM orders
WHERE restaurant_id = '00000000-0000-0000-0000-000000000000'::uuid
AND created_at >= NOW() - INTERVAL '7 days'
GROUP BY status;
-- Expected: Index Scan on idx_orders_restaurant_status
-- Target: < 20ms

-- Test 19: Rider earnings summary
EXPLAIN ANALYZE
SELECT 
  DATE(earned_at) as date,
  SUM(amount) as total_earnings,
  COUNT(*) as trip_count
FROM rider_earnings
WHERE rider_id = '00000000-0000-0000-0000-000000000000'::uuid
AND earned_at >= NOW() - INTERVAL '30 days'
GROUP BY DATE(earned_at)
ORDER BY date DESC;
-- Expected: Index Scan on idx_rider_earnings_rider_id
-- Target: < 20ms

-- =====================================================
-- 9. PERFORMANCE COMPARISON QUERIES
-- =====================================================

-- Test 20: Compare query performance with/without index
-- This shows the impact of our new indexes

-- WITH index (fast)
EXPLAIN ANALYZE
SELECT * FROM rider_ratings
WHERE customer_id = '00000000-0000-0000-0000-000000000000'::uuid
ORDER BY created_at DESC;
-- Expected: Index Scan on idx_rider_ratings_customer
-- Target: < 5ms

-- Test 21: Complex multi-table query (real-world scenario)
EXPLAIN ANALYZE
SELECT 
  o.id,
  o.order_number,
  o.status,
  u.email as customer_email,
  r.name as restaurant_name,
  ri.first_name || ' ' || ri.last_name as rider_name
FROM orders o
JOIN users u ON o.customer_id = u.id
JOIN restaurants r ON o.restaurant_id = r.id
LEFT JOIN riders ri ON o.rider_id = ri.id
WHERE o.restaurant_id = '00000000-0000-0000-0000-000000000000'::uuid
AND o.created_at >= NOW() - INTERVAL '1 day'
ORDER BY o.created_at DESC
LIMIT 50;
-- Expected: Uses multiple indexes efficiently
-- Target: < 30ms

-- =====================================================
-- 10. BENCHMARK SUMMARY QUERY
-- =====================================================

-- Test 22: Get overall database statistics
SELECT 
  schemaname,
  tablename,
  pg_size_pretty(pg_total_relation_size(schemaname||'.'||tablename)) AS total_size,
  pg_size_pretty(pg_relation_size(schemaname||'.'||tablename)) AS table_size,
  pg_size_pretty(pg_total_relation_size(schemaname||'.'||tablename) - pg_relation_size(schemaname||'.'||tablename)) AS indexes_size,
  (SELECT COUNT(*) FROM pg_indexes WHERE schemaname = pt.schemaname AND tablename = pt.tablename) as index_count
FROM pg_tables pt
WHERE schemaname = 'public'
ORDER BY pg_total_relation_size(schemaname||'.'||tablename) DESC;

-- =====================================================
-- HOW TO READ EXPLAIN ANALYZE OUTPUT
-- =====================================================

/*
Key Metrics to Look For:

1. **Execution Time**: 
   - Planning Time: Time to create query plan (should be < 1ms)
   - Execution Time: Actual query time (your main metric)

2. **Scan Types** (from best to worst):
   - Index Scan: ✅ GOOD - Uses index efficiently
   - Index Only Scan: ✅ EXCELLENT - Fastest, data from index only
   - Bitmap Index Scan: ✅ GOOD - For multiple conditions
   - Seq Scan: ⚠️ WARNING - Full table scan, slow for large tables

3. **Cost Numbers**:
   - cost=0.00..8.27 rows=1 width=XXX
   - Lower cost = better performance
   - Actual rows should match estimated rows

4. **Performance Targets**:
   - Simple queries: < 5ms
   - JOIN queries: < 15ms
   - Complex aggregates: < 30ms
   - Full-text search: < 50ms

Example Good Output:
  Index Scan using idx_merchant_users_auth_id on merchant_users
  (cost=0.15..8.17 rows=1 width=XXX) (actual time=0.023..0.024 rows=1 loops=1)
  Planning Time: 0.123 ms
  Execution Time: 0.045 ms  ✅ EXCELLENT!

Example Bad Output:
  Seq Scan on merchant_users
  (cost=0.00..1234.56 rows=1000 width=XXX) (actual time=45.123..89.456 rows=1000 loops=1)
  Planning Time: 0.234 ms
  Execution Time: 92.345 ms  ❌ TOO SLOW - needs index!
*/

-- =====================================================
-- LOAD TESTING (Optional - Creates Test Data)
-- =====================================================

-- Uncomment to create test data for realistic performance testing
/*
-- Insert test merchant users
INSERT INTO merchant_users (id, auth_id, restaurant_id, email, first_name, last_name, role, created_at, updated_at)
SELECT 
  gen_random_uuid(),
  gen_random_uuid(),
  '00000000-0000-0000-0000-000000000000'::uuid,
  'test' || i || '@example.com',
  'Test',
  'User ' || i,
  'staff',
  NOW() - (i || ' days')::interval,
  NOW()
FROM generate_series(1, 100) i;

-- Insert test orders
INSERT INTO orders (id, order_number, customer_id, restaurant_id, status, total_amount, created_at, updated_at)
SELECT 
  gen_random_uuid(),
  'ORD' || LPAD(i::text, 8, '0'),
  '00000000-0000-0000-0000-000000000000'::uuid,
  '00000000-0000-0000-0000-000000000000'::uuid,
  (ARRAY['pending', 'preparing', 'ready', 'delivering', 'completed'])[1 + floor(random() * 5)],
  100 + (random() * 900)::numeric(10,2),
  NOW() - (random() * 30 || ' days')::interval,
  NOW()
FROM generate_series(1, 1000) i;

-- Clean up test data when done
-- DELETE FROM merchant_users WHERE email LIKE 'test%@example.com';
-- DELETE FROM orders WHERE order_number LIKE 'ORD%';
*/
