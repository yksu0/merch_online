# Database Table Usage by Development Phase

This document maps each development phase from the DEVELOPMENT_PLAN.md to the relevant database tables, providing a clear overview of how your Supabase schema supports the GoTawee Merchant App's features. Use this as a reference for backend, frontend, and documentation work.

---

## Phase 1: Core Authentication & User Management
**Tables:**
- merchant_users
- merchant_approval_requests
- staff_invites
- password_reset_requests
- admin_users
- admin_activity_log
- notification_preferences

---

## Phase 2: User Profile & Restaurant Setup
**Tables:**
- merchant_users
- restaurants
- admin_users
- notification_preferences

---

## Phase 3: Dashboard & Analytics Foundation
**Tables:**
- orders
- order_items
- revenue_tracking
- analytics_snapshots
- merchant_users
- admin_activity_log

---

## Phase 4: Menu Management System
**Tables:**
- menu_categories
- menu_items
- menu_item_options
- menu_activity_logs

---

## Phase 5: Order Management System
**Tables:**
- orders
- order_items
- order_status_history

---

## Phase 6: Staff Management System
**Tables:**
- staff_invites
- merchant_users
- admin_users
- admin_activity_log

---

## Phase 7: Activity Logging System
**Tables:**
- admin_activity_log
- activity_logs

---

## Phase 8: Refund & Customer Service
**Tables:**
- refund_requests
- customer_complaints
- refund_documents
- orders

---

## Phase 9: Notifications & Real-time Features
**Tables:**
- notifications
- notification_preferences
- orders
- merchant_users

---

## Phase 10: Advanced Features
**Tables:**
- inventory (if implemented)
- refund_requests
- customer_complaints
- menu_items
- orders
- staff_invites
- merchant_users
- restaurants

---

## Phase 11: Testing & Quality Assurance
**Tables:**
- All tables (for comprehensive test coverage)

---

## Phase 12: Deployment & Production
**Tables:**
- All tables (for migrations, backups, and production readiness)

---

**Note:**
- Some tables (e.g., `restaurants`, `activity_logs`, `menu_item_options`, `order_status_history`, `refund_documents`, `analytics_snapshots`, `inventory`) may not be present in your current schema but are referenced in the development plan for future implementation.
- This mapping is based on the current DEVELOPMENT_PLAN.md and your exported schema. Update as your schema or plan evolves.
