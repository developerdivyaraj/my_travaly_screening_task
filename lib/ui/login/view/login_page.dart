import 'package:my_travaly_screening_task/my_travaly.dart';

class LoginPage extends GetView<LoginController> {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    final style = AppTheme.of(context).authModuleStyle;
    return Scaffold(
      body: Container(
        height: Get.height,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [style.gradientStartColor,style.gradientEndColor],
          ),
        ),
        child: SafeArea(
          child: SmartSingleChildScrollView(
            child: SmartColumn(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SizedBox(height: size_60.h),

                // App Logo
                TweenAnimationBuilder<double>(
                  duration: const Duration(milliseconds: 800),
                  tween: Tween(begin: 0.0, end: 1.0),
                  builder: (context, value, child) {
                    return Transform.scale(
                      scale: value,
                      child: Opacity(
                        opacity: value,
                        child: Container(
                          width: size_120.w,
                          height: size_120.h,
                          decoration: BoxDecoration(
                            color: style.loginLogoBgColor,
                            shape: BoxShape.circle,
                            boxShadow: [BoxShadow(color: style.loginLogoShadowColor, blurRadius: 20, spreadRadius: 5)],
                          ),
                          child: SmartImage(padding: EdgeInsets.all(size_25.w), path: AppImages.icAppLogo, fit: BoxFit.contain),
                        ),
                      ),
                    );
                  },
                ),

                SizedBox(height: size_20.h),

                // Welcome Text
                SmartText(LocaleKeys.welcomeBack.tr, style: style.welcomeTitleTextStyle.copyWith(fontSize: size_32.sp)),

                SizedBox(height: size_8.h),

                SmartText(
                  LocaleKeys.signInToContinueTravely.tr,
                  style: style.loginSubtitleTextStyle,
                ),

                SizedBox(height: size_40.h),

                SmartButton(
                  onTap: () {
                    controller.signInWithGoogle();
                  },
                  title: LocaleKeys.loginWithGoogle.tr,
                  prefixImage: AppImages.icGoogle,
                  margin: EdgeInsetsDirectional.symmetric(horizontal: size_24.w),
                  activeBackgroundColor: style.loginButtonBgColor,
                ),

                SizedBox(height: size_40.h),

                // Terms and Privacy
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: size_40.w),
                  child: SmartText(
                    LocaleKeys.termsAndPrivacyDisclaimer.tr,
                    style: style.loginTermsTextStyle,
                    textAlign: TextAlign.center,
                  ),
                ),

                SizedBox(height: size_40.h),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
