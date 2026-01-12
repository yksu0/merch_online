import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';

/// Performance optimization utilities for the app
class AppPerformance {
  
  /// Optimized image loading with caching
  static Widget cachedImage({
    required String imageUrl,
    double? width,
    double? height,
    BoxFit fit = BoxFit.cover,
    Widget? placeholder,
    Widget? errorWidget,
  }) {
    return CachedNetworkImage(
      imageUrl: imageUrl,
      width: width,
      height: height,
      fit: fit,
      placeholder: (context, url) => placeholder ?? 
        const Center(child: CircularProgressIndicator()),
      errorWidget: (context, url, error) => errorWidget ?? 
        const Icon(Icons.error),
      memCacheWidth: width?.toInt(),
      memCacheHeight: height?.toInt(),
      maxWidthDiskCache: 1000,
      maxHeightDiskCache: 1000,
    );
  }

  /// Debounce function for search and input fields
  static void debounce(
    VoidCallback callback, {
    Duration delay = const Duration(milliseconds: 500),
  }) {
    Future.delayed(delay, callback);
  }

  /// Lazy load widget builder
  static Widget lazyLoadBuilder({
    required Widget Function(BuildContext) builder,
    Widget? placeholder,
  }) {
    return Builder(
      builder: (context) {
        return FutureBuilder(
          future: Future.delayed(const Duration(milliseconds: 50)),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.done) {
              return builder(context);
            }
            return placeholder ?? const SizedBox.shrink();
          },
        );
      },
    );
  }

  /// Optimized list view with pagination
  static Widget paginatedListView({
    required int itemCount,
    required Widget Function(BuildContext, int) itemBuilder,
    required VoidCallback onLoadMore,
    bool hasMore = true,
    bool isLoading = false,
    ScrollController? controller,
  }) {
    final scrollController = controller ?? ScrollController();
    
    scrollController.addListener(() {
      if (scrollController.position.pixels >= 
          scrollController.position.maxScrollExtent - 200) {
        if (hasMore && !isLoading) {
          onLoadMore();
        }
      }
    });

    return ListView.builder(
      controller: scrollController,
      itemCount: itemCount + (hasMore ? 1 : 0),
      itemBuilder: (context, index) {
        if (index == itemCount) {
          return const Center(
            child: Padding(
              padding: EdgeInsets.all(16.0),
              child: CircularProgressIndicator(),
            ),
          );
        }
        return itemBuilder(context, index);
      },
    );
  }

  /// Memory-efficient image cache configuration
  static void configureImageCache() {
    PaintingBinding.instance.imageCache.maximumSize = 100;
    PaintingBinding.instance.imageCache.maximumSizeBytes = 50 * 1024 * 1024; // 50 MB
  }

  /// Clear image cache
  static void clearImageCache() {
    PaintingBinding.instance.imageCache.clear();
    PaintingBinding.instance.imageCache.clearLiveImages();
  }
}

/// Mixin for automatic disposal of resources
mixin AutoDisposeMixin<T extends StatefulWidget> on State<T> {
  final List<VoidCallback> _disposables = [];

  void addDisposable(VoidCallback disposable) {
    _disposables.add(disposable);
  }

  @override
  void dispose() {
    for (final disposable in _disposables) {
      disposable();
    }
    super.dispose();
  }
}

/// Performance monitoring
class PerformanceMonitor {
  static final Map<String, DateTime> _timers = {};

  static void startTimer(String label) {
    _timers[label] = DateTime.now();
  }

  static Duration? stopTimer(String label) {
    final startTime = _timers.remove(label);
    if (startTime != null) {
      final duration = DateTime.now().difference(startTime);
      debugPrint('⏱️ $label took ${duration.inMilliseconds}ms');
      return duration;
    }
    return null;
  }

  static void logMemoryUsage() {
    // This would require platform-specific implementation
    debugPrint('📊 Memory monitoring requires platform channels');
  }
}
