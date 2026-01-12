import 'package:flutter/material.dart';

/// Go Tawee Merchant App Color Constants
/// Based on the design specifications from instructions.md
class AppColors {
  // Core Brand Colors - Consistent with Consumer App
  static const Color porcelain = Color(0xFFFDFDFA);        // Primary background
  static const Color turfGreen = Color(0xFF237E56);        // Primary brand color
  static const Color lightGold = Color(0xFFEAD290);        // Secondary accent
  static const Color amberFlame = Color(0xFFFDBC22);       // Call-to-action & highlights
  static const Color evergreen = Color(0xFF183526);        // Text & dark elements

  // Merchant Dashboard Specific
  static const Color merchantPrimary = Color(0xFF237E56);  // Consistent with brand
  static const Color merchantSuccess = Color(0xFF28A745);  // Order confirmations, revenue positive
  static const Color merchantWarning = Color(0xFFFFC107);  // Pending orders, low stock alerts
  static const Color merchantDanger = Color(0xFFDC3545);   // Order cancellations, critical alerts
  static const Color merchantInfo = Color(0xFF17A2B8);     // Information panels, statistics

  // Status Indicators
  static const Color statusOnline = Color(0xFF28A745);     // Restaurant active/online
  static const Color statusActive = Color(0xFF28A745);     // Active delivery/order status
  static const Color statusBusy = Color(0xFFFFC107);       // High order volume
  static const Color statusOffline = Color(0xFF6C757D);    // Restaurant closed/inactive
  static const Color revenuePositive = Color(0xFF28A745);  // Profit indicators
  static const Color revenueNeutral = Color(0xFF6C757D);   // Break-even indicators

  // Merchant App Specific Aliases
  static const Color merchantError = merchantDanger;       // Alias for consistency

  // Background & Surface Colors
  static const Color surfacePrimary = Color(0xFFFFFFFF);   // Card backgrounds
  static const Color surfaceSecondary = Color(0xFFF8F9FA); // Section backgrounds
  static const Color surfaceTertiary = Color(0xFFE9ECEF);  // Disabled states
  static const Color borderLight = Color(0xFFDEE2E6);      // Subtle borders
  static const Color borderMedium = Color(0xFFCED4DA);     // Standard borders

  // Chart and Data Visualization
  static const Color chartPrimary = merchantPrimary;       // Primary data series
  static const Color chartSecondary = lightGold;           // Secondary data series
  static const Color chartAccent = amberFlame;             // Highlight data points
  static const Color chartGrid = borderLight;              // Grid lines
  static const Color chartText = evergreen;                // Chart labels

  // Trend Colors for Analytics
  static const Color trendPositive = merchantSuccess;      // Upward trends
  static const Color trendNegative = merchantDanger;       // Downward trends
  static const Color trendNeutral = merchantInfo;          // Stable trends

  // Shadow Colors
  static const Color shadowLight = Color(0x14000000);      // rgba(0,0,0,0.08)
  static const Color shadowMedium = Color(0x1F000000);     // rgba(0,0,0,0.12)
}

/// Typography Constants
class AppTypography {
  static const String primaryFontFamily = 'Poppins';
  static const String monoFontFamily = 'SF Mono';

  // Font Weights
  static const FontWeight light = FontWeight.w300;
  static const FontWeight regular = FontWeight.w400;
  static const FontWeight medium = FontWeight.w500;
  static const FontWeight semiBold = FontWeight.w600;
  static const FontWeight bold = FontWeight.w700;

  // Font Sizes
  static const double fontSizeH1 = 32.0;     // Page titles
  static const double fontSizeH2 = 28.0;     // Section headers
  static const double fontSizeH3 = 24.0;     // Subsection titles
  static const double fontSizeH4 = 20.0;     // Card titles
  static const double fontSizeH5 = 18.0;     // Small headers
  static const double fontSizeBodyLg = 16.0; // Primary text
  static const double fontSizeBody = 14.0;   // Standard text
  static const double fontSizeBodySm = 12.0; // Secondary text
  static const double fontSizeCaption = 11.0; // Captions, labels
  static const double fontSizeButton = 14.0;  // Button text
  static const double fontSizeInput = 16.0;   // Form inputs
  static const double fontSizeCode = 14.0;    // Order IDs, codes

