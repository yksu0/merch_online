# Go Tawee Merchant App

## Project Overview

The Go Tawee Merchant App is a Flutter-based mobile application that serves as the restaurant/business partner interface for the Go Tawee unified food delivery platform. This application enables restaurants to manage their presence, orders, menu items, and business operations within the Go Tawee ecosystem.

## System Architecture

### User Roles and Permissions

#### Owner/Admin Role
- **Dashboard Access**: View staff activity logs, order notifications, business metrics
- **Analytics Access**: Performance insights, trends, comprehensive reports
- **Staff Management**: Create expiring invite codes, deactivate staff accounts, handle password reset requests
- **Menu Management**: Full CRUD operations on menu items, pricing control, inventory management
- **Business Oversight**: Monitor all staff activities through comprehensive logging system
- **Notification System**: Receives notifications for all critical business activities

#### Staff Role
- **Order Management**: Accept/reject orders, update order status, manage complete order workflow
- **Limited Menu Management**: View menu items with prices, toggle item availability only
- **Customer Service**: Process refunds with proper documentation validation, handle customer complaints
- **Activity Tracking**: All actions are logged and monitored by Owner
- **No Dashboard/Analytics Access**: Limited to operational functions only

### Authentication System

#### Owner Registration
- Traditional email/password registration with business verification
- Business document validation required
- Official ID verification process
- Full account privileges upon verification

#### Staff Account Creation
- Owner generates expiring invite codes for staff members
- Staff use invite codes to create their accounts
- Prevents unauthorized staff account requests
- Invite codes have configurable expiration periods

#### Password Reset System
- Owner-mediated password reset for staff accounts
- Staff requests password reset through the app
- Owner receives notification and can generate temporary reset codes
- Staff uses reset code to establish new password
- Maintains security while providing Owner control

### User Interface Architecture

#### Navigation Structure
- Collapsible sidebar navigation for consistency
- Role-based visibility and feature access
- Owner Navigation: Dashboard, Orders, Menu, Analytics, Staff Management
- Staff Navigation: Orders, Menu (Dashboard and Analytics hidden)

