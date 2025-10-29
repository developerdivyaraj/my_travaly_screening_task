// We will use enums.dart to define the enums which will be used globbaly in the app.

enum ImageType { asset, network, file, svg, lottieAsset }

enum UniversityType { government, private, specialized, other }

enum NotificationImageType { bell, cancel, upload, confirmation }

enum FilterType {
  undefined('undefined'),
  checkbox('checkbox'),
  dateRange('date_range'),
  date('date'),
  createdBySearch('created_by_search'),
  boolean('boolean'),
  radio('radio');

  const FilterType(this.value);

  final String value;
}
