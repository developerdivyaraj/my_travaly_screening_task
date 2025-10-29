import 'package:my_travaly_screening_task/my_travaly.dart';

class AppController extends GetMaterialController {
  static AppController get instance => Get.find();
  final AppThemes appThemes = AppThemes();

  Rx<ThemeData> themeData = ThemeData.light().obs; // Temporary default theme
  Rx<Locale> appLocale = const Locale('en').obs;
  final List<Locale> supportedLocales = const [Locale('en'), Locale('ar')];

  var isShowLoading = false.obs;
  
  // Reactive user data for profile avatars
  final RxString userName = ''.obs;
  final RxString userEmail = ''.obs;

  /// Show-hide top level loading
  void showLoading(bool value) {
    isShowLoading.value = value;
  }

  @override
  void onInit() {
    super.onInit();
    _loadAppLocale();
    _loadAppTheme();
    _loadUserData();
  }

  // Load and set locale on startup
  Future<void> _loadAppLocale() async {
    final code = StorageManager.instance.getUserLanguage();
    if (code != null) {
      appLocale.value = supportedLocales.firstWhere((loc) => loc.languageCode == code, orElse: () => const Locale('en', 'US'));
    } else {
      appLocale.value = Get.deviceLocale ?? const Locale('ar', 'SA');
    }

    Get.updateLocale(appLocale.value);
  }

  // Change language
  void changeLocale(Locale locale) {
    appLocale.value = locale;
    Get.updateLocale(locale);
    StorageManager.instance.saveUserLanguage(locale.languageCode);
  }

  // Load the saved theme from storage
  Future<void> _loadAppTheme() async {
    final String theme = StorageManager.instance.getTheme();
    debugPrint("theme $theme");

    if (theme == AppConst.themeDark) {
      themeData.value = appThemes.dark();
    } else if (theme == AppConst.themeLight) {
      themeData.value = appThemes.light();
    } else if (theme == AppConst.themeSystem) {
      bool systemTheme = StorageManager.instance.getSystemTheme();
      //TODO: Need to change based on system theme
      if (systemTheme) {
        await setThemeDataDark();
      } else {
        await setThemeDataLight();
      }
    }
  }

  // Handle theme change
  void onChangeTheme(String theme) async {
    if (theme == AppConst.themeDark) {
      await setThemeDataDark();
    } else if (theme == AppConst.themeLight) {
      await setThemeDataLight();
    } else if (theme == AppConst.themeSystem) {
      bool systemTheme = StorageManager.instance.getSystemTheme();
      //TODO: Need to change based on system theme
      if (systemTheme) {
        await setThemeDataDark();
      } else {
        await setThemeDataLight();
      }
    }
  }

  // Set Dark theme
  Future<void> setThemeDataDark() async {
    themeData.value = appThemes.dark();
    StorageManager.instance.setTheme(AppConst.themeDark);
  }

  // Set Light theme
  Future<void> setThemeDataLight() async {
    themeData.value = appThemes.light();
    StorageManager.instance.setTheme(AppConst.themeLight);
  }

  // Method to check connectivity result (as per your original code)
  void checkConnectivityResult(dynamic result) {
    // Add your connectivity handling logic here
    // TODO:
  }

  /// Chnage local toggle
  Future<void> changeLocalToggle() async {
    String code = StorageManager.instance.getUserLanguage() ?? 'en';
    Locale locale;
    if (code == 'en') {
      locale = const Locale('ar', 'SA');
      StorageManager.instance.saveUserLanguage('ar');
    } else {
      locale = const Locale('en', 'US');
      StorageManager.instance.saveUserLanguage('en');
    }
    changeLocale(locale);
  }

  // Load user data from storage
  void _loadUserData() {
    final userDetails = StorageManager.instance.getUserDetails();
    if (userDetails?.user != null) {
      userName.value = userDetails!.user!.name ?? '';
      userEmail.value = userDetails.user!.email ?? '';
    }
  }

  /// Refresh user data when profile is updated
  void refreshUserData() {
    _loadUserData();
  }
}
