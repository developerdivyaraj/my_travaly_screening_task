import 'package:my_travaly_screening_task/my_travaly.dart';

class SmartTextField extends StatelessWidget {
  final TextEditingController? controller;
  final TextStyle? style;
  final String? hintText;
  final TextStyle? hintStyle;
  final EdgeInsets? padding;
  final String? labelText;
  final TextStyle? labelStyle;
  final String? errorText;
  final bool obscured;
  final bool readOnly;
  final TextInputType? keyboardType;
  final TextInputAction textInputAction;
  final TextCapitalization textCapitalization;
  final Iterable<String>? autofillHints;
  final Color? color;
  final EdgeInsets? contentPadding;
  final Function(String)? onValueChanges;
  final Function(String)? onFieldSubmitted;
  final Function(String)? validator;
  final List<TextInputFormatter>? textInputFormatter;
  final double? height;
  final int? maxLines;
  final int? maxLength;
  final bool? expand;
  final TextStyle? errorStyle;
  final Widget? suffixIcon;
  final Widget? prefixIcon;
  final FocusNode? focusNode;
  final FocusNode? nextFocusNode;
  final bool? isEnabled;
  final bool? isRequired;
  final double? enabledBorderRadius;
  final Color? enabledBorderColor;
  final Color? disabledBorderColor;
  final Color? cursorColor;
  final bool autofocus;
  final TapRegionUpCallback? onTapUpOutside;
  final VoidCallback? onEditingComplete;
  final String? suffixText;
  final String? prefixText;
  final BorderRadius? borderRadius;
  final InputBorder? customEnabledBorder;
  final InputBorder? customDisabledBorder;
  final InputBorder? customFocusedBorder;
  final InputBorder? customErrorBorder;
  final InputBorder? customFocusedErrorBorder;
  final GestureTapCallback? onTap;
  final double? cursorHeight;
  final TextAlign? textAlign;
  final BoxConstraints? prefixIconConstraints;
  final bool isSearch;
  final bool alignLabelWithHint;
  final bool enableLabeling;
  final bool enableBorder;

  SmartTextField({
    super.key,
    this.controller,
    this.hintText,
    this.obscured = false,
    this.readOnly = false,
    this.keyboardType,
    this.textInputAction = TextInputAction.next,
    this.textCapitalization = TextCapitalization.none,
    this.autofillHints,
    this.color,
    this.onValueChanges,
    this.onFieldSubmitted,
    this.validator,
    this.textInputFormatter,
    this.contentPadding,
    this.errorText,
    this.hintStyle,
    String? labelText,
    this.labelStyle,
    this.padding,
    this.maxLines,
    this.maxLength,
    this.expand,
    this.height,
    this.style,
    this.errorStyle,
    this.suffixIcon,
    this.focusNode,
    this.nextFocusNode,
    this.isEnabled,
    this.isRequired,
    this.prefixIcon,
    this.enabledBorderRadius,
    this.enabledBorderColor,
    this.disabledBorderColor,
    this.cursorColor,
    this.autofocus = false,
    this.onTapUpOutside,
    this.onEditingComplete,
    this.borderRadius,
    this.customEnabledBorder,
    this.customDisabledBorder,
    this.customFocusedBorder,
    this.customErrorBorder,
    this.customFocusedErrorBorder,
    this.suffixText,
    this.prefixText,
    this.onTap,
    this.cursorHeight,
    this.textAlign,
    this.alignLabelWithHint = true,
    this.enableLabeling = false,
    this.enableBorder = true,
    this.prefixIconConstraints,
  }) : labelText = labelText != null ? '$labelText${isRequired == true ? ' *' : ''}' : null,
       isSearch = false;

  SmartTextField.search({
    super.key,
    this.controller,
    this.hintText,
    this.obscured = false,
    this.readOnly = false,
    this.keyboardType,
    this.textInputAction = TextInputAction.next,
    this.textCapitalization = TextCapitalization.none,
    this.autofillHints,
    this.color,
    this.onValueChanges,
    this.onFieldSubmitted,
    this.validator,
    this.textInputFormatter,
    this.contentPadding,
    this.errorText,
    this.hintStyle,
    String? labelText,
    this.labelStyle,
    this.padding,
    this.maxLines,
    this.maxLength,
    this.expand,
    this.height,
    this.style,
    this.errorStyle,
    this.suffixIcon,
    this.focusNode,
    this.nextFocusNode,
    this.isEnabled,
    this.isRequired,
    this.enabledBorderRadius,
    this.enabledBorderColor,
    this.disabledBorderColor,
    this.cursorColor,
    this.autofocus = false,
    this.onTapUpOutside,
    this.onEditingComplete,
    this.prefixIcon,
    this.borderRadius,
    this.customEnabledBorder,
    this.customDisabledBorder,
    this.customFocusedBorder,
    this.customErrorBorder,
    this.customFocusedErrorBorder,
    this.suffixText,
    this.prefixText,
    this.onTap,
    this.cursorHeight,
    this.textAlign,
    this.alignLabelWithHint = true,
    this.enableLabeling = true,
    this.enableBorder = true,
    this.prefixIconConstraints,
  }) : labelText = labelText != null ? '$labelText${isRequired == true ? ' *' : ''}' : null,
       isSearch = true;

  final ValueNotifier<bool> _passwordVisible = ValueNotifier(false);

