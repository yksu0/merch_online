# GoTawee Merchant App - Development Plan

## PHASE 1 STATUS: IN PROGRESS (as of Jan 13, 2026)

Current Progress:
- Login (complete)
- Owner registration with approval workflow (complete)
- Staff invite system (complete: generate, verify, register, copy, delete; 6-char codes)
- Database constraint for invite codes (complete: 6-char alphanumeric)
- Staff registration flow (complete: with invite code, no email verification required for staff)
- Owner and staff can login and use the app (complete)
- All RLS and database fixes for staff_invites (complete)
- Email confirmation still enabled for all users (can be disabled for staff if needed)
- Activity log and notification preferences backend ready, UI not implemented
- Password Reset Flow (COMPLETE)
  - Supabase Auth integration (complete)
  - ForgotPasswordPage UI (complete)
  - ResetPasswordPage UI (complete)
  - Email-based password reset (complete)
  - See PASSWORD_RESET_TESTING_GUIDE.md for testing instructions
- PENDING: Session Management (not yet implemented)

Next Steps (when resuming Phase 1):
1. Implement Session Management (token refresh, expiry, logout)
2. Add UI for activity log and notification preferences (optional)
3. Test password reset flow in development and production

---


## Project Status
## App Pages & Navigation

This section lists all main pages/screens in the app, their purpose, and the recommended navigation route names. Use this as a reference to keep navigation and code structure consistent.

| Page/Class Name         | Route Name                | Description                                                      |
|------------------------|---------------------------|------------------------------------------------------------------|
| LoginPage              | /login                    | Login for owners and staff                                       |
| OwnerRegistrationPage  | /register-owner           | Owner registration (with approval workflow)                      |
| ProfilePage            | /profile                  | User profile and restaurant info (owner/staff)                   |
| DashboardPage          | /dashboard                | Main dashboard (owner/staff)                                     |
| DashboardPageStats     | /dashboard/stats          | Dashboard statistics widgets (used in dashboard)                 |
| MenuPage               | /menu                     | Menu management (owner)                                          |
| OrdersPage             | /orders                   | Order management (owner/staff)                                   |
| StaffPage              | /staff                    | Staff management (owner)                                         |
| StaffMenuPage          | /staff/menu               | Staff menu view (staff)                                          |
| StaffOrdersPage        | /staff/orders             | Staff order management (staff)                                   |
| StaffSettingsPage      | /staff/settings           | Staff account/settings (staff)                                   |
| TrackingPage           | /tracking                 | Delivery/order tracking (owner/staff)                            |
| AnalyticsPage          | /analytics                | Analytics and reports (owner)                                    |

Navigation Example (using named routes):

```dart
Navigator.pushNamed(context, '/orders');
```

Route Table Example (for MaterialApp):

```dart
routes: {
  '/login': (context) => const LoginPage(),
  '/register-owner': (context) => const OwnerRegistrationPage(),
  '/profile': (context) => ProfilePage(userRole: ...),
  '/dashboard': (context) => DashboardPage(userRole: ...),
  '/dashboard/stats': (context) => const DashboardPageStats(),
  '/menu': (context) => const MenuPage(),
  '/orders': (context) => const OrdersPage(),
  '/staff': (context) => const StaffPage(),
  '/staff/menu': (context) => const StaffMenuPage(),
  '/staff/orders': (context) => const StaffOrdersPage(),
  '/staff/settings': (context) => const StaffSettingsPage(),
  '/tracking': (context) => const TrackingPage(),
  '/analytics': (context) => const AnalyticsPage(),
},
```

Tip: Always use the same route names in navigation and in your route table to avoid confusion and bugs.

- Flutter UI/Frontend complete (placeholder)
- Supabase database configured
- Authentication working (login fixed)
- Owner registration with approval working (admin web, no email verification yet)
- Backend integration needed
- Real data flow implementation

---

## Development Phases

### PHASE 1: Core Authentication & User Management (Week 1)
Priority: CRITICAL - Foundation for all other features

#### 1.1 Complete Authentication Flow
- [x] Login (DONE)
- [x] Owner Registration with Approval Workflow (admin web, no email verification yet)
  - Implemented in admin web, pending email verification (e.g., PHPMailer)
  - Connect to merchant_approval_requests table
  - Auto-create restaurant entry