  // Line Heights
  static const double lineHeightH1 = 1.25;
  static const double lineHeightH2 = 1.3;
  static const double lineHeightH3 = 1.35;
  static const double lineHeightH4 = 1.4;
  static const double lineHeightH5 = 1.45;
  static const double lineHeightBody = 1.5;
  static const double lineHeightBodySm = 1.4;
  static const double lineHeightCaption = 1.3;
  static const double lineHeightButton = 1.0;
}

/// Layout and Spacing Constants
class AppDimensions {
  // Container Specifications
  static const double containerPadding = 16.0;        // Standard screen margins
  static const double containerMaxWidth = 480.0;      // Maximum content width
  static const double sectionSpacing = 24.0;          // Between major sections
  static const double componentSpacing = 16.0;        // Between components
  static const double elementSpacing = 8.0;           // Between small elements

  // Touch Targets
  static const double touchTargetMin = 44.0;          // Minimum tap target
  static const double touchTargetPreferred = 48.0;    // Preferred tap target
  static const double buttonHeightSm = 36.0;          // Small buttons
  static const double buttonHeightMd = 44.0;          // Standard buttons
  static const double buttonHeightLg = 52.0;          // Primary action buttons

  // Navigation
  static const double navHeight = 80.0;               // Bottom nav including safe area
  static const double navTabWidth = 0.25;             // 25% for 4 equal tabs
  static const double navIconSize = 24.0;             // Tab icons
  static const double navActiveIndicator = 3.0;       // Active tab indicator

  // Header
  static const double headerHeight = 56.0;            // Standard header
  static const double headerTitleSize = 18.0;         // Header title
  static const double headerIconSize = 24.0;          // Navigation icons

  // Card System
  static const double cardRadius = 12.0;              // Standard card radius
  static const double cardPadding = 16.0;             // Internal card spacing
  static const double cardRadiusSm = 8.0;             // Small cards
  static const double cardRadiusLg = 16.0;            // Large feature cards

  // Form Controls
  static const double inputHeight = 48.0;             // Standard input height
  static const double inputPadding = 12.0;            // Input internal spacing
  static const double inputHorizontalPadding = 16.0;  // Input horizontal padding
  static const double inputRadius = 8.0;              // Input border radius
  static const double inputBorderWidth = 1.0;         // Border width
  static const double inputFocusBorderWidth = 2.0;    // Focus border width

  // Button Specifications
  static const double buttonRadius = 8.0;             // Button border radius
  static const double buttonPadding = 12.0;           // Button vertical padding
  static const double buttonHorizontalPadding = 24.0; // Button horizontal padding

  // Dashboard Specific
  static const int dashboardColumns = 2;              // Mobile grid columns
  static const double statCardHeight = 120.0;         // Statistics card height
  static const double chartHeightSm = 200.0;          // Small chart containers
  static const double chartHeightMd = 280.0;          // Medium chart containers
  static const double chartHeightLg = 360.0;          // Large chart containers

  // Status Indicators
  static const double statusIndicatorSize = 8.0;      // Status dot size
  static const double statusBadgeRadius = 12.0;       // Status badge radius
  static const double statusBadgeHorizontalPadding = 8.0;  // Status badge horizontal padding
  static const double statusBadgeVerticalPadding = 4.0;    // Status badge vertical padding

  // Icon Sizes
  static const double iconXs = 16.0;                  // Small inline icons
  static const double iconSm = 20.0;                  // Standard UI icons
  static const double iconMd = 24.0;                  // Navigation icons
  static const double iconLg = 32.0;                  // Feature icons
  static const double iconXl = 48.0;                  // Hero/illustration icons
}

/// Animation Constants
class AppAnimations {
  // Transition Durations
  static const Duration transitionFast = Duration(milliseconds: 150);    // Quick state changes
  static const Duration transitionMedium = Duration(milliseconds: 250);  // Standard interactions
  static const Duration transitionSlow = Duration(milliseconds: 350);    // Page transitions

  // Easing Curves
  static const Curve easeInOut = Curves.easeInOut;    // Material design
  static const Curve easeOut = Curves.easeOut;        // Decelerated
  static const Curve easeIn = Curves.easeIn;          // Accelerated
}

/// Responsive Breakpoints
class AppBreakpoints {
  static const double mobileSm = 375.0;     // iPhone SE, small phones
  static const double mobileMd = 390.0;     // iPhone 12 mini
  static const double mobileLg = 414.0;     // iPhone 11 Pro Max
  static const double tabletSm = 768.0;     // iPad Mini
  static const double tabletLg = 1024.0;    // iPad Air/Pro
  static const double desktop = 1280.0;     // Desktop fallback
}