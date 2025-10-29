import 'package:my_travaly_screening_task/my_travaly.dart';

class HomePage extends GetView<HomeController> {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final style = AppTheme.of(context).homePageStyle;
    return Scaffold(
      appBar: SmartAppBar(
        title: LocaleKeys.myTravely.tr,
        subtitle: LocaleKeys.discoverAmazingHotels.tr,
        isBack: false,
        showGradient: true,
        showNotificationBadge: true,
        showProfileAvatar: true,
        onNotification: () {},
        onProfile: () => controller.navigateToProfile(),
      ),
      body: SmartColumn(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Search Bar
          Padding(
            padding: EdgeInsets.all(size_16.w),
            child: Container(
              decoration: BoxDecoration(
                color: style.whiteColor,
                borderRadius: BorderRadius.circular(radius_50),
                boxShadow: [
                  BoxShadow(
                    color: style.backColor.withValues(alpha: 0.05),
                    blurRadius: 10,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: SmartTextField(
                controller: controller.searchController,
                hintText: LocaleKeys.searchHintWhereStay.tr,
                prefixIcon: Icon(
                  Icons.search,
                  color: style.searchIconColor,
                ),
                borderRadius: BorderRadius.circular(radius_50),
                readOnly: false,
                onFieldSubmitted: (value) {
                  if (value.isNotEmpty) {
                    controller.navigateToSearchResults();
                  }
                },
                textInputAction: TextInputAction.search,
                contentPadding: EdgeInsets.symmetric(
                  horizontal: size_20.w,
                  vertical: size_16.h,
                ),
              ),
            ),
          ),

          // Filter & Sort Section
          SmartRow(
            padding: EdgeInsets.symmetric(horizontal: size_16.w),
            children: [
              Expanded(
                child: Obx(() => _buildFilterDropdown(
                  context: context,
                  label: LocaleKeys.type.tr,
                  value: controller.selectedEntityType.value,
                  items: controller.entityTypes,
                  onChanged: (value) {
                    controller.selectedEntityType.value = value!;
                    controller.applyFilters();
                  },
                )),
              ),
              SizedBox(width: size_8.w),
              Expanded(
                child: Obx(() => _buildFilterDropdown(
                  context: context,
                  label: LocaleKeys.searchBy.tr,
                  value: controller.selectedSearchType.value,
                  items: controller.searchTypes,
                  onChanged: (value) {
                    controller.selectedSearchType.value = value!;
                    controller.applyFilters();
                  },
                )),
              ),
              SizedBox(width: size_8.w),
              Expanded(
                child: Obx(() => _buildFilterDropdown(
                  context: context,
                  label: LocaleKeys.currency.tr,
                  value: controller.selectedCurrency.value,
                  items: controller.currencies.isEmpty
                      ? ['INR', 'USD', 'EUR']
                      : controller.currencies.map((c) => c.currencyCode).toList(),
                  onChanged: (value) {
                    controller.selectedCurrency.value = value!;
                    controller.applyFilters();
                  },
                )),
              ),
            ],
          ),
          SizedBox(height: size_8.h),

          // Location Info
          Obx(() => Padding(
            padding: EdgeInsets.symmetric(horizontal: size_16.w),
            child: Container(
              padding: EdgeInsets.all(size_8.w),
              decoration: BoxDecoration(
                color: style.locationBgColor,
                borderRadius: BorderRadius.circular(radius_8),
              ),
              child: SmartText(
                '${LocaleKeys.locationLabel.tr}: ${controller.city.value}, ${controller.state.value}, ${controller.country.value}',
                style: style.locationTextStyle,
              ),
            ),
          )),
          SizedBox(height: size_8.h),

          // Hotel List
          Expanded(
            child: Obx(() {
              if (controller.isLoading.value) {
                return const Center(child: SmartCircularProgressIndicator());
              }

              if (controller.filteredHotels.isEmpty) {
                return NoDataFoundWidget(
                  text: LocaleKeys.noHotelsFound.tr,
                  subText: controller.searchQuery.value.isEmpty
                      ? LocaleKeys.trySearchingForHotels.tr
                      : LocaleKeys.noHotelsMatchYourSearch.tr,
                );
              }

              return SmartColumn(
                children: [
                  Expanded(
                    child: ListView.builder(
                      controller: controller.scrollController,
                      physics: const ClampingScrollPhysics(),
                      padding: EdgeInsets.symmetric(horizontal: size_16.w),
                      itemCount: controller.filteredHotels.length,
                      itemBuilder: (context, index) {
                        final hotel = controller.filteredHotels[index];
                        return _buildHotelCard(context, hotel);
                      },
                    ),
                  ),
                  // Show loading indicator at bottom when loading more
                  Obx(() {
                    if (controller.isLoadingMore.value) {
                      return Padding(
                        padding: EdgeInsets.all(size_16.w),
                        child: const Center(child: SmartCircularProgressIndicator()),
                      );
                    }
                    return const SizedBox.shrink();
                  }),
                ],
              );
            }),
          ),
        ],
      ),
    );
  }

  Widget _buildHotelCard(BuildContext context, HotelModel hotel) {
    final style = AppTheme.of(context).homePageStyle;
    return Card(
      margin: EdgeInsets.only(bottom: size_16.h),
      elevation: 4,
      shadowColor: style.cardShadowColor,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(radius_12)),
      child: InkWell(
        onTap: () => controller.navigateToHotelDetails(hotel),
        borderRadius: BorderRadius.circular(radius_12),
        child: SmartRow(
          padding: EdgeInsets.all(size_12.w),
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Hotel Image with Hero animation
             Hero(
               tag: 'hotel_${hotel.id}',
               child: ClipRRect(
                 borderRadius: BorderRadius.circular(radius_8),
                 child: SmartImage(
                   path: hotel.image ?? '',
                   width: size_100.w,
                   height: size_100.h,
                   fit: BoxFit.cover,
                   imageBorderRadius: BorderRadius.circular(radius_8),
                 ),
               ),
             ),
            SizedBox(width: size_12.w),

            // Hotel Info
            Expanded(
              child: SmartColumn(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  SmartText(
                    hotel.name ?? LocaleKeys.hotel.tr,
                    style: style.hotelNameStyle,
                  ),
                  SizedBox(height: size_4.h),
                  SmartRow(
                    children: [
                      Icon(Icons.location_on, size: 14.w, color: style.locationIconColor),
                      SizedBox(width: size_4.w),
                      SmartText(
                        hotel.city ?? '',
                        style: TextStyle(fontSize: 14, color: style.locationTextColor),
                      ),
                    ],
                  ),
                  SizedBox(height: size_4.h),
                  SmartRow(
                    children: [
                      SmartRow(
                        padding: EdgeInsets.symmetric(horizontal: size_6.w, vertical: size_2.h),
                        decoration: BoxDecoration(
                          color: style.ratingBgColor,
                          borderRadius: BorderRadius.circular(radius_4),
                        ),
                        mainAxisSize: MainAxisSize.min,
                        children: [
                            Icon(Icons.star, color: style.ratingIconColor, size: 14.w),
                          SizedBox(width: size_2.w),
                          SmartText(
                            hotel.rating?.toStringAsFixed(1) ?? '0.0',
                            style: style.ratingTextStyle,
                          ),
                        ],
                      ),
                      SizedBox(width: size_8.w),
                      SmartText(
                        hotel.state ?? '',
                        style: style.stateTextStyle,
                      ),
                    ],
                  ),
                  SizedBox(height: size_8.h),
                  SmartRow(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      SmartColumn(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SmartText(
                            LocaleKeys.from.tr,
                            style: style.fromLabelStyle,
                          ),
                          SmartText(
                            '${hotel.staticPrice?.displayAmount ?? '${hotel.staticPrice?.currencySymbol ?? '\$'}${hotel.price?.toStringAsFixed(0) ?? '0'}'}${LocaleKeys.perNight.tr}',
                            style: style.priceTextStyle,
                          ),
                        ],
                      ),
                      Container(
                        padding: EdgeInsets.symmetric(horizontal: size_8.w, vertical: size_4.h),
                        decoration: BoxDecoration(
                          color: style.arrowBgColor,
                          borderRadius: BorderRadius.circular(radius_8),
                        ),
                        child: Icon(Icons.arrow_forward_ios, size: 14.w, color: style.arrowIconColor),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFilterDropdown({
    required BuildContext context,
    required String label,
    required String value,
    required List<String> items,
    required Function(String?) onChanged,
  }) {
    final style = AppTheme.of(context).homePageStyle;
    return Container(
      padding: EdgeInsets.symmetric(horizontal: size_8.w),
      decoration: BoxDecoration(
        color: style.filterBgColor,
        borderRadius: BorderRadius.circular(radius_8),
        border: Border.all(color: style.filterBorderColor),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: value,
          isExpanded: true,
          icon: Icon(Icons.arrow_drop_down, color: style.filterIconColor),
          items: items.map((String item) {
            final displayName = _getDisplayName(item);
            return DropdownMenuItem<String>(
              value: item,
              child: SmartText(
                displayName,
                style: style.filterTextStyle,
              ),
            );
          }).toList(),
          onChanged: onChanged,
        ),
      ),
    );
  }

  String _getDisplayName(String value) {
    // Convert API values to user-friendly display names
    switch (value) {
      case 'byCity':
        return LocaleKeys.byCity.tr;
      case 'byState':
        return LocaleKeys.byState.tr;
      case 'byCountry':
        return LocaleKeys.byCountry.tr;
      case 'byRandom':
        return LocaleKeys.byRandom.tr;
      case 'hotel':
        return LocaleKeys.hotel.tr;
      case 'resort':
        return LocaleKeys.resort.tr;
      case 'Home Stay':
        return LocaleKeys.homeStay.tr;
      case 'Camp_sites/tent':
        return LocaleKeys.campSitesTent.tr;
      default:
        return value;
    }
  }
}