- [x] Staff Invite System
  - Generate unique invite codes (StaffPage _addStaff implementation)
  - Implement invite code validation (StaffRegistrationPage)
  - Create staff account on code redemption (registerStaff in supabase_service)
- [ ] Password Reset Flow
  - Generate reset codes
  - Email delivery (if applicable)
  - Code validation and password update
- [ ] Session Management
  - Auto-refresh tokens
  - Handle session expiry
  - Logout cleanup

Deliverables:
- Working registration for owners (approval via admin web, email verification pending)
- Staff can join via invite codes
- Users can reset passwords via email (DONE)
- Persistent login sessions (partial - needs session management)

Database Tables: merchant_users, merchant_approval_requests, staff_invites, password_reset_requests

---

## PHASE 2: User Profile & Restaurant Setup (Week 1-2)
Priority: HIGH - Users need to manage their information

#### 2.1 User Profile Management ✅ BACKEND COMPLETE
- [x] Fetch current user profile
- [x] Update profile information
  - First/last name
  - Phone number
  - Profile image upload (Supabase Storage)
- [x] Change password functionality
- [x] Activity logs for profile changes
- [ ] Profile UI implementation (backend ready, UI pending)

**Implementation Details:**
- Created `UpdateProfileRequest`, `ChangePasswordRequest` models in `profile_models.dart`
- Added service methods: `getCurrentUserProfile()`, `updateCurrentUserProfile()`, `uploadProfileImage()`, `changePassword()`
- Integrated with Supabase Storage bucket: `merchant-assets/profile_images/`
- Activity logging for all profile changes
- Comprehensive password validation (8+ chars, uppercase, lowercase, numbers)
- See `PHASE_2_1_USER_PROFILE_SUMMARY.md` for full details

#### 2.2 Restaurant Profile (Owner Only)
- [x] Restaurants table exists (verified)
- [x] Backend methods ready: `updateRestaurantProfile()`, `uploadRestaurantImage()`
- [ ] Create restaurant profile UI page
- [ ] Fetch restaurant details
- [ ] Update restaurant information
  - Business name
  - Address
  - Contact details
  - Operating hours
  - Logo/images
- [ ] Business settings
- [ ] Role-based access control (owner only)

Deliverables:
- Users can view/edit profiles (backend done, UI pending)
- Owners can manage restaurant info (backend done, UI pending)
- Profile images working ✅
- Password change working ✅

Database Tables: `restaurants` ✅, `merchant_users` ✅, `user_activity_log` ✅

---

### PHASE 3: Dashboard & Analytics Foundation (Week 2)
Priority: HIGH - Owners need visibility into business

#### 3.1 Owner Dashboard
- [ ] Create `orders` table structure
- [ ] Create `revenue_tracking` table
- [ ] Real-time metrics
  - Today's revenue
  - Active orders count
  - Pending orders
  - Staff activity
- [ ] Recent orders list
- [ ] Staff activity feed
- [ ] Quick actions (functional)

#### 3.2 Staff Dashboard
- [ ] Pending orders view
- [ ] Quick order actions
- [ ] Today's summary

#### 3.3 Analytics Page (Owner Only)
- [ ] Revenue charts (daily/weekly/monthly)
- [ ] Order volume tracking
- [ ] Top-selling items
- [ ] Performance metrics
- [ ] Export reports

Deliverables:
- Real dashboard data
- Working analytics charts
- Order statistics

Database Tables: `orders`, `order_items`, `revenue_tracking`, `analytics_snapshots`

---

### PHASE 4: Menu Management System (Week 3)
Priority: HIGH - Core business feature

#### 4.1 Database Schema
```sql
- menu_categories (id, restaurant_id, name, display_order)
- menu_items (id, category_id, name, description, price, image_url, 
              is_available, stock_quantity, prep_time, created_by)
- menu_item_options (id, item_id, option_type, name, price_modifier)
```

#### 4.2 Owner Menu Features
- [ ] Create categories
- [ ] Add menu items
  - Name, description, price
  - Image upload (Supabase Storage)
  - Category assignment
  - Stock management
  - Customization options (sizes, add-ons)
