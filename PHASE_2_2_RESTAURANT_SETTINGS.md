# Phase 2.2: Restaurant Settings Implementation

## Overview
Extended the `restaurants` table with merchant-controlled settings for restaurant profile management.

## Database Changes

### Migration File
📄 **File:** `add_restaurant_settings_columns.sql`

### New Columns Added

| Column Name | Type | Default | Description |
|------------|------|---------|-------------|
| `logo_url` | TEXT | NULL | URL to restaurant logo (Supabase Storage: merchant-assets/restaurant-logos/) |
| `description` | TEXT | NULL | Business description/bio for customers |
| `cuisine_type` | TEXT | NULL | Type of cuisine (Filipino, Chinese, Japanese, etc.) |
| `accepts_orders` | BOOLEAN | true | Toggle to pause/resume accepting delivery orders |

### What Restaurants CAN Control
✅ Restaurant logo/branding  
✅ Business description  
✅ Cuisine type  
✅ Accepting orders on/off switch  
✅ Operating hours (already exists)  
✅ Contact information (already exists)  

### What Platform Admin Controls (NOT in restaurant settings)
❌ Delivery fees  
❌ Minimum order amount  
❌ Delivery radius  
❌ Service fees  
❌ Pickup/Dine-in options (delivery-only app)  

## Model Updates

### Updated Files
- ✅ `lib/shared/models/restaurant_model.dart`
  - Added: `logoUrl`, `description`, `cuisineType`, `acceptsOrders`
  - Removed: `DeliveryOptions` class (not needed for delivery-only app)
  
### Freezed Code Generation
✅ Run `dart run build_runner build --delete-conflicting-outputs` - **COMPLETED**

## Next Steps

### 1. Run Database Migration
Execute the SQL migration in your Supabase database:

```bash
# Connect to Supabase SQL Editor and run:
add_restaurant_settings_columns.sql
```

### 2. Backend Service Methods
Need to create/update in `supabase_service.dart`:
- `getRestaurantProfile(String restaurantId)` - ✅ Already exists as `getRestaurant()`
- `updateRestaurantProfile(UpdateRestaurantRequest)` - Update to include new fields
- `uploadRestaurantLogo(File, String restaurantId)` - Similar to profile image upload
- `toggleAcceptingOrders(String restaurantId, bool accepting)` - Quick toggle

### 3. Create Restaurant Settings UI
Add new sections to Profile & Settings page:

**Restaurant Information Section** (Owner only)
- Restaurant logo with upload button
- Business description (multiline text field)
- Cuisine type dropdown
- Operating hours editor
- Contact information (phone, email, address)

**Business Status Section** (Owner only)
- Accept Orders toggle switch (on/off)
- Status indicator (Active/Paused)

**Notification Preferences Section** (All users)
- Email notifications
- Order alerts
- Staff activity
- Daily reports
- Low stock alerts

**Danger Zone Section** (Owner only)
- Deactivate restaurant button
- Delete account button (with confirmation)

## Implementation Priority

### High Priority
1. ✅ Database migration
2. ⏳ Update backend service methods
3. ⏳ Create restaurant profile UI
4. ⏳ Add logo upload functionality

### Medium Priority
5. ⏳ Notification preferences UI
6. ⏳ Operating hours editor
7. ⏳ Cuisine type dropdown

### Low Priority
8. ⏳ Danger zone (deactivate/delete)

## Technical Notes

### Storage Bucket Structure
```
merchant-assets/
├── profile-images/      # User profile photos
│   └── {user_id}.jpg
└── restaurant-logos/    # Restaurant logos
    └── {restaurant_id}.jpg
```

### Cuisine Types
Suggested options:
- Filipino
- Chinese
- Japanese
- Korean
- Thai
- Italian
- American
- Mexican
- Indian
- Mediterranean
- Fast Food
- Desserts & Snacks
- Beverages
- Other

### RLS Policies Required
- Owners can UPDATE their own restaurant
- Staff can SELECT (read-only) their restaurant
- No one can DELETE restaurants (soft delete via `is_active` flag)

## Testing Checklist

- [ ] Database migration runs successfully
- [ ] Restaurant model serialization works
- [ ] Logo upload to Supabase Storage
- [ ] Description text saves correctly
- [ ] Cuisine type dropdown selection
- [ ] Accept orders toggle works
- [ ] Staff cannot edit restaurant settings
- [ ] Changes reflect immediately in UI

## Related Files

**Migration:**
- `add_restaurant_settings_columns.sql`

**Models:**
- `lib/shared/models/restaurant_model.dart`
- `lib/shared/models/restaurant_model.freezed.dart` (generated)
- `lib/shared/models/restaurant_model.g.dart` (generated)

**Services:**
- `lib/core/services/supabase_service.dart` (to be updated)

**UI:**
- `lib/features/profile/presentation/pages/profile_page.dart` (to be extended)

**Storage:**
- Supabase Storage bucket: `merchant-assets/restaurant-logos/`

---

**Status:** Database and models ready ✅  
**Next:** Run SQL migration, then implement UI  
**Date:** 2026-01-13
