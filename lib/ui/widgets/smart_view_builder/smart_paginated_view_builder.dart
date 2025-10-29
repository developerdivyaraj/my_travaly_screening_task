import 'package:my_travaly_screening_task/my_travaly.dart';

/// SmartPaginatedView<T>
/// A fully reusable widget to render paginated list/grid views using [SmartModel<List<T>>]
/// Automatically handles:
/// - loading, error, and success states using [SmartViewBuilder]
/// - infinite scroll
/// - pull-to-refresh
/// - list or grid mode
class SmartPaginatedViewBuilder<T> extends StatelessWidget {
  /// The unified smart model that holds status, list data, and pagination state
  final SmartModel<List<T>> smartModel;

  /// Builder to create UI for each item in the list
  final Widget Function(BuildContext context, T item, int index) itemBuilder;

  /// Called when user reaches near bottom (infinite scroll trigger)
  final VoidCallback onLoadMore;

  /// Optional callback for pull-to-refresh
  final Future<void> Function()? onRefresh;

  /// Optional scroll controller (defaults to smartModel.scrollController)
  final ScrollController? scrollController;

  /// Optional padding around list/grid content
  final EdgeInsetsGeometry? padding;

  /// Optional bottom loader shown when loading more data
  final Widget? bottomLoader;

  /// Optional loader shown during initial loading
  final Widget? loader;

  /// Optional custom error builder
  final Widget Function(String error)? errorBuilder;

  /// Optional retry handler for initial load failure
  final VoidCallback? onRetry;

  /// Whether to display as grid (default: false = list)
  final bool isGrid;

  /// Custom grid delegate (required when isGrid = true)
  final SliverGridDelegate? gridDelegate;

  const SmartPaginatedViewBuilder({
    super.key,
    required this.smartModel,
    required this.itemBuilder,
    required this.onLoadMore,
    this.onRefresh,
    this.scrollController,
    this.padding,
    this.bottomLoader,
    this.loader,
    this.errorBuilder,
    this.onRetry,
    this.isGrid = false,
    this.gridDelegate,
  });

  @override
  Widget build(BuildContext context) {
    return SmartViewBuilder<List<T>>(
      smartModel: smartModel,
      loader: loader,
      errorBuilder: errorBuilder,
      onRetry: onRetry,
      onSuccess: (items) {
        // Infinite scroll logic
        Widget content = NotificationListener<ScrollNotification>(
          onNotification: (scrollInfo) {
            if (scrollInfo.metrics.pixels >= scrollInfo.metrics.maxScrollExtent - 100 &&
                smartModel.hasMore.value &&
                !smartModel.isLoadingMore.value) {
              onLoadMore();
            }
            return false;
          },
          child: CustomScrollView(
            controller: scrollController ?? smartModel.scrollController,
            slivers: [
              // Grid or List rendering
              if (isGrid)
                SliverPadding(
                  padding: padding ?? EdgeInsets.zero,
                  sliver: SliverGrid(
                    delegate: SliverChildBuilderDelegate(
                          (context, index) => itemBuilder(context, items[index], index),
                      childCount: items.length,
                    ),
                    gridDelegate: gridDelegate ??
                        const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2),
                  ),
                )
              else
                SliverPadding(
                  padding: padding ?? EdgeInsets.zero,
                  sliver: SliverList(
                    delegate: SliverChildBuilderDelegate(
                          (context, index) => itemBuilder(context, items[index], index),
                      childCount: items.length,
                    ),
                  ),
                ),

              // Bottom loader while loading next page
              if (smartModel.hasMore.value && smartModel.isLoadingMore.value)
                SliverToBoxAdapter(
                  child: Padding(
                    padding:  EdgeInsets.symmetric(vertical: width_16),
                    child: Center(
                      child: bottomLoader ?? const SmartCircularProgressIndicator(),
                    ),
                  ),
                ),
            ],
          ),
        );

        // Optional pull-to-refresh
        return onRefresh != null
            ? RefreshIndicator.adaptive(
          onRefresh: onRefresh!,
          triggerMode: RefreshIndicatorTriggerMode.anywhere,
          child: content,
        )
            : content;
      },
    );
  }
}
