import 'package:my_travaly_screening_task/my_travaly.dart';

class SmartImagePickDialogSheet extends StatelessWidget {
  final Function(ImageSource) onTapSource;

  const SmartImagePickDialogSheet({super.key, required this.onTapSource});

  @override
  Widget build(BuildContext context) {
    final ProductMenuBottomSheetStyle style = AppTheme.of(context).productMenuBottomSheetStyle;

    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 300),
      transitionBuilder: (Widget child, Animation<double> animation) {
        return SlideTransition(
          position: Tween<Offset>(
            begin: const Offset(0.0, 1.0),
            end: Offset.zero,
          ).animate(CurvedAnimation(parent: animation, curve: Curves.easeOut)),
          child: child,
        );
      },
      child: Stack(
        children: [
          SmartColumn(
            key: const ValueKey<String>('image_picker_dialog'),
            isSafeArea: false,
            padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 24.h),
            decoration: BoxDecoration(
              color: style.backgroundColor,
              borderRadius: BorderRadius.only(topLeft: Radius.circular(20.r), topRight: Radius.circular(20.r)),
              boxShadow: [BoxShadow(color: style.primaryColor.withValues(alpha: 0.1), blurRadius: 12.r, offset: const Offset(0, -5))],
            ),
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              SmartText(LocaleKeys.chooseOption.tr, style: style.totalAmountStyle),
              SizedBox(height: 24.h),
              SmartRow(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _buildOptionCard(
                    context,
                    icon: AppImages.icCamera,
                    label: LocaleKeys.camera.tr,
                    onTap: () {
                      Get.back();
                      onTapSource(ImageSource.camera);
                    },
                  ),
                  _buildOptionCard(
                    context,
                    icon: AppImages.icGallery,
                    label: LocaleKeys.gallery.tr,
                    onTap: () {
                      Get.back();
                      onTapSource(ImageSource.gallery);
                    },
                  ),
                ],
              ),
              SizedBox(height: 16.h),
            ],
          ),
          Positioned(right: 16.w, top: 16.h, child: SmartImage(path: AppImages.icCross, width: 24.w, height: 24.w, onTap: Get.back)),
        ],
      ),
    );
  }

  Widget _buildOptionCard(BuildContext context, {required String icon, required String label, VoidCallback? onTap}) {
    final style = AppTheme.of(context).productMenuBottomSheetStyle;

    return GestureDetector(
      child: SmartColumn(
        onTap: onTap,
        width: 100.w,
        height: 100.w,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20.r),
          gradient: LinearGradient(
            colors: [style.primaryColor.withValues(alpha: 0.15), style.primaryColor.withValues(alpha: 0.3)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          boxShadow: [BoxShadow(color: style.primaryColor.withValues(alpha: 0.12), blurRadius: 8, offset: Offset(0, 3))],
        ),
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: EdgeInsets.all(10.w),
            decoration: BoxDecoration(shape: BoxShape.circle, color: style.backgroundColor.withValues(alpha: 0.8)),
            child: SmartImage(path: icon, width: 28.w, height: 28.w),
          ),
          SizedBox(height: 10.h),
          SmartText(label, textAlign: TextAlign.center, style: style.moreDetailsStyle),
        ],
      ),
    );
  }
}
