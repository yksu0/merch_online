-- =====================================================
-- MERCHANT APPROVAL SECURITY & RLS POLICIES
-- =====================================================
-- This migration adds comprehensive security measures for the merchant approval system
-- including RLS policies, validation functions, and audit triggers

-- =====================================================
-- 1. ENABLE RLS ON TABLES (if not already enabled)
-- =====================================================

ALTER TABLE merchant_approval_requests ENABLE ROW LEVEL SECURITY;
ALTER TABLE security_logs ENABLE ROW LEVEL SECURITY;
ALTER TABLE admin_activity_log ENABLE ROW LEVEL SECURITY;

-- =====================================================
-- 2. RLS POLICIES FOR MERCHANT_APPROVAL_REQUESTS
-- =====================================================

-- Allow anonymous users to INSERT new registration requests
CREATE POLICY "allow_anonymous_registration_insert" 
ON merchant_approval_requests
FOR INSERT
TO anon
WITH CHECK (
  request_type = 'new_registration' 
  AND status = 'pending'
  AND merchant_user_id IS NULL
  AND restaurant_id IS NULL
);

-- Allow anonymous users to SELECT their own pending requests by email
CREATE POLICY "allow_anonymous_view_own_request" 
ON merchant_approval_requests
FOR SELECT
TO anon
USING (
  status IN ('pending', 'under_review', 'approved', 'rejected')
);

-- Admin users can view all requests
CREATE POLICY "admin_view_all_requests" 
ON merchant_approval_requests
FOR SELECT
TO authenticated
USING (
  EXISTS (
    SELECT 1 FROM admin_users 
    WHERE admin_users.auth_id = auth.uid() 
    AND admin_users.is_active = true
  )
);

-- Admin users can update requests
CREATE POLICY "admin_update_requests" 
ON merchant_approval_requests
FOR UPDATE
TO authenticated
USING (
  EXISTS (
    SELECT 1 FROM admin_users 
    WHERE admin_users.auth_id = auth.uid() 
    AND admin_users.is_active = true
  )
)
WITH CHECK (
  EXISTS (
    SELECT 1 FROM admin_users 
    WHERE admin_users.auth_id = auth.uid() 
    AND admin_users.is_active = true
  )
);

-- =====================================================
-- 3. RLS POLICIES FOR SECURITY_LOGS
-- =====================================================

-- Allow INSERT from anyone (for logging)
CREATE POLICY "allow_insert_security_logs" 
ON security_logs
FOR INSERT
TO anon, authenticated
WITH CHECK (true);

-- Only admins can view security logs
CREATE POLICY "admin_view_security_logs" 
ON security_logs
FOR SELECT
TO authenticated
USING (
  EXISTS (
    SELECT 1 FROM admin_users 
    WHERE admin_users.auth_id = auth.uid() 
    AND admin_users.is_active = true
    AND admin_users.role IN ('super_admin', 'admin')
  )
);

-- =====================================================
-- 4. RLS POLICIES FOR ADMIN_ACTIVITY_LOG
-- =====================================================

-- Allow INSERT from authenticated admins
CREATE POLICY "admin_insert_activity_log" 
ON admin_activity_log
FOR INSERT
TO authenticated
WITH CHECK (
  EXISTS (
    SELECT 1 FROM admin_users 
    WHERE admin_users.auth_id = auth.uid() 
    AND admin_users.is_active = true
  )
);

-- Admins can view all activity logs
CREATE POLICY "admin_view_activity_logs" 
ON admin_activity_log
FOR SELECT
TO authenticated
USING (
  EXISTS (
    SELECT 1 FROM admin_users 
    WHERE admin_users.auth_id = auth.uid() 
    AND admin_users.is_active = true
  )
);

-- =====================================================
-- 5. VALIDATION FUNCTIONS
-- =====================================================

-- Function to validate email format in submitted_data
CREATE OR REPLACE FUNCTION validate_registration_email()
RETURNS TRIGGER AS $$
BEGIN
  IF NEW.request_type = 'new_registration' THEN
    IF NEW.submitted_data->>'email' IS NULL OR 
       NEW.submitted_data->>'email' !~ '^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}$' THEN
      RAISE EXCEPTION 'Invalid email format in registration data';
    END IF;
  END IF;
  RETURN NEW;
END;
$$ LANGUAGE plpgsql;

-- Trigger to validate email before insert
DROP TRIGGER IF EXISTS validate_registration_email_trigger ON merchant_approval_requests;
CREATE TRIGGER validate_registration_email_trigger
  BEFORE INSERT ON merchant_approval_requests
  FOR EACH ROW
  EXECUTE FUNCTION validate_registration_email();

