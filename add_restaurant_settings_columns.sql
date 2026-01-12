-- Migration: Add Restaurant Settings Columns
-- Purpose: Extend restaurants table with merchant-controlled settings
-- Date: 2026-01-13
-- Note: Platform admin controls delivery fees, min order, radius, etc.

-- Add restaurant-controlled columns only
ALTER TABLE restaurants
ADD COLUMN IF NOT EXISTS logo_url TEXT,
ADD COLUMN IF NOT EXISTS description TEXT,
ADD COLUMN IF NOT EXISTS cuisine_type TEXT,
ADD COLUMN IF NOT EXISTS accepts_orders BOOLEAN DEFAULT true;

-- Add comments for documentation
COMMENT ON COLUMN restaurants.logo_url IS 'URL to restaurant logo image stored in Supabase Storage (bucket: merchant-assets/restaurant-logos/)';
COMMENT ON COLUMN restaurants.description IS 'Business description/bio displayed to customers';
COMMENT ON COLUMN restaurants.cuisine_type IS 'Type of cuisine (e.g., Filipino, Chinese, Japanese, Italian, Korean, Thai, etc.)';
COMMENT ON COLUMN restaurants.accepts_orders IS 'Whether restaurant is currently accepting delivery orders (can pause/resume)';

-- Create index for cuisine_type to optimize customer search/filtering
CREATE INDEX IF NOT EXISTS idx_restaurants_cuisine_type ON restaurants(cuisine_type);

-- Update RLS policies (if needed)
-- Owners can update their own restaurant information
-- Staff can view their restaurant (read-only access)

-- Verify the changes
SELECT column_name, data_type, column_default, is_nullable
FROM information_schema.columns
WHERE table_name = 'restaurants'
AND column_name IN ('logo_url', 'description', 'cuisine_type', 'accepts_orders')
ORDER BY column_name;
