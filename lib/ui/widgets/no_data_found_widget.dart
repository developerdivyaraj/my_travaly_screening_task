import 'package:my_travaly_screening_task/my_travaly.dart';

class NoDataFoundWidget extends StatelessWidget {
  final String? text;
  final String? subText;
  final String? imagePath;
  final TextStyle? textStyle;
  final TextStyle? subTextStyle;
  final double? imageWidth;
  final double? imageHeight;
  final VoidCallback? onRetry;
  final String? retryText;
  final bool isImageShow;

  const NoDataFoundWidget({
    super.key,
    this.text,
    this.subText,
    this.imagePath,
    this.textStyle,
    this.subTextStyle,
    this.imageWidth,
    this.imageHeight,
    this.onRetry,
    this.retryText,
    this.isImageShow = true,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SmartColumn(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          if(isImageShow)...[
            SmartImage(path: imagePath ?? AppImages.icAppLogo, width: imageWidth ?? 130.w, height: imageHeight ?? 130.w, fit: BoxFit.contain),
            SizedBox(height: 16.h),
          ],
          SmartText(text ?? LocaleKeys.noDataFound.tr, style: textStyle, textAlign: TextAlign.center),
          if (subText != null) ...[SizedBox(height: 8.h), SmartText(subText!, style: subTextStyle)],
          if (onRetry != null) ...[
            SizedBox(height: 16.h),
            SmartButton(title: retryText ?? LocaleKeys.retry.tr, onTap: () => onRetry?.call()),
          ],
        ],
      ),
    );
  }
}
