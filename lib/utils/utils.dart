import 'package:my_travaly_screening_task/my_travaly.dart';

/// All app level utility methods are defined here
class Utils {
  Utils._();

  static ToastificationItem? _toast;

  /// Show common snack bar messages
  static Future<void> showMessage(String? message, {Duration? autoCloseDuration}) async {
    if (message.isNullOrEmpty) return;

    try {
      if (_toast != null) {
        toastification.dismiss(_toast!);
      }

      // Displays a new toast message with the specified properties.
      _toast = toastification.show(
        description: Text(message ?? '', style: TextStyle(color: AppThemes().appColor.white)),
        autoCloseDuration: autoCloseDuration ?? const Duration(seconds: 3),
        backgroundColor: AppThemes().appColor.primary,
        borderRadius: BorderRadius.circular(10.r),
        margin: EdgeInsetsDirectional.all(10.w),
        closeButton: ToastCloseButton(showType: CloseButtonShowType.none),
        showIcon: false,
        showProgressBar: false,
        alignment: AlignmentDirectional.topCenter,
        callbacks: ToastificationCallbacks(
          onDismissed: (ToastificationItem item) {
            _toast = null;
          },
        ),
      );
    } catch (e) {
      printWrapped(e.toString());
    }
  }

  /// Get device id for device
  static Future<String> getDeviceId() async {
    var deviceInfo = DeviceInfoPlugin();
    if (Platform.isIOS) {
      var iosDeviceInfo = await deviceInfo.iosInfo;
      return Future.value(iosDeviceInfo.identifierForVendor);
    } else if (Platform.isAndroid) {
      var androidDeviceInfo = await deviceInfo.androidInfo;
      return Future.value(androidDeviceInfo.id);
    } else {
      return '';
    }
  }

  /// Get device type based on platform
  static int getDeviceType() {
    if (kIsWeb) {
      return 0;
    } else if (Platform.isAndroid) {
      return 1;
    } else if (Platform.isIOS) {
      return 2;
    } else {
      return -1;
    }
  }

  /// Get device name based on platform
  static Future<String> getDeviceName() async {
    var deviceInfo = DeviceInfoPlugin();
    if (Platform.isIOS) {
      var iosDeviceInfo = await deviceInfo.iosInfo;
      return Future.value(iosDeviceInfo.utsname.machine);
    } else if (Platform.isAndroid) {
      var androidDeviceInfo = await deviceInfo.androidInfo;
      return Future.value(androidDeviceInfo.model);
    } else {
      return '';
    }
  }

  /// Build deviceRegister payload for deviceRegister API
  static Future<Map<String, dynamic>> buildDeviceRegisterPayload() async {
    final deviceInfo = DeviceInfoPlugin();
    if (Platform.isAndroid) {
      final info = await deviceInfo.androidInfo;
      return {
        'deviceModel': info.model,
        'deviceFingerprint': info.fingerprint,
        'deviceBrand': info.brand,
        'deviceId': info.device,
        'deviceName': info.display,
        'deviceManufacturer': info.manufacturer,
        'deviceProduct': info.product,
        'deviceSerialNumber': info.id,
      };
    } else if (Platform.isIOS) {
      final info = await deviceInfo.iosInfo;
      return {
        'deviceModel': info.utsname.machine,
        'deviceFingerprint': '${info.name}/${info.systemName}/${info.systemVersion}',
        'deviceBrand': 'apple',
        'deviceId': info.identifierForVendor ?? 'unknown',
        'deviceName': info.name,
        'deviceManufacturer': 'apple',
        'deviceProduct': info.model,
        'deviceSerialNumber': 'unknown',
      };
    }
    return {};
  }

  static Future<T?> showSmartModalBottomSheet<T>({
    required BuildContext context,
    required WidgetBuilder builder,
    Color? backgroundColor,
    String? barrierLabel,
    double? elevation,
    ShapeBorder? shape,
    Clip? clipBehavior,
    BoxConstraints? constraints,
    Color? barrierColor,
    bool isScrollControlled = true,
    double scrollControlDisabledMaxHeightRatio = AppConst.defaultScrollControlDisabledMaxHeightRatio,
    bool useRootNavigator = true,
    bool isDismissible = true,
    bool enableDrag = true,
    bool? showDragHandle,
    bool useSafeArea = true,
    RouteSettings? routeSettings,
    AnimationController? transitionAnimationController,
    Offset? anchorPoint,
    AnimationStyle? sheetAnimationStyle,
  }) {
    return showModalBottomSheet<T>(
      context: context,
      builder: builder,
      backgroundColor: backgroundColor,
      barrierLabel: barrierLabel,
      elevation: elevation,
      shape:
          shape ??
          RoundedRectangleBorder(
            borderRadius: BorderRadius.only(topLeft: Radius.circular(6.r), topRight: Radius.circular(6.r)),
          ),
      clipBehavior: clipBehavior,
      constraints: constraints,
      barrierColor: barrierColor,
      isScrollControlled: isScrollControlled,
      useRootNavigator: useRootNavigator,
      isDismissible: isDismissible,
      enableDrag: enableDrag,
      showDragHandle: showDragHandle,
      useSafeArea: useSafeArea,
      routeSettings: routeSettings,
      transitionAnimationController: transitionAnimationController,
      anchorPoint: anchorPoint,
      sheetAnimationStyle: sheetAnimationStyle,
    );
  }

  static void showSmartDialog({
    String? title,
    String? content,
    String? cancelButtonText,
    String? okButtonText,
    Function()? onCancelPressed,
    Function()? onOkPressed,
  }) {
    final context = NavigatorKey.navigatorKey.currentContext!;
    final theme = AppTheme.of(context).smartDialogStyle;

    showDialog(
      context: context,
      builder: (_) {
        return Dialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.r)),
          insetPadding: EdgeInsets.symmetric(horizontal: 16.w),
          backgroundColor: theme.backgroundColor,
          child: SmartColumn(
            width: Get.width,
            padding: EdgeInsets.all(26.w),
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              SmartText(title ?? '', style: theme.titleStyle, textAlign: TextAlign.center),
              SizedBox(height: 8.h),
              SmartText(content ?? '', style: theme.subTitleStyle, textAlign: TextAlign.center),
              SizedBox(height: 24.h),
              SmartRow(
                children: [
                  if (onCancelPressed != null) ...[
                    Expanded(
                      child: SmartButton(
                        onTap: () => onCancelPressed(),
                        title: cancelButtonText ?? LocaleKeys.cancel.tr,
                        activeBackgroundColor: Colors.transparent,
                        titleStyle: theme.cancelTitleStyle,
                        borderColor: theme.primaryColor,
                      ),
                    ),
                  ],
                  if (onCancelPressed != null && onOkPressed != null) SizedBox(width: 8.w),
                  if (onOkPressed != null) ...[
                    Expanded(
                      child: SmartButton(
                        onTap: () => onOkPressed(),
                        title: okButtonText ?? LocaleKeys.logout.tr,
                        width: 148.w,
                        activeBackgroundColor: theme.logoutButtonColor,
                      ),
                    ),
                  ],
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  /// [showOsDefaultDialog] is used to show a dialog with the default OS style.
  /// like in iOS it will show an alert dialog and in Android it will show a material dialog.
  static void showOsDefaultDialog(
    String title,
    String message, {
    bool isDismissible = false,
    String? textConfirm,
    Future<bool> Function()? onWillPop,
    VoidCallback? onConfirm,
    Color? confirmTextColor,
  }) {
    Get.defaultDialog(
      title: title,
      middleText: message,
      barrierDismissible: isDismissible,
      textConfirm: textConfirm,
      onWillPop: onWillPop,
      onConfirm: onConfirm,
      confirmTextColor: confirmTextColor,
    );
  }

  static void showCountryPickerModel({
    required BuildContext context,
    required CountryPickerStyle countryPickerStyle,
    required Function(Country) onSelect,
    bool showPhoneCode = false,
    List<String>? countryFilter,
  }) {
    showCountryPicker(
      context: context,
      showPhoneCode: showPhoneCode,
      useRootNavigator: true,
      countryFilter: countryFilter,
      countryListTheme: CountryListThemeData(
        flagSize: 25.w,
        backgroundColor: countryPickerStyle.backgroundColor,
        bottomSheetHeight: (context.height * 0.8).h,
        borderRadius: BorderRadius.only(topLeft: Radius.circular(10.r), topRight: Radius.circular(10.r)),
        inputDecoration: InputDecoration(
          labelText: LocaleKeys.search.tr,
          hintText: LocaleKeys.startTypingToSearch.tr,
          prefixIcon: const Icon(Icons.search),
          border: OutlineInputBorder(borderSide: BorderSide(color: countryPickerStyle.searchBorderColor)),
        ),
      ),
      onSelect: onSelect,
    );
  }

  /// Hide keyboard
  static void hideKeyboard() {
    FocusManager.instance.primaryFocus?.unfocus();
  }

  /// Copy content to clipboard
  static Future<void> copyToClipboard(String text) async {
    await Clipboard.setData(ClipboardData(text: text));
    showMessage(LocaleKeys.copiedToClipboard.tr);
  }

  /// Returns the current timestamp as a string (useful for IDs or logs)
  static DateTime getCurrentDateTime() {
    return DateTime.now();
  }

  /// Open external URL in browser or app
  static Future<void> openUrl(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    } else {
      showMessage(LocaleKeys.couldNotLaunchURL.tr);
    }
  }

  /// Converts number into a readable format like 1.2K or 3.4M
  static String formatCompactNumber(num number) {
    return NumberFormat.compact().format(number);
  }

  // Show common dialog box
  static void showDoubleActionDialog({
    String? title,
    String? content,
    String? cancelButtonText,
    String? okButtonText,
    VoidCallback? onOkPressed,
    VoidCallback? onCancelPressed,
  }) {
    showDialog(
      context: NavigatorKey.navigatorKey.currentContext!,
      builder: (context) {
        final theme = AppTheme.of(context);
        final colors = theme.colors;
        final style = theme.showDoubleActionDialogStyle;

        return Dialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.r)),
          insetPadding: EdgeInsets.symmetric(horizontal: 20.w),
          backgroundColor: colors.white,
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16.r),
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  colors.colorEFF7FF,
                  colors.white,
                ],
              ),
              boxShadow: [
                BoxShadow(color: Colors.black.withValues(alpha: 0.06), blurRadius: 16, offset: const Offset(0, 8)),
              ],
            ),
            padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 20.h),
            child: SmartColumn(
              width: Get.width,
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                if (title != null) SmartText(title, style: style.titleStyle),
                if (title != null && content != null) SizedBox(height: 8.h),
                if (content != null) SmartText(content, style: style.contentStyle),
                SizedBox(height: 20.h),
                SmartRow(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    if (cancelButtonText != null) ...[
                      SmartButton.white(
                        onTap: () {
                          Get.back();
                          onCancelPressed?.call();
                        },
                        title: cancelButtonText,
                        titleStyle: style.okButtonStyle,
                        borderColor: colors.primary,
                      ),
                      SizedBox(width: 12.w),
                    ],
                    if (okButtonText != null)
                      SmartButton(
                        onTap: () {
                          Get.back();
                          onOkPressed?.call();
                        },
                        title: okButtonText,
                        activeBackgroundColor: colors.primary,
                        titleStyle: style.okButtonStyle.copyWith(color: colors.white),
                      ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  static Widget profileAvatar(Function() onTap, {double size = 24, double padding = 3, bool isChat = false}) {
    String name = StorageManager.instance.getUserDetails()?.user?.name?.toUpperCase() ?? '';
    String firstLetter = name.isNotEmpty ? name[0].toUpperCase() : "?";

    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: size,
        width: size,
        margin: EdgeInsets.only(right: space_16.w),
        padding: EdgeInsets.only(top: isChat ? 1.h : padding.h, left: 1.w),
        alignment: Alignment.center,
        decoration: BoxDecoration(shape: BoxShape.circle, color: AppTheme.of(Get.context!).profileStyle.primaryColor),
        child: Center(
          child: SmartText(
            firstLetter,
            style: isChat
                ? AppTheme.of(Get.context!).profileStyle.nameStyle.copyWith(fontSize: font_14)
                : AppTheme.of(Get.context!).profileStyle.nameStyle,
          ),
        ),
      ),
    );
  }

  /// Reactive profile avatar widget that automatically updates when user data changes
  static Widget reactiveProfileAvatar(Function() onTap, {double size = 24, double padding = 3, bool isChat = false}) {
    return GetX<AppController>(
      builder: (appController) {
        String name = appController.userName.value.toUpperCase();
        String firstLetter = name.isNotEmpty ? name[0].toUpperCase() : "?";

        return GestureDetector(
          onTap: onTap,
          child: Container(
            height: size,
            width: size,
            margin: EdgeInsets.only(right: space_16.w),
            padding: EdgeInsets.only(top: isChat ? 1.h : padding.h, left: 1.w),
            alignment: Alignment.center,
            decoration: BoxDecoration(shape: BoxShape.circle, color: AppTheme.of(Get.context!).profileStyle.primaryColor),
            child: Center(
              child: SmartText(
                firstLetter,
                style: isChat
                    ? AppTheme.of(Get.context!).profileStyle.nameStyle.copyWith(fontSize: font_14)
                    : AppTheme.of(Get.context!).profileStyle.nameStyle,
              ),
            ),
          ),
        );
      },
    );
  }

  static Color randomColor() {
    final Random rnd = Random();
    return Color.fromARGB(0xFF, rnd.nextInt(256), rnd.nextInt(256), rnd.nextInt(256));
  }

  static String formatDate(String isoDateString) {
    // Parse ISO string into DateTime (UTC)
    DateTime dateTime = DateTime.parse(isoDateString).toLocal();

    // Format into "MMMM dd, yyyy | hh:mm a"
    String formattedDate = DateFormat("MMM dd, yyyy | hh:mm a").format(dateTime);

    return formattedDate;
  }
}
