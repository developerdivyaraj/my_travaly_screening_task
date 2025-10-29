import 'package:my_travaly_screening_task/my_travaly.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Configure Firebase feature flags
  // FirebaseFeatureFlags.enableAnalytics = false;
  // FirebaseFeatureFlags.enableCrashlytics = false;
  // FirebaseFeatureFlags.enableFCM = true;

  // Initialize notifications
  // await NotificationHandler.initialize();

  // Setup message listeners
  // NotificationHandler.setupMessageListeners();

  // Initialize storage
  await GetStorage.init();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
    return ScreenUtilInit(
      designSize: AppConst.designSize,
      builder: (context, child) {
        Get.put(AppController());
        return MediaQuery.withNoTextScaling(
          /// Here we are using ToastNotificationWrapper to show toast messages and wrapped our MaterialApp
          /// with it to display toast messages without context
          child: ToastificationWrapper(
            child: GetMaterialApp(
              debugShowCheckedModeBanner: false,
              enableLog: true,
              title: AppConst.appName,
              theme: AppController.instance.themeData.value,
              builder: (context, widget) => getMainAppViewBuilder(context, widget),
              onGenerateRoute: AppRoutes.generateRoute,
              initialRoute: AppRoutes.initialRoute,
              navigatorKey: NavigatorKey.navigatorKey,
              translationsKeys: AppTranslation.translations,
              fallbackLocale: const Locale('en'),
              locale: AppController.instance.appLocale.value,
              supportedLocales: AppController.instance.supportedLocales,
              localizationsDelegates: const [
                GlobalMaterialLocalizations.delegate,
                GlobalWidgetsLocalizations.delegate,
                GlobalCupertinoLocalizations.delegate,
              ],
            ),
          ),
        );
      },
    );
  }

  /// Create main app view builder
  Widget getMainAppViewBuilder(BuildContext context, Widget? widget) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(statusBarIconBrightness: Brightness.dark, statusBarBrightness: Brightness.light),
      child: Stack(
        children: [
          Obx(() {
            return PopScope(
              canPop: AppController.instance.isShowLoading.isFalse,
              child: IgnorePointer(
                ignoring: AppController.instance.isShowLoading.isTrue,
                child: Stack(
                  children: [
                    if (widget != null) widget,
                    buildDateBannerTag(),
                    if (AppController.instance.isShowLoading.isTrue) // Top level loading ( used while api calls)
                      ColoredBox(
                        color: Colors.black.withValues(alpha: 0.5),
                        child: const Center(child: SmartCircularProgressIndicator()),
                      ),
                  ],
                ),
              ),
            );
          }),
        ],
      ),
    );
  }

  /// Build date banner tag on top right corner
  Align buildDateBannerTag() {
    return Align(
      alignment: AlignmentDirectional.topEnd,
      child: Container(
        padding: EdgeInsetsDirectional.only(top: height_50, end: width_50),
        child: const Banner(message: "07 Oct 2025", location: BannerLocation.bottomStart),
      ),
    );
  }
}
