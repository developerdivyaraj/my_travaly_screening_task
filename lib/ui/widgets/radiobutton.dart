import 'package:my_travaly_screening_task/my_travaly.dart';

class SmartRadioButton<T> extends StatelessWidget {
  final String? label;
  final T value;
  final T? groupValue;
  final Function(T?) onChanged;
  final TextStyle? textStyle;
  final Color? activeColor;
  final Color? checkColor;
  final Color? borderColor;
  final EdgeInsetsGeometry? padding;
  final Widget? textLabel;
  final bool isToggle;
  final FocusNode? focusNode;

  const SmartRadioButton({
    super.key,
    this.label,
    this.groupValue,
    required this.value,
    required this.onChanged,
    this.textStyle,
    this.activeColor,
    this.checkColor,
    this.borderColor,
    this.padding,
    this.textLabel,
    this.isToggle = false,
    this.focusNode,
  });

  @override
  Widget build(BuildContext context) {
    final style = AppTheme.of(context).radioButtonStyle;
    bool isSelected = groupValue == value;
    return SmartRow(
      onTap: () {
        if (isToggle && groupValue == value) {
          onChanged(null);
        } else {
          onChanged(value);
        }
      },
      padding: padding ?? EdgeInsetsDirectional.symmetric(vertical: size_12.h),
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        SizedBox(
          height: size_24.w,
          width: size_24.w,
          child: SmartImage(path: isSelected ? AppImages.icRadioSelected : AppImages.icRadio, height: size_24.w, width: size_24.w),
        ),
        if (label != null) SizedBox(width: size_4.w),
        if (label != null) SmartText(label, style: style.textStyle.merge(textStyle)),
      ],
    );
  }
}
