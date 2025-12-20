import 'package:flutter/material.dart';
import '../../core/constants/app_constants.dart';

/// Custom status badge widget for displaying order status, availability, etc.
class StatusBadge extends StatelessWidget {
  final String text;
  final Color backgroundColor;
  final Color textColor;
  final IconData? icon;

  const StatusBadge({
    super.key,
    required this.text,
    required this.backgroundColor,
    this.textColor = Colors.white,
    this.icon,
  });

  /// Factory constructor for online status
  factory StatusBadge.online() {
    return const StatusBadge(
      text: 'Online',
      backgroundColor: AppColors.statusOnline,
      icon: Icons.circle,
    );
  }

  /// Factory constructor for offline status
  factory StatusBadge.offline() {
    return const StatusBadge(
      text: 'Offline',
      backgroundColor: AppColors.statusOffline,
      icon: Icons.circle,
    );
  }

  /// Factory constructor for busy status
  factory StatusBadge.busy() {
    return const StatusBadge(
      text: 'Busy',
      backgroundColor: AppColors.statusBusy,
      textColor: AppColors.evergreen,
      icon: Icons.circle,
    );
  }

  /// Factory constructor for success status
  factory StatusBadge.success(String text) {
    return StatusBadge(
      text: text,
      backgroundColor: AppColors.merchantSuccess,
      icon: Icons.check_circle,
    );
  }

  /// Factory constructor for warning status
  factory StatusBadge.warning(String text) {
    return StatusBadge(
      text: text,
      backgroundColor: AppColors.merchantWarning,
      textColor: AppColors.evergreen,
      icon: Icons.warning,
    );
  }

  /// Factory constructor for danger status
  factory StatusBadge.danger(String text) {
    return StatusBadge(
      text: text,
      backgroundColor: AppColors.merchantDanger,
      icon: Icons.error,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppDimensions.statusBadgeHorizontalPadding,
        vertical: AppDimensions.statusBadgeVerticalPadding,
      ),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(AppDimensions.statusBadgeRadius),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(
              icon,
              size: AppDimensions.iconXs,
              color: textColor,
            ),
            const SizedBox(width: AppDimensions.elementSpacing / 2),
          ],
          Text(
            text,
            style: TextStyle(
              fontSize: AppTypography.fontSizeBodySm,
              fontWeight: AppTypography.medium,
              color: textColor,
              height: 1.0,
            ),
          ),
        ],
      ),
    );
  }
}

/// Custom card widget following the design system
class AppCard extends StatelessWidget {
  final Widget child;
  final EdgeInsets? padding;
  final VoidCallback? onTap;
  final Color? backgroundColor;
  final double? elevation;
  final BorderRadius? borderRadius;

  const AppCard({
    super.key,
    required this.child,
    this.padding,
    this.onTap,
    this.backgroundColor,
    this.elevation,
    this.borderRadius,
  });

  @override
  Widget build(BuildContext context) {
    final card = Card(
      color: backgroundColor ?? AppColors.surfacePrimary,
      elevation: elevation ?? 2,
      shape: RoundedRectangleBorder(
        borderRadius: borderRadius ?? BorderRadius.circular(AppDimensions.cardRadius),
      ),
      child: Padding(
        padding: padding ?? const EdgeInsets.all(AppDimensions.cardPadding),
        child: child,
      ),
    );

    if (onTap != null) {
      return InkWell(
        onTap: onTap,
        borderRadius: borderRadius ?? BorderRadius.circular(AppDimensions.cardRadius),
        child: card,
      );
    }

    return card;
  }
}

/// Custom app button following the design system
class AppButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final bool isLoading;
  final ButtonType type;
  final IconData? icon;
  final double? width;
  final double? height;

  const AppButton({
    super.key,
    required this.text,
    this.onPressed,
    this.isLoading = false,
    this.type = ButtonType.primary,
    this.icon,
    this.width,
    this.height,
  });

  @override
  Widget build(BuildContext context) {
    Widget buttonChild = Row(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        if (isLoading) ...[
          const SizedBox(
            width: 16,
            height: 16,
            child: CircularProgressIndicator(
              strokeWidth: 2,
              valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
            ),
          ),
          const SizedBox(width: AppDimensions.elementSpacing),
        ] else if (icon != null) ...[
          Icon(icon, size: AppDimensions.iconSm),
          const SizedBox(width: AppDimensions.elementSpacing),
        ],
        Flexible(
          child: Text(
            text,
            overflow: TextOverflow.ellipsis,
            maxLines: 1,
          ),
        ),
      ],
    );

    Widget button;
    
    switch (type) {
      case ButtonType.primary:
        button = ElevatedButton(
          onPressed: isLoading ? null : onPressed,
          child: buttonChild,
        );
        break;
      case ButtonType.secondary:
        button = OutlinedButton(
          onPressed: isLoading ? null : onPressed,
          child: buttonChild,
        );
        break;
      case ButtonType.text:
        button = TextButton(
          onPressed: isLoading ? null : onPressed,
          child: buttonChild,
        );
        break;
    }

    if (width != null || height != null) {
      return SizedBox(
        width: width,
        height: height ?? AppDimensions.buttonHeightMd,
        child: button,
      );
    }

    return button;
  }
}

enum ButtonType { primary, secondary, text }

/// Loading overlay widget
class LoadingOverlay extends StatelessWidget {
  final bool isLoading;
  final Widget child;
  final String? message;

  const LoadingOverlay({
    super.key,
    required this.isLoading,
    required this.child,
    this.message,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        child,
        if (isLoading)
          Container(
            color: Colors.black.withValues(alpha: 0.5),
            child: Center(
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.all(AppDimensions.cardPadding),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const CircularProgressIndicator(
                        valueColor: AlwaysStoppedAnimation<Color>(AppColors.turfGreen),
                      ),
                      if (message != null) ...[
                        const SizedBox(height: AppDimensions.componentSpacing),
                        Text(
                          message!,
                          style: Theme.of(context).textTheme.bodyMedium,
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ],
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }
}

/// Empty state widget
class EmptyStateWidget extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final String? actionText;
  final VoidCallback? onAction;

  const EmptyStateWidget({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
    this.actionText,
    this.onAction,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            icon,
            size: AppDimensions.iconXl * 1.5,
            color: AppColors.statusOffline,
          ),
          const SizedBox(height: AppDimensions.componentSpacing),
          Text(
            title,
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
              color: AppColors.statusOffline,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: AppDimensions.elementSpacing),
          Text(
            subtitle,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: AppColors.statusOffline,
            ),
            textAlign: TextAlign.center,
          ),
          if (actionText != null && onAction != null) ...[
            const SizedBox(height: AppDimensions.componentSpacing),
            AppButton(
              text: actionText!,
              onPressed: onAction,
              type: ButtonType.secondary,
            ),
          ],
        ],
      ),
    );
  }
}