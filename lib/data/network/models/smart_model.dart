import 'package:my_travaly_screening_task/my_travaly.dart';
/// SmartModel<T>
/// A powerful and unified reactive model to handle both:
/// - Single-object responses: e.g. User, ProductDetail
/// - List or paginated responses: e.g. List<Product>
///
/// You define [T] as:
/// - `T = Product`  for single item
/// - `T = List<Product>` for paginated or list API
class SmartModel<T> {
  /// Tracks API status (loading, success, error)
  final Rx<RxStatus> status = RxStatus.loading().obs;

  /// Reactive container for any type of response (object or list)
  final Rxn<T> data = Rxn<T>();

  /// Enable pagination mode
  final bool isPaginated;

  /// Pagination state and metadata
  final RxBool isLoadingMore = false.obs;
  final RxBool hasMore = true.obs;
  int currentPage;
  final int pageSize;
  int totalItems;

  /// Scroll controller (useful for infinite scrolling)
  final ScrollController scrollController = ScrollController();

  SmartModel({
    this.isPaginated = false,
    this.pageSize = 10,
    this.currentPage = 1,
    this.totalItems = 0,
  });

  // ================================
  // STATE MANAGEMENT
  // ================================

  /// Automatically handles:
  /// - initial load (page = 1)
  /// - pagination (page > 1)
  /// - refresh (if [refresh] is true)
  void setLoading({bool refresh = false}) {
    if (isPaginated) {
      final isFirstPage = currentPage == 1 || refresh;

      if (isFirstPage) {
        data.value = null;
        currentPage = 1;
        hasMore.value = true;
        isLoadingMore.value = false;
        totalItems = 0;
      } else {
        startLoadMore();
        return;
      }
    } else {
      data.value = null;
    }

    status.value = RxStatus.loading();
  }

  /// Set error state
  void setError({dynamic error,dynamic stackTrace}) {
    debugPrint(error.toString());
    debugPrint(stackTrace.toString());
    status.value = RxStatus.error(error.toString());
    isLoadingMore.value = false;
  }

  /// Load more mode for paginated APIs
  void startLoadMore() {
    isLoadingMore.value = true;
  }

  /// Full reset of model
  void clear() {
    data.value = null;
    currentPage = 1;
    totalItems = 0;
    hasMore.value = true;
    isLoadingMore.value = false;
    status.value = RxStatus.loading();
  }

  void dispose() {
    scrollController.dispose();
  }

  // ================================
  // DATA UPDATE HANDLER
  // ================================

  /// Smart updater for both single-object and list responses.
  /// Automatically handles pagination logic.
  void setData({required dynamic data, int? total}) {
    if (isPaginated) {
      final isFirstPage = currentPage == 1;
      if (isFirstPage) {
        final List incomingList = List.from(data ?? []);
        if (incomingList.isEmpty) {
          hasMore.value = false;
          status.value = RxStatus.error("No data available");
          return;
        }else{
          this.data.value=data;
        }
      } else {
        (this.data.value as List).addAll(data);
      }

      totalItems = total ?? totalItems;
      currentPage++;

      if (!isFirstPage &&(this.data.value as List).length >= totalItems || (data?.isEmpty ?? true) ) {
        hasMore.value = false;
      }

      isLoadingMore.value = false;
      status.value = RxStatus.success();
    } else {
      this.data.value = data;
      status.value = RxStatus.success();
    }
  }




}

extension SmartListModelExtensions<T> on SmartModel<List<T>> {
  /// Add a new item to the list and refresh UI
  void addItem(T item) {
    final currentList = List<T>.from(data.value ?? []);
    currentList.add(item);
    data.value = currentList;
  }

  /// Remove an item by index or object
  void removeItem({int? index, T? item}) {
    final currentList = List<T>.from(data.value ?? []);
    if (index != null && index >= 0 && index < currentList.length) {
      currentList.removeAt(index);
    } else if (item != null) {
      currentList.remove(item);
    }
    data.value = currentList;
  }

  /// Update item at given index
  void updateItem(int index, T updatedItem) {
    final currentList = List<T>.from(data.value ?? []);
    if (index >= 0 && index < currentList.length) {
      currentList[index] = updatedItem;
      data.value = currentList;
    }
  }

  /// Clear the entire list
  void clearList() {
    data.value = [];
  }
}