- [ ] Edit menu items (all fields)
- [ ] Delete menu items (with confirmation)
- [ ] Bulk operations
  - Toggle availability for multiple items
  - Price updates

#### 4.3 Staff Menu Features
- [ ] View menu (read-only except availability)
- [ ] Toggle item availability
- [ ] View stock levels
- [ ] Log all availability changes

#### 4.4 Menu Display
- [ ] Grid/List view toggle
- [ ] Category filtering
- [ ] Search functionality
- [ ] Sort by name/price/popularity

Deliverables:
- Full menu CRUD for owners
- Staff can manage availability
- Images working
- Search/filter functional

Database Tables: `menu_categories`, `menu_items`, `menu_item_options`, `menu_activity_logs`

---

### PHASE 5: Order Management System (Week 4)
Priority: CRITICAL - Core business operation

#### 5.1 Order Schema
```sql
- orders (id, restaurant_id, customer_id, status, total_amount, 
          created_at, accepted_by, completed_at)
- order_items (id, order_id, menu_item_id, quantity, price, options)
- order_status_history (id, order_id, status, changed_by, timestamp)
```

#### 5.2 Staff Order Features
- [ ] View incoming orders (real-time)
- [ ] Accept/Reject orders
- [ ] Update order status
  - Pending → Preparing → Ready → Completed
- [ ] Order details view
- [ ] Order history
- [ ] Search orders

#### 5.3 Owner Order Features
- [ ] View all orders
- [ ] Order notifications
- [ ] Override order status
- [ ] View order analytics

#### 5.4 Real-time Updates
- [ ] Supabase Realtime subscriptions
- [ ] Notification system
- [ ] Sound alerts for new orders

Deliverables:
- Staff can manage orders end-to-end
- Real-time order updates
- Order status tracking
- Order history accessible

Database Tables: `orders`, `order_items`, `order_status_history`

---

### PHASE 6: Staff Management System (Week 5)
Priority: MEDIUM - Owner oversight

#### 6.1 Staff Overview
- [ ] View all staff members
- [ ] Staff details (role, status, join date)
- [ ] Active/Inactive status

#### 6.2 Invite Management
- [ ] Generate invite codes
  - Set expiration
  - Set role (if multiple staff roles later)
- [ ] View active invites
- [ ] Revoke unused invites
- [ ] Track invite usage

#### 6.3 Staff Activity Monitoring
- [ ] Activity logs table
- [ ] View staff actions
  - Orders handled
  - Menu changes
  - Login history
- [ ] Filter by staff member
- [ ] Filter by date/action type

#### 6.4 Staff Actions (Owner)
- [ ] Deactivate staff accounts
- [ ] Reactivate accounts
- [ ] Reset staff passwords (admin)

Deliverables:
- Invite code system working
- Staff list with details
- Activity monitoring functional
- Account management working

Database Tables: `staff_invites`, `activity_logs`, `merchant_users`

---

### PHASE 7: Activity Logging System (Week 5)
Priority: MEDIUM - Audit trail and compliance

#### 7.1 Comprehensive Activity Logging
- [ ] Create `activity_logs` table
```sql
activity_logs (
  id, user_id, restaurant_id, activity_type, 
  description, metadata, ip_address, timestamp
)
```

#### 7.2 Log All Actions
- [ ] Order actions (accept, reject, status changes)
- [ ] Menu changes (add, edit, delete, availability)
- [ ] User actions (login, logout, profile changes)
- [ ] Staff management (invite, deactivate)
- [ ] Settings changes

#### 7.3 Activity Feed
- [ ] Owner dashboard activity feed
- [ ] Filter by user, type, date
- [ ] Export activity logs
- [ ] Real-time updates

Deliverables:
- All actions logged
- Activity feed visible to owners
- Searchable and filterable
- Export capability

Database Tables: `activity_logs`

---

### PHASE 8: Refund & Customer Service (Week 6)
Priority: MEDIUM - Customer satisfaction