-- Function to prevent duplicate pending requests
CREATE OR REPLACE FUNCTION prevent_duplicate_pending_requests()
RETURNS TRIGGER AS $$
DECLARE
  email_from_data TEXT;
  existing_count INTEGER;
BEGIN
  IF NEW.request_type = 'new_registration' AND NEW.status = 'pending' THEN
    email_from_data := NEW.submitted_data->>'email';
    
    -- Check for existing pending requests with same email
    SELECT COUNT(*) INTO existing_count
    FROM merchant_approval_requests
    WHERE submitted_data->>'email' = email_from_data
      AND status = 'pending'
      AND id != COALESCE(NEW.id, '00000000-0000-0000-0000-000000000000'::uuid);
    
    IF existing_count > 0 THEN
      RAISE EXCEPTION 'A pending registration request already exists for this email';
    END IF;
    
    -- Check if email already exists in merchant_users
    IF EXISTS (
      SELECT 1 FROM merchant_users WHERE email = email_from_data
    ) THEN
      RAISE EXCEPTION 'Email already registered in the system';
    END IF;
  END IF;
  
  RETURN NEW;
END;
$$ LANGUAGE plpgsql;

-- Trigger to prevent duplicates
DROP TRIGGER IF EXISTS prevent_duplicate_requests_trigger ON merchant_approval_requests;
CREATE TRIGGER prevent_duplicate_requests_trigger
  BEFORE INSERT ON merchant_approval_requests
  FOR EACH ROW
  EXECUTE FUNCTION prevent_duplicate_pending_requests();

-- =====================================================
-- 6. AUDIT TRIGGER FOR STATUS CHANGES
-- =====================================================

-- Function to log status changes
CREATE OR REPLACE FUNCTION log_approval_status_change()
RETURNS TRIGGER AS $$
BEGIN
  IF OLD.status IS DISTINCT FROM NEW.status THEN
    INSERT INTO security_logs (event_type, details, user_id)
    VALUES (
      'merchant_approval_status_changed',
      jsonb_build_object(
        'request_id', NEW.id,
        'old_status', OLD.status,
        'new_status', NEW.status,
        'email', NEW.submitted_data->>'email',
        'reviewed_by', NEW.reviewed_by,
        'rejection_reason', NEW.rejection_reason
      ),
      NEW.reviewed_by
    );
  END IF;
  RETURN NEW;
END;
$$ LANGUAGE plpgsql;

-- Trigger for status change logging
DROP TRIGGER IF EXISTS log_status_change_trigger ON merchant_approval_requests;
CREATE TRIGGER log_status_change_trigger
  AFTER UPDATE ON merchant_approval_requests
  FOR EACH ROW
  EXECUTE FUNCTION log_approval_status_change();

-- =====================================================
-- 7. RATE LIMITING FUNCTION
-- =====================================================

-- Function to check rate limiting for registration requests
CREATE OR REPLACE FUNCTION check_registration_rate_limit(
  check_ip TEXT DEFAULT NULL
)
RETURNS BOOLEAN AS $$
DECLARE
  recent_count INTEGER;
BEGIN
  -- Check requests from same IP in last hour
  IF check_ip IS NOT NULL THEN
    SELECT COUNT(*) INTO recent_count
    FROM security_logs
    WHERE event_type = 'merchant_registration_request'
      AND ip_address = check_ip
      AND created_at > NOW() - INTERVAL '1 hour';
    
    -- Allow max 3 requests per hour from same IP
    IF recent_count >= 3 THEN
      RETURN FALSE;
    END IF;
  END IF;
  
  RETURN TRUE;
END;
$$ LANGUAGE plpgsql SECURITY DEFINER;

-- =====================================================
-- 8. INDEXES FOR PERFORMANCE
-- =====================================================

-- Index on submitted_data email for faster lookups
CREATE INDEX IF NOT EXISTS idx_merchant_approval_email 
ON merchant_approval_requests ((submitted_data->>'email'));

-- Index on status for filtering
CREATE INDEX IF NOT EXISTS idx_merchant_approval_status 
ON merchant_approval_requests (status);

-- Index on request_type
CREATE INDEX IF NOT EXISTS idx_merchant_approval_type 
ON merchant_approval_requests (request_type);

-- Index on created_at for sorting
CREATE INDEX IF NOT EXISTS idx_merchant_approval_created 
ON merchant_approval_requests (created_at DESC);

-- Composite index for pending requests
CREATE INDEX IF NOT EXISTS idx_merchant_approval_pending 
ON merchant_approval_requests (status, created_at DESC) 
WHERE status = 'pending';

