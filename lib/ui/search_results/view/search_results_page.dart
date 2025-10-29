import 'package:my_travaly_screening_task/my_travaly.dart';

class SearchResultsPage extends GetView<SearchResultsController> {
  const SearchResultsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final style = AppTheme.of(context).searchResultsStyle;
    return Scaffold(
      appBar: SmartAppBar(title: LocaleKeys.searchResults.tr),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: SmartCircularProgressIndicator());
        }

        if (controller.hotels.isEmpty) {
          return NoDataFoundWidget(text: LocaleKeys.noResultsFound.tr, subText: LocaleKeys.tryDifferentSearch.tr);
        }

        return SmartSingleChildScrollView(
          child: SmartColumn(
            children: [
              Padding(
                padding: EdgeInsets.all(size_16.w),
                child: SmartText('${LocaleKeys.resultsFor.tr}: ${controller.searchQuery.value}', style: style.headerTextStyle),
              ),
              Expanded(
                child: NotificationListener<ScrollNotification>(
                  onNotification: (scrollInfo) {
                    if (scrollInfo.metrics.pixels >= scrollInfo.metrics.maxScrollExtent - 100 &&
                        controller.hasMoreData.value &&
                        !controller.isLoadingMore.value) {
                      controller.loadMoreHotels();
                    }
                    return false;
                  },
                  child: RefreshIndicator(
                    onRefresh: () => controller.refreshHotels(),
                    child: ListView.builder(
                      itemCount: controller.hotels.length,
                      itemBuilder: (context, index) {
                        if (index == controller.hotels.length - 1 && controller.hasMoreData.value) {
                          return SmartColumn(
                            children: [
                              _buildHotelCard(controller.hotels[index]),
                              if (controller.isLoadingMore.value)
                                const Padding(padding: EdgeInsets.all(16.0), child: SmartCircularProgressIndicator()),
                            ],
                          );
                        }
                        return _buildHotelCard(controller.hotels[index]);
                      },
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      }),
    );
  }

  Widget _buildHotelCard(HotelModel hotel) {
    final style = AppTheme.of(Get.context!).searchResultsStyle;
    return Card(
      margin: EdgeInsets.symmetric(horizontal: size_16.w, vertical: size_8.h),
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(radius_12)),
      child: InkWell(
        onTap: () => controller.onHotelTap(hotel),
        borderRadius: BorderRadius.circular(radius_12),
        child: Padding(
          padding: EdgeInsets.all(size_12.w),
          child: SmartRow(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Hotel Image
              ClipRRect(
                borderRadius: BorderRadius.circular(radius_8),
                child: SmartImage(
                  path: hotel.image ?? '',
                  width: size_120.w,
                  height: size_120.h,
                  fit: BoxFit.cover,
                  imageBorderRadius: BorderRadius.circular(radius_8),
                ),
              ),
              SizedBox(width: size_12.w),

              // Hotel Info
              Expanded(
                child: SmartColumn(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    SmartText(hotel.name ?? LocaleKeys.hotel.tr, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold), maxLines: 2, overflow: TextOverflow.ellipsis),
                    SizedBox(height: size_4.h),
                    SmartText(hotel.city ?? '', style: style.cityTextStyle),
                    SizedBox(height: size_4.h),
                    if (hotel.address != null && hotel.address!.isNotEmpty)
                      SmartText(
                        hotel.address!,
                        style: style.addressTextStyle,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    SizedBox(height: size_8.h),
                    SmartRow(
                      children: [
                        Icon(Icons.star, color: style.starIconColor, size: 16.w),
                        SizedBox(width: size_4.w),
                        SmartText(
                          hotel.rating?.toStringAsFixed(1) ?? '0.0',
                          style: style.ratingTextStyle,
                        ),
                      ],
                    ),
                    SizedBox(height: size_8.h),
                    SmartText('\$${hotel.price?.toStringAsFixed(0) ?? '0'}${LocaleKeys.perNight.tr}', style: style.priceTextStyle),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