#### 8.1 Refund System Schema
```sql
- refund_requests (id, order_id, customer_id, reason, 
                   documentation_urls, status, processed_by, amount)
- customer_complaints (id, order_id, complaint_type, 
                       description, resolution_notes, handled_by)
```

#### 8.2 Refund Processing (Staff)
- [ ] View refund requests
- [ ] Validate documentation
  - Photo uploads
  - Receipt verification
- [ ] Approve/Reject refunds
- [ ] Log refund actions

#### 8.3 Complaint Management
- [ ] View customer complaints
- [ ] Assign to staff
- [ ] Resolution tracking
- [ ] Response templates

#### 8.4 Owner Oversight
- [ ] View all refunds/complaints
- [ ] Override decisions
- [ ] Financial reconciliation view

Deliverables:
- Refund request handling
- Documentation validation
- Complaint tracking
- Financial reports for refunds

Database Tables: `refund_requests`, `customer_complaints`, `refund_documents`

---

### PHASE 9: Notifications & Real-time Features (Week 6)
Priority: MEDIUM - Enhanced UX

#### 9.1 Notification System
- [ ] Create `notifications` table
- [ ] Push notifications (if web push enabled)
- [ ] In-app notification center
- [ ] Notification preferences

#### 9.2 Real-time Subscriptions
- [ ] New orders → Staff notification
- [ ] Order status changes → Owner notification
- [ ] Staff activity → Owner notification
- [ ] Password reset requests → Owner

#### 9.3 Alert System
- [ ] Low stock alerts
- [ ] Pending approvals
- [ ] System health alerts

Deliverables:
- Real-time notifications working
- Notification preferences
- Alert system functional

Database Tables: `notifications`, `notification_preferences`

---

### PHASE 10: Advanced Features (Week 7-8)
Priority: LOW - Nice to have

#### 10.1 Inventory Management
- [ ] Stock tracking
- [ ] Low stock alerts
- [ ] Reorder points
- [ ] Inventory history

#### 10.2 Reports & Exports
- [ ] Daily sales reports
- [ ] Staff performance reports
- [ ] Menu popularity reports
- [ ] Financial summaries
- [ ] CSV/PDF exports

#### 10.3 Settings & Configuration
- [ ] Restaurant settings
- [ ] Tax configuration
- [ ] Currency settings
- [ ] Business hours
- [ ] Notification preferences

#### 10.4 Multi-language Support (Optional)
- [ ] Language selection
- [ ] Translations for UI
- [ ] Localized formats

Deliverables:
- Inventory tracking
- Report generation
- Settings management
- Localization (if needed)

---

### PHASE 11: Testing & Quality Assurance (Week 8-9)
Priority: CRITICAL - Before production

#### 11.1 Unit Tests
- [ ] Service layer tests
- [ ] Provider tests
- [ ] Model tests
- [ ] Utility function tests

#### 11.2 Integration Tests
- [ ] Authentication flow tests
- [ ] Order management tests
- [ ] Menu operations tests
- [ ] User management tests

#### 11.3 End-to-End Tests
- [ ] Complete user journeys
- [ ] Owner workflows
- [ ] Staff workflows
- [ ] Error scenarios

#### 11.4 Performance Testing
- [ ] Load testing
- [ ] Image optimization
- [ ] Database query optimization
- [ ] Caching strategies

#### 11.5 Security Audit
- [ ] RLS policies review
- [ ] Input validation
- [ ] XSS prevention
- [ ] API security
- [ ] Data encryption

Deliverables:
- Comprehensive test coverage
- Performance benchmarks
- Security audit report
- Bug fixes

---

### PHASE 12: Deployment & Production (Week 9-10)
Priority: CRITICAL - Go live

#### 12.1 Production Environment
- [ ] Production Supabase project
- [ ] Environment variables
- [ ] Database migrations
- [ ] Backup strategy

#### 12.2 Web Deployment
- [ ] Choose hosting (Firebase, Vercel, Netlify)
- [ ] Domain setup
- [ ] SSL certificates
- [ ] CDN configuration

#### 12.3 Mobile App (If needed)
- [ ] Android build
- [ ] iOS build
- [ ] App store submission
- [ ] Play store submission