  void _toggle() {
    _passwordVisible.value = !_passwordVisible.value;
  }

  @override
  Widget build(BuildContext context) {
    final textFieldStyle = AppTheme.of(context).textFieldStyle;

    OutlineInputBorder enabledBorder({bool isFocused = false}) {
      return OutlineInputBorder(
        borderRadius: borderRadius ?? BorderRadius.all(Radius.circular(enabledBorderRadius ?? 50.r)),
        borderSide: BorderSide(
          color:
              isFocused ? textFieldStyle.focusedTextFieldBorderColor : (enabledBorderColor) ?? (textFieldStyle.enabledTextFieldBorderColor),
        ),
      );
    }

    OutlineInputBorder disabledBorder = OutlineInputBorder(
      borderRadius: borderRadius ?? BorderRadius.all(Radius.circular(50.r)),
      borderSide: BorderSide(color: disabledBorderColor ?? textFieldStyle.disabledTextFieldBorderColor),
    );
    OutlineInputBorder errorBorder = OutlineInputBorder(
      borderSide: BorderSide(color: textFieldStyle.errorBorderColor),
      borderRadius: borderRadius ?? BorderRadius.all(Radius.circular(50.r)),
    );
    return Padding(
      padding: padding ?? EdgeInsets.zero,
      child: ValueListenableBuilder<bool>(
        valueListenable: _passwordVisible,
        builder: (context, value, child) {
          return TextFormField(
            onTap: onTap,
            autofocus: autofocus,
            style: textFieldStyle.textStyle.merge(style),
            onTapUpOutside: (p) {
              if (onTapUpOutside != null) {
                FocusScope.of(context).unfocus();
                onTapUpOutside!(p);
              }
            },
            textCapitalization: textCapitalization,
            maxLength: maxLength,
            textAlign: textAlign ?? TextAlign.start,
            expands: expand ?? false,
            readOnly: readOnly,
            maxLines: maxLines ?? 1,
            focusNode: focusNode,
            enabled: isEnabled ?? true,
            cursorColor: cursorColor ?? textFieldStyle.blackColor,
            controller: controller,
            cursorHeight: cursorHeight,
            decoration: InputDecoration(
              floatingLabelBehavior: FloatingLabelBehavior.auto,
              suffixText: suffixText,
              prefixText: prefixText,
              prefixStyle: textFieldStyle.textStyle.merge(style),
              suffixStyle: textFieldStyle.textStyle.merge(style),
              errorMaxLines: 6,
              counterText: '',
              filled: true,
              alignLabelWithHint: alignLabelWithHint,
              errorStyle: textFieldStyle.errorStyle.merge(errorStyle),
              fillColor: color ?? textFieldStyle.textFillColor,
              contentPadding: contentPadding ?? (isSearch ? EdgeInsets.all(10.w) : EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h)),
              disabledBorder: enableBorder ? customDisabledBorder ?? disabledBorder : null,
              enabledBorder: enableBorder ? customEnabledBorder ?? enabledBorder() : null,
              focusedBorder: enableBorder ? customFocusedBorder ?? enabledBorder(isFocused: true) : null,
              errorBorder: enableBorder ? customErrorBorder ?? errorBorder : null,
              focusedErrorBorder: enableBorder ? customFocusedErrorBorder ?? errorBorder : null,
              hintText: hintText ?? (isSearch ? LocaleKeys.search.tr : ''),
              labelText: enableLabeling ? hintText ?? (isSearch ? LocaleKeys.search.tr : '') : null,
              errorText: errorText,
              hintStyle: textFieldStyle.hintStyle.merge(hintStyle),
              labelStyle: textFieldStyle.hintStyle.merge(hintStyle),
              floatingLabelStyle: textFieldStyle.labelStyle.merge(labelStyle),
              prefixIcon: prefixIcon,
              prefixIconConstraints: prefixIconConstraints,
              suffixIcon:
                  suffixIcon ??
                  (obscured
                      ? TextButton(
                        onPressed: _toggle,
                        child: SmartText(
                          value ? LocaleKeys.hide.tr : LocaleKeys.show.tr,
                          style: textFieldStyle.labelStyle.copyWith(fontSize: 16.sp),
                        ),
                      )
                      : isSearch
                      ? SmartImage(path: AppImages.icSearch, fit: BoxFit.contain, margin: EdgeInsets.all(12.w))
                      : null),
            ),
            obscureText: obscured && _passwordVisible.value ? false : obscured,
            obscuringCharacter: '●',
            keyboardType: keyboardType,
            textInputAction: textInputAction,
            autocorrect: false,
            autofillHints: autofillHints,
            inputFormatters: textInputFormatter ?? [],
            autovalidateMode: AutovalidateMode.onUserInteraction,
            onChanged: (value) {
              if (onValueChanges != null) {
                onValueChanges!(value);
              }
            },
            onFieldSubmitted: (value) {
              if (nextFocusNode != null) {
                FocusScope.of(context).requestFocus(nextFocusNode);
              } else {
                FocusScope.of(context).unfocus();
              }
              if (onFieldSubmitted != null) {
                onFieldSubmitted!(value);
              }
            },
            onEditingComplete: () {
              if (nextFocusNode != null) {
                FocusScope.of(context).requestFocus(nextFocusNode);
              } else {
                FocusScope.of(context).unfocus();
              }
              onEditingComplete?.call();
            },
          );
        },
      ),
    );
  }
}
