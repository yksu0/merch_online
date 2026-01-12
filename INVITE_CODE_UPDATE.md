# Update Invite Code Format to 6-Digit Numeric

## Instructions

You need to run the SQL script to update the database constraint.

### Option 1: Using Supabase Dashboard (Recommended)

1. Go to your Supabase project dashboard
2. Click on **SQL Editor** in the left sidebar
3. Click **New Query**
4. Copy and paste the content from `update_invite_code_format.sql`
5. Click **Run** to execute the query

### Option 2: Using psql Command Line

If you have the database connection string:

```bash
psql "your-connection-string" -f update_invite_code_format.sql
```

### What This Does

- Removes the old constraint that required `GT-2026-XXXXXX` format
- Adds a new constraint that only allows 6-digit numeric codes (e.g., 123456, 789012)
- After running this, the app will generate simple 6-digit codes

### After Running the SQL

1. The app is already updated to generate 6-digit codes
2. Just refresh your browser and try generating a new invite code
3. It will now show codes like: **123456** instead of GT-2026-A1B2C3
