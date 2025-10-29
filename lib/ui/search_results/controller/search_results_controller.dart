import 'package:my_travaly_screening_task/my_travaly.dart';

class SearchResultsController extends GetxController {
  RxString searchQuery = ''.obs;
  RxList<HotelModel> hotels = <HotelModel>[].obs;
  RxBool isLoading = false.obs;
  RxBool isLoadingMore = false.obs;
  
  int currentPage = 1;
  final int itemsPerPage = 10;
  RxBool hasMoreData = true.obs;
  RxInt totalCount = 0.obs;

  @override
  void onInit() {
    super.onInit();
    _loadInitialData();
  }

  void _loadInitialData() {
    final args = Get.arguments;
    if (args != null) {
      searchQuery.value = args[AppRouteArgs.query] ?? '';
      if (args[AppRouteArgs.hotels] != null) {
        final argHotels = args[AppRouteArgs.hotels];
        if (argHotels is List<HotelModel>) {
          hotels.value = List<HotelModel>.from(argHotels);
        } else if (argHotels is RxList<HotelModel>) {
          hotels.value = argHotels.toList();
        }
      }
    }
  }

  Future<void> loadMoreHotels() async {
    if (isLoadingMore.value || !hasMoreData.value) return;

    isLoadingMore.value = true;
    currentPage++;

    try {
      await Future.delayed(const Duration(milliseconds: 500));
      
      // Add more sample hotels
      final moreHotels = _getMoreHotels();
      hotels.addAll(moreHotels);
      
      // Simulate pagination end
      if (currentPage >= 3) {
        hasMoreData.value = false;
      }
    } catch (e) {
      Utils.showMessage('Error loading more hotels');
    } finally {
      isLoadingMore.value = false;
    }
  }

  List<HotelModel> _getMoreHotels() {
    return [
      HotelModel(
        propertyCode: '6',
        propertyName: 'Desert Oasis Hotel',
        propertyType: 'hotel',
        propertyStar: 5,
        propertyImage: 'https://images.unsplash.com/photo-1551882547-ff40c63fe5fa',
        propertyAddress: PropertyAddress(
          street: '100 Desert Rd',
          city: 'Dubai',
          state: 'Dubai',
          country: 'United Arab Emirates',
          zipcode: '00000',
        ),
        googleReview: GoogleReview(
          reviewPresent: true,
          data: ReviewData(overallRating: 4.9, totalUserRating: 1200),
        ),
        staticPrice: PriceInfo(
          amount: 300.00,
          displayAmount: '\u20B9300.00',
          currencyAmount: '300.00',
          currencySymbol: '\u20B9',
        ),
      ),
      HotelModel(
        propertyCode: '7',
        propertyName: 'Coastal Retreat',
        propertyType: 'hotel',
        propertyStar: 4,
        propertyImage: 'https://images.unsplash.com/photo-1616401784845-180882ba9ba8',
        propertyAddress: PropertyAddress(
          street: '555 Coast Hwy',
          city: 'Los Angeles',
          state: 'California',
          country: 'United States',
          zipcode: '90001',
        ),
        googleReview: GoogleReview(
          reviewPresent: true,
          data: ReviewData(overallRating: 4.6, totalUserRating: 800),
        ),
        staticPrice: PriceInfo(
          amount: 220.00,
          displayAmount: '\$220.00',
          currencyAmount: '220.00',
          currencySymbol: '\$',
        ),
      ),
    ];
  }

  void onHotelTap(HotelModel hotel) {
    Utils.showMessage('${hotel.propertyName ?? 'Hotel'} — ${hotel.propertyAddress?.city ?? ''}');
  }

  Future<void> refreshHotels() async {
    isLoading.value = true;
    currentPage = 1;
    hasMoreData.value = true;
    
    try {
      await loadMoreHotels();
    } finally {
      isLoading.value = false;
    }
  }
}

