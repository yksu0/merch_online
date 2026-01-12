-- Fix for daudhassan@gmail.com account
-- Run these queries AFTER creating the auth user in Supabase Dashboard

-- Step 1: Create restaurant (replace YOUR_AUTH_USER_ID)
INSERT INTO restaurants (
  owner_id,
  restaurant_name,
  business_name,
  address,
  phone,
  email,
  is_active,
  is_verified
) VALUES (
  'YOUR_AUTH_USER_ID'::uuid,  -- Replace with auth user ID from dashboard
  'Tommy''s',
  'Tommy''s',
  'Sta Maria, Zamboanga City',
  '+63987654321',
  'daudhassan@gmail.com',
  true,
  true
)
RETURNING id, restaurant_name;

-- Copy the restaurant ID from above, then run:

-- Step 2: Create merchant user (replace YOUR_AUTH_USER_ID and YOUR_RESTAURANT_ID)
INSERT INTO merchant_users (
  auth_id,
  restaurant_id,
  email,
  first_name,
  last_name,
  role,
  is_active
) VALUES (
  'YOUR_AUTH_USER_ID'::uuid,      -- Same auth user ID
  'YOUR_RESTAURANT_ID'::uuid,     -- Restaurant ID from step 1
  'daudhassan@gmail.com',
  'Tommy',
  'Angelo',
  'owner',
  true
)
RETURNING id, email, first_name, last_name;

-- Copy the merchant_user ID from above, then run:

-- Step 3: Update approval request to link everything
UPDATE merchant_approval_requests 
SET 
  merchant_user_id = 'YOUR_MERCHANT_USER_ID'::uuid,  -- Merchant user ID from step 2
  restaurant_id = 'YOUR_RESTAURANT_ID'::uuid         -- Restaurant ID from step 1
WHERE id = '94b70854-5a6c-4756-a398-19f5fb720c72';

-- Step 4: Verify everything is created correctly
SELECT 
  au.id as auth_user_id,
  au.email as auth_email,
  au.email_confirmed_at,
  r.id as restaurant_id,
  r.restaurant_name,
  mu.id as merchant_user_id,
  mu.first_name,
  mu.last_name,
  mu.is_active
FROM auth.users au
JOIN merchant_users mu ON mu.auth_id = au.id
JOIN restaurants r ON r.id = mu.restaurant_id
WHERE au.email = 'daudhassan@gmail.com';
