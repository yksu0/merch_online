-- Update staff_invites table to allow simple 6-character alphanumeric codes

-- Step 1: Drop the existing check constraint if it exists
ALTER TABLE staff_invites 
DROP CONSTRAINT IF EXISTS staff_invites_code_format;

-- Step 2: Delete old format codes (necessary because constraints check all rows)
DELETE FROM staff_invites 
WHERE invite_code !~ '^[A-Z0-9]{6}$';

-- Step 3: Add new constraint for 6-character alphanumeric codes (uppercase letters and numbers)
ALTER TABLE staff_invites 
ADD CONSTRAINT staff_invites_code_format 
CHECK (invite_code ~ '^[A-Z0-9]{6}$');

-- Step 4: Add comment to explain the format
COMMENT ON COLUMN staff_invites.invite_code IS '6-character alphanumeric code (e.g., A1B2C3, XYZ123)';
