import 'package:my_travaly_screening_task/my_travaly.dart';

class SplashController extends GetxController {
  @override
  void onInit() {
    navigateToNextScreen();
    super.onInit();
  }

  Future<void> navigateToNextScreen() async {
    await Future.delayed(const Duration(seconds: 2));
    UserResponse? userResponse = StorageManager.instance.getUserDetails();
    if (userResponse != null) {
      Get.offAllNamed(AppRoutes.homePage);
      return;
    }
    Get.offAllNamed(AppRoutes.loginPage);
  }
}
