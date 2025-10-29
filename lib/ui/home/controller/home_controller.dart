import 'package:my_travaly_screening_task/my_travaly.dart';

class HomeController extends GetxController {
  TextEditingController searchController = TextEditingController();
  final ScrollController scrollController = ScrollController();
  
  RxList<HotelModel> hotels = <HotelModel>[].obs;
  RxList<HotelModel> filteredHotels = <HotelModel>[].obs;
  RxBool isLoading = false.obs;
  RxBool isLoadingMore = false.obs;
  RxString searchQuery = ''.obs;
  RxBool hasMoreData = true.obs;
  
  // Filter & Sort options
  RxString selectedEntityType = 'Any'.obs;
  RxString selectedSearchType = 'byCity'.obs;
  RxString selectedCurrency = 'INR'.obs;
  
  // Location fields
  RxString country = 'India'.obs;
  RxString state = 'Karnataka'.obs;
  RxString city = 'Bangalore'.obs;
  RxString address = 'Reddy Garden, Mylasandra Main Road, Begur Hobli, Bangalore- 560068, Karnataka, India'.obs;
  
  int currentPage = 1;
  final int itemsPerPage = 10;
  
  // Available options
  final List<String> entityTypes = ['Any', 'hotel', 'resort', 'Home Stay', 'Camp_sites/tent'];
  final List<String> searchTypes = ['byCity', 'byState', 'byCountry', 'byRandom'];
  RxList<CurrencyModel> currencies = <CurrencyModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    loadHotels();
    loadCurrencies();
    setupSearchListener();
    setupScrollListener();
  }

  Future<void> loadCurrencies() async {
    final result = await AppRepository.instance.getCurrencyList();
    result?.fold(
      (l) {
        Utils.showMessage('Error loading currencies: ${l.errorMessage}');
      },
      (currencyList) {
        currencies.value = currencyList;
      },
    );
  }

  void setupScrollListener() {
    scrollController.addListener(() {
      final scrollPosition = scrollController.position;
      if (scrollPosition.pixels >= scrollPosition.maxScrollExtent - 200 && 
          hasMoreData.value && 
          !isLoadingMore.value && 
          !isLoading.value) {
        loadMoreHotels();
      }
    });
  }

  void setupSearchListener() {
    searchController.addListener(() {
      searchQuery.value = searchController.text;
      filterHotels();
    });
  }

  void filterHotels() {
    if (searchQuery.value.isEmpty) {
      filteredHotels.value = hotels;
      return;
    }

    final query = searchQuery.value.toLowerCase();
    filteredHotels.value = hotels.where((hotel) {
      return hotel.name?.toLowerCase().contains(query) == true ||
          hotel.city?.toLowerCase().contains(query) == true ||
          hotel.state?.toLowerCase().contains(query) == true ||
          hotel.country?.toLowerCase().contains(query) == true;
    }).toList();
  }

  Future<void> loadHotels({bool isRefresh = false}) async {
    if (isRefresh) {
      currentPage = 1;
      hasMoreData.value = true;
      hotels.clear();
      filteredHotels.clear();
    }
    
    isLoading.value = true;
    
    try {
      // Build filter based on selected search type
      final filter = _buildFilter();

      final result = await AppRepository.instance.getPopularStays(
        limit: itemsPerPage,
        page: currentPage,
        entityType: selectedEntityType.value,
        filter: filter,
        currency: selectedCurrency.value,
      );

      result?.fold(
        (l) {
          Utils.showMessage('Error loading hotels: ${l.errorMessage}');
        },
        (hotelList) {
          if (isRefresh) {
            hotels.value = hotelList;
          } else {
            hotels.addAll(hotelList);
          }
          filteredHotels.value = hotels;
          
          // Check if there's more data
          hasMoreData.value = hotelList.length >= itemsPerPage;
        },
      );
    } catch (e) {
      Utils.showMessage('Error loading hotels: ${e.toString()}');
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> loadMoreHotels() async {
    if (isLoadingMore.value || !hasMoreData.value || isLoading.value) return;
    
    isLoadingMore.value = true;
    currentPage++;
    
    try {
      final filter = _buildFilter();

      final result = await AppRepository.instance.getPopularStays(
        limit: itemsPerPage,
        page: currentPage,
        entityType: selectedEntityType.value,
        filter: filter,
        currency: selectedCurrency.value,
      );

      result?.fold(
        (l) {
          Utils.showMessage('Error loading more hotels: ${l.errorMessage}');
          currentPage--; // Revert page increment on error
        },
        (hotelList) {
          hotels.addAll(hotelList);
          filteredHotels.value = hotels;
          
          // Check if there's more data
          hasMoreData.value = hotelList.length >= itemsPerPage;
        },
      );
    } catch (e) {
      Utils.showMessage('Error loading more hotels: ${e.toString()}');
      currentPage--; // Revert page increment on error
    } finally {
      isLoadingMore.value = false;
    }
  }

  Map<String, dynamic> _buildFilter() {
    final searchTypeInfo = <String, String>{};
    
    if (selectedSearchType.value == 'byCity') {
      searchTypeInfo[ApiParams.city] = city.value;
      searchTypeInfo[ApiParams.state] = state.value;
      searchTypeInfo[ApiParams.country] = country.value;
    } else if (selectedSearchType.value == 'byState') {
      searchTypeInfo[ApiParams.state] = state.value;
      searchTypeInfo[ApiParams.country] = country.value;
    } else if (selectedSearchType.value == 'byCountry') {
      searchTypeInfo[ApiParams.country] = country.value;
    }
    
    return {
      ApiParams.searchType: selectedSearchType.value,
      ApiParams.searchTypeInfo: searchTypeInfo,
    };
  }

  Future<void> applyFilters() async {
    await loadHotels(isRefresh: true);
  }

  void onSearch(String query) {
    filterHotels();
  }

  void navigateToSearchResults() {
    if (searchQuery.value.isEmpty) {
      Utils.showMessage(LocaleKeys.pleaseEnterSearchQuery.tr);
      return;
    }
    Get.toNamed(AppRoutes.searchResultsPage, arguments: {
      AppRouteArgs.query: searchQuery.value,
      AppRouteArgs.hotels: filteredHotels,
    });
  }

  void navigateToHotelDetails(HotelModel hotel) {
    // Navigate to hotel details if needed
    Utils.showMessage('${hotel.propertyName ?? 'Hotel'} — ${hotel.propertyAddress?.city ?? ''}');
  }

  void navigateToProfile() {
    Get.toNamed(AppRoutes.profilePage);
  }

  @override
  void onClose() {
    searchController.dispose();
    scrollController.dispose();
    super.onClose();
  }
}
