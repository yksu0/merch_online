# ⚠️ Database Updates Required

## You Need to Run These SQL Scripts in Supabase

Before the invite code system will work completely, you need to update your database:

### 1. Update Invite Code Format ✅ CRITICAL

**File:** `update_invite_code_format.sql`

**What it does:**
- Updates the constraint to allow 6-character alphanumeric codes (e.g., A1B2C3, XYZ789)
- Removes old format codes (GT-2026-XXXXXX)

**How to run:**
1. Open Supabase Dashboard → SQL Editor
2. Copy the content from `update_invite_code_format.sql`
3. Click **Run**

### 2. Verify staff_invites Table Schema

The `staff_invites` table should have these columns:

```sql
CREATE TABLE IF NOT EXISTS staff_invites (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  restaurant_id UUID NOT NULL REFERENCES restaurants(id),
  invite_code VARCHAR(6) NOT NULL UNIQUE,
  is_used BOOLEAN DEFAULT false,
  expires_at TIMESTAMP WITH TIME ZONE NOT NULL,
  used_at TIMESTAMP WITH TIME ZONE,
  used_by_user_id UUID REFERENCES merchant_users(id),
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
  created_by_user_id UUID NOT NULL REFERENCES merchant_users(id)
);
```

**Important columns for the new features:**
- `is_used` - Tracks if code has been used (updated when staff registers)
- `used_at` - Timestamp when code was used
- `used_by_user_id` - Which user used the code

### 3. Check RLS Policies

Make sure these RLS policies exist for the delete functionality:

```sql
-- Allow restaurant owners to delete their own invite codes
CREATE POLICY "Owners can delete their invites"
ON staff_invites
FOR DELETE
USING (
  restaurant_id IN (
    SELECT restaurant_id 
    FROM merchant_users 
    WHERE id = auth.uid() AND role = 'owner'
  )
);
```

### What Happens If You Don't Run These?

- ❌ Generating invite codes will fail (wrong format constraint)
- ❌ Delete button won't work (missing columns or RLS policies)
- ❌ "is_used" tracking won't work (missing column)

### After Running the SQL

1. Restart your Flutter app (`flutter run -d chrome`)
2. Try generating a new invite code
3. Test copy and delete buttons
4. Register a staff member and verify the code shows as "used"

---

## Quick Test Checklist

After updating the database:

- [ ] Owner can generate 6-character codes (e.g., A1B2C3)
- [ ] Copy button copies code to clipboard
- [ ] Delete button removes code from database
- [ ] Staff can register with the code
- [ ] Code shows as "used" after registration
