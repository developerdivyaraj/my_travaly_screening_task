import 'package:my_travaly_screening_task/my_travaly.dart';

class SearchResultsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => SearchResultsController());
  }
}