#### 12.4 Monitoring & Analytics
- [ ] Error tracking (Sentry)
- [ ] Analytics (Google Analytics)
- [ ] Performance monitoring
- [ ] Uptime monitoring

#### 12.5 Documentation
- [ ] User guides (Owner/Staff)
- [ ] API documentation
- [ ] Deployment guide
- [ ] Troubleshooting guide

Deliverables:
- Live production app
- Monitoring in place
- Documentation complete
- Support ready

---

## Technical Implementation Guidelines

### **Database Best Practices**
1. **Always use RLS policies** - Secure data access
2. **Create indexes** - For foreign keys and frequently queried columns
3. **Use transactions** - For multi-table operations
4. **Audit logging** - Log all critical actions
5. **Soft deletes** - Use `deleted_at` instead of hard deletes

### **Code Organization**
```
lib/
  core/
    services/      # Backend API calls
    providers/     # State management
    models/        # Data models
  features/
    [feature]/
      data/        # Repository, data sources
      domain/      # Business logic
      presentation/ # UI
```

### **State Management Pattern**
- Use Riverpod for state
- Create providers for each service
- Separate UI state from business logic
- Handle loading/error states consistently

### **Error Handling**
```dart
try {
  // API call
} on PostgrestException catch (e) {
  // Database errors
} on AuthException catch (e) {
  // Auth errors
} catch (e) {
  // General errors
}
```

### **Image Upload Pattern**
1. Compress images on client
2. Generate unique filename
3. Upload to Supabase Storage
4. Store URL in database
5. Handle upload errors

### **Real-time Pattern**
```dart
supabase
  .from('orders')
  .stream(primaryKey: ['id'])
  .listen((data) {
    // Update UI
  });
```

---

## Progress Tracking

### Development Checklist
- [ ] Phase 1: Authentication (Critical)
- [ ] Phase 2: Profiles (High)
- [ ] Phase 3: Dashboard (High)
- [ ] Phase 4: Menu (High)
- [ ] Phase 5: Orders (Critical)
- [ ] Phase 6: Staff Management (Medium)
- [ ] Phase 7: Activity Logs (Medium)
- [ ] Phase 8: Refunds (Medium)
- [ ] Phase 9: Notifications (Medium)
- [ ] Phase 10: Advanced Features (Low)
- [ ] Phase 11: Testing (Critical)
- [ ] Phase 12: Deployment (Critical)

### Weekly Milestones
- **Week 1:** Auth + Profiles complete
- **Week 2:** Dashboard + Restaurant setup
- **Week 3:** Menu system fully functional
- **Week 4:** Order management working
- **Week 5:** Staff management + Activity logs
- **Week 6:** Refunds + Notifications
- **Week 7-8:** Advanced features + Polish
- **Week 8-9:** Testing + QA
- **Week 9-10:** Deployment + Launch

---

## Quick Start - Next Steps


### Immediate Actions (Day 1)
1. Login working (DONE)
2. [ ] Implement Owner Registration
3. [ ] Test complete auth flow
4. [ ] Create basic profile page


### This Week Priority
1. Complete Phase 1 (Authentication)
2. Start Phase 2 (Profiles)
3. Set up database tables for orders/menu
4. Plan menu structure


### Success Criteria
- Users can register, login, logout
- Profile management works
- Dashboard shows real data
- Menu CRUD operational
- Orders can be managed
- Staff can be invited
- All tests passing
- App deployed and accessible

---

## Notes


### Development Tips
- Start with database - Design tables before implementing features
- Test early - Don't wait until the end
- Commit often - Small, atomic commits
- Document as you go - Comments and README updates
- Ask for feedback - Review with team regularly


### Common Pitfalls to Avoid
- Skipping RLS policies
- Not handling errors properly
- Hardcoding values
- Ignoring performance
- No input validation
- Missing loading states
- Poor error messages

### **Resources**
- [Supabase Docs](https://supabase.com/docs)
- [Flutter Docs](https://flutter.dev/docs)
- [Riverpod Docs](https://riverpod.dev)
- Project README files
- Database schema docs

---

**Last Updated:** January 12, 2026  
**Status:** Ready to begin Phase 1  
**Next Milestone:** Complete Authentication Flow