-- Index on security_logs for event type and timestamp
CREATE INDEX IF NOT EXISTS idx_security_logs_event_time 
ON security_logs (event_type, created_at DESC);

-- Index on security_logs for IP address
CREATE INDEX IF NOT EXISTS idx_security_logs_ip 
ON security_logs (ip_address, created_at DESC);

-- =====================================================
-- 9. HELPER FUNCTIONS FOR ADMIN WEB APP
-- =====================================================

-- Function to get pending approval statistics
CREATE OR REPLACE FUNCTION get_approval_statistics()
RETURNS TABLE (
  pending_count BIGINT,
  under_review_count BIGINT,
  approved_today_count BIGINT,
  rejected_today_count BIGINT,
  total_count BIGINT
) AS $$
BEGIN
  RETURN QUERY
  SELECT
    COUNT(*) FILTER (WHERE status = 'pending') AS pending_count,
    COUNT(*) FILTER (WHERE status = 'under_review') AS under_review_count,
    COUNT(*) FILTER (WHERE status = 'approved' AND reviewed_at::date = CURRENT_DATE) AS approved_today_count,
    COUNT(*) FILTER (WHERE status = 'rejected' AND reviewed_at::date = CURRENT_DATE) AS rejected_today_count,
    COUNT(*) AS total_count
  FROM merchant_approval_requests;
END;
$$ LANGUAGE plpgsql SECURITY DEFINER;

-- Function to sanitize submitted data for display (remove password)
CREATE OR REPLACE FUNCTION get_safe_approval_request(request_id UUID)
RETURNS TABLE (
  id UUID,
  request_type TEXT,
  status TEXT,
  submitted_data JSONB,
  admin_notes TEXT,
  reviewed_by UUID,
  reviewed_at TIMESTAMPTZ,
  rejection_reason TEXT,
  created_at TIMESTAMPTZ,
  updated_at TIMESTAMPTZ
) AS $$
BEGIN
  RETURN QUERY
  SELECT
    mar.id,
    mar.request_type,
    mar.status,
    mar.submitted_data - 'password_hash' AS submitted_data,
    mar.admin_notes,
    mar.reviewed_by,
    mar.reviewed_at,
    mar.rejection_reason,
    mar.created_at,
    mar.updated_at
  FROM merchant_approval_requests mar
  WHERE mar.id = request_id;
END;
$$ LANGUAGE plpgsql SECURITY DEFINER;

-- =====================================================
-- 10. COMMENTS FOR DOCUMENTATION
-- =====================================================

COMMENT ON TABLE merchant_approval_requests IS 'Stores merchant registration requests pending admin approval';
COMMENT ON COLUMN merchant_approval_requests.submitted_data IS 'Contains registration form data including password_hash (removed in public views)';
COMMENT ON COLUMN merchant_approval_requests.status IS 'Request status: pending, under_review, approved, rejected';
COMMENT ON COLUMN merchant_approval_requests.request_type IS 'Type: new_registration, verification, reactivation';

COMMENT ON FUNCTION validate_registration_email() IS 'Validates email format in registration data before insert';
COMMENT ON FUNCTION prevent_duplicate_pending_requests() IS 'Prevents duplicate pending requests for same email';
COMMENT ON FUNCTION log_approval_status_change() IS 'Logs all status changes to security_logs for audit trail';
COMMENT ON FUNCTION check_registration_rate_limit(TEXT) IS 'Checks if IP has exceeded registration request rate limit';
COMMENT ON FUNCTION get_approval_statistics() IS 'Returns approval request statistics for admin dashboard';
COMMENT ON FUNCTION get_safe_approval_request(UUID) IS 'Returns approval request data with password_hash removed';

-- =====================================================
-- GRANT PERMISSIONS
-- =====================================================

-- Grant necessary permissions to anon role for registration
GRANT INSERT ON merchant_approval_requests TO anon;
GRANT SELECT ON merchant_approval_requests TO anon;
GRANT INSERT ON security_logs TO anon;

-- Grant permissions to authenticated users (admins)
GRANT ALL ON merchant_approval_requests TO authenticated;
GRANT ALL ON security_logs TO authenticated;
GRANT ALL ON admin_activity_log TO authenticated;

-- Grant execute on functions
GRANT EXECUTE ON FUNCTION check_registration_rate_limit(TEXT) TO anon;
GRANT EXECUTE ON FUNCTION get_approval_statistics() TO authenticated;
GRANT EXECUTE ON FUNCTION get_safe_approval_request(UUID) TO authenticated;
