import 'package:my_travaly_screening_task/my_travaly.dart';

class SplashBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(SplashController());
  }
}