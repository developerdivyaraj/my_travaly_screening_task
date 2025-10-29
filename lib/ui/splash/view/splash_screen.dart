import 'package:my_travaly_screening_task/my_travaly.dart';

class SplashPage extends GetView<SplashController> {
  const SplashPage({super.key});

  @override
  Widget build(BuildContext context) {
    final style = AppTheme.of(context).authModuleStyle;
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: style.splashGradientColors,
          ),
        ),
        child: Center(
          child: SmartColumn(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // App Logo with animation
              TweenAnimationBuilder<double>(
                duration: const Duration(milliseconds: 800),
                tween: Tween(begin: 0.0, end: 1.0),
                builder: (context, value, child) {
                  return Transform.scale(
                    scale: value,
                    child: Opacity(
                      opacity: value,
                      child: Container(
                        width: size_150.w,
                        height: size_150.h,
                        decoration: BoxDecoration(
                          color: style.splashCircleBgColor,
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: style.splashShadowColor,
                              blurRadius: 30,
                              spreadRadius: 5,
                            ),
                          ],
                        ),
                        child: SmartImage(
                          padding: EdgeInsets.all(size_25.w),
                          path: AppImages.icAppLogo,
                          fit: BoxFit.contain,
                        ),
                      ),
                    ),
                  );
                },
              ),
              SizedBox(height: size_30.h),
              // App Name
              SmartText(
                LocaleKeys.myTravely.tr,
                style: style.splashTitleTextStyle,
              ),
              SizedBox(height: size_8.h),
              SmartText(
                LocaleKeys.discoverAmazingHotels.tr,
                style: style.splashSubtitleTextStyle,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