#### Design System Implementation
- Consistent with Go Tawee consumer app branding
- Color palette: Porcelain (#FDFDFA), Turf Green (#237E56), Light Gold (#EAD290), Amber Flame (#FDBC22), Evergreen (#183526)
- Typography: Inter font family with defined scale hierarchy
- Responsive design following mobile-first approach
- Component-based architecture with reusable widgets

## Feature Specifications

### Order Management System
- Staff handle all order operations (accept/reject, status updates)
- Real-time order tracking and management
- Owner receives notifications but does not directly manage orders
- Comprehensive order history and status tracking
- Integration with delivery tracking system

### Menu Management System

#### Owner Capabilities
- Create new menu items with photos, descriptions, pricing
- Edit existing menu items (all fields)
- Delete menu items
- Manage inventory levels and pricing strategies
- Bulk menu operations

#### Staff Capabilities
- View complete menu with pricing information
- Toggle item availability (in stock/out of stock)
- Cannot modify prices, descriptions, or delete items
- All availability changes logged for Owner review

### Refund and Complaint System
- Staff can process refunds when customers provide valid documentation
- Photo and document validation workflow
- Customer complaint handling and resolution tracking
- All refund activities logged with reasons and documentation
- Audit trail for financial reconciliation

### Activity Logging System
- Comprehensive tracking of all staff actions
- Real-time activity feed in Owner dashboard
- Timestamped entries with staff member identification
- Activity categories: Order Management, Menu Changes, Refunds, Customer Service
- Detailed audit trail for business oversight

### Analytics Dashboard (Owner Only)
- Revenue tracking and financial metrics
- Order volume and performance statistics
- Staff productivity and activity analysis
- Customer satisfaction metrics
- Business intelligence reporting

## Technical Implementation Plan

### Phase 1: Foundation Setup
1. **Flutter Project Structure**
   - Feature-based folder organization
   - Core dependencies configuration
   - Build configuration for multiple environments

2. **Design System Implementation**
   - Flutter ThemeData configuration
   - Color scheme and typography definitions
   - Reusable component library

3. **Core Components Library**
   - Custom buttons, cards, form controls
   - Navigation components
   - Status indicators and badges

### Phase 2: Authentication and User Management
4. **Authentication System**
   - Owner registration with business verification
   - Staff invite code system with expiration
   - Role-based access control

5. **Role-Based Navigation**
   - Collapsible sidebar implementation
   - Dynamic navigation based on user role
   - Route guards and permission checking

### Phase 3: Core Business Features
6. **Owner Dashboard**
   - Business metrics and statistics
   - Staff activity monitoring
   - Notification system integration

7. **Order Management Interface**
   - Staff-focused order workflow
   - Real-time order updates
   - Status management system

8. **Menu Management System**
   - Role-based menu operations
   - Photo upload and management
   - Availability toggling with logging

### Phase 4: Advanced Features
9. **Analytics Implementation**
   - Chart and graph libraries integration
   - Performance metrics visualization
   - Business intelligence reporting

10. **Staff Account Management**
    - Invite code generation and tracking
    - Account deactivation functionality
    - Password reset workflow

11. **Activity Logging and Audit**
    - Comprehensive action tracking
    - Real-time activity feeds
    - Audit trail implementation

12. **Refund and Complaint System**
    - Document validation workflow
    - Customer service tools
    - Financial reconciliation features

## Technical Stack

### Core Framework
- Flutter 3.x with Dart
- Material Design 3 components
- Responsive design implementation

### State Management
- Riverpod for dependency injection and state management
- Role-based state management architecture
- Real-time data synchronization

### Navigation
- go_router for declarative routing
- Route guards for role-based access
- Deep linking support

### UI Components
- Custom widget library based on design system
- fl_chart for analytics visualization
- cached_network_image for photo management
- flutter_svg for icon implementation

### Networking and Data
- dio for HTTP client implementation
- JSON serialization with built_value or freezed
- Real-time updates with WebSocket or Server-Sent Events

### Authentication and Security
- JWT token management
- Secure storage for sensitive data
- Role-based access control middleware

### Development Tools
- flutter_lints for code quality
- build_runner for code generation
- flutter_launcher_icons for app icons

## Performance and Quality Requirements

### Performance Standards
- Initial load time under 3 seconds on 3G connection
- Smooth animations at 60fps on target devices
- Memory usage under 100MB for typical sessions
- Time to interactive under 5 seconds

### Accessibility Requirements
- Minimum touch target size: 44x44px
- Color contrast ratio: 4.5:1 for normal text, 3:1 for large text
- Screen reader support with semantic labeling
- Support for system font scaling up to 200%

### Testing Strategy
- Unit tests for business logic
- Widget tests for UI components
- Integration tests for user workflows
- Accessibility testing compliance

## Security Considerations

### Data Protection
- Secure storage of authentication tokens
- Encrypted communication with backend services
- Role-based data access restrictions
- Activity logging for security auditing

### User Account Security
- Strong password requirements
- Account lockout mechanisms
- Session management and timeout
- Owner-controlled staff account lifecycle

## Deployment and Maintenance

### Build Configuration
- Development, staging, and production environments
- Code signing and release management
- Automated testing pipeline
- Performance monitoring integration

### Maintenance Strategy
- Regular dependency updates
- Security patch management
- Performance optimization cycles
- User feedback integration process

## Development Guidelines

### Code Organization
- Feature-based folder structure
- Consistent naming conventions
- Comprehensive documentation requirements
- Code review and quality assurance processes

### Version Control
- Git-based workflow with feature branches
- Semantic versioning for releases
- Change log maintenance
- Release note documentation

This document serves as the comprehensive specification and implementation guide for the Go Tawee Merchant App development process.