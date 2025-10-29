import 'package:my_travaly_screening_task/my_travaly.dart';

//AppStyle
abstract class AppTheme {
  static AppTheme of(BuildContext context) {
    return LightModeTheme(Theme.of(context).colors);
  }

  AppColor get colors;

  TextStyle get inter400RegularTextStyle;

  TextStyle get inter500MediumBoldTextStyle;

  TextStyle get inter600SemiBoldTextStyle;

  TextStyle get inter700BoldTextStyle;

  PrimaryButtonStyle get primaryButtonStyle;

  TextFieldStyle get textFieldStyle;

  CheckboxStyle get checkboxStyle;

  CustomAppBarStyle get appBarStyle;

  AuthModuleStyle get authModuleStyle;

  RadioButtonStyle get radioButtonStyle;

  SmartDropDownStyle get smartDropDownStyle;

  CustomPageIndicatorStyle get customPageIndicatorStyle;

  SelectionButtonStyle get selectionButtonStyle;

  ImageCarouselStyle get imageCarouselStyle;

  SmartImageTitleColumnStyle get smartImageTitleColumnStyle;

  SwitchStyle get switchStyle;

  NoDataFoundStyle get noDataFoundStyle;

  ConfirmCancelPopupStyle get confirmCancelPopupStyle;

  NoInternetScreenStyle get noInternetScreenStyle;

  ShowDoubleActionDialogStyle get showDoubleActionDialogStyle;

  SmartTileLineStepperStyle get smartTileLineStepperStyle;

  CountryPickerStyle get countryPickerStyle;

  ProductMenuBottomSheetStyle get productMenuBottomSheetStyle;

  SmartTabBarStyle get smartTabBarStyle;

  SmartDialogStyle get smartDialogStyle;

  HomePageStyle get homePageStyle;

  NotificationModuleStyle get notificationStyle;

  ProfileModuleStyle get profileStyle;

  QuestionsModuleStyle get questionsStyle;

  SearchResultsStyle get searchResultsStyle;
}

class PrimaryButtonStyle {
  final Color activeBackgroundColor;
  final Color activeWhiteBackgroundColor;
  final Color disableBackgroundColor;
  final TextStyle titleStyle;
  final TextStyle titleWhiteStyle;
  final TextStyle disableTitleStyle;
  final Color activeImageColor;
  final Color activeWhiteImageColor;
  final Color disableImageColor;

  PrimaryButtonStyle({
    required this.activeBackgroundColor,
    required this.activeWhiteBackgroundColor,
    required this.disableBackgroundColor,
    required this.titleStyle,
    required this.titleWhiteStyle,
    required this.disableTitleStyle,
    required this.activeImageColor,
    required this.activeWhiteImageColor,
    required this.disableImageColor,
  });
}

class TextFieldStyle {
  final TextStyle textStyle;
  final Color blackColor;
  final TextStyle labelStyle;
  final TextStyle errorStyle;
  final Color textFillColor;
  final Color disabledTextFieldBorderColor;
  final Color enabledTextFieldBorderColor;
  final Color focusedTextFieldBorderColor;
  final Color errorBorderColor;
  final TextStyle hintStyle;

  TextFieldStyle({
    required this.textStyle,
    required this.blackColor,
    required this.labelStyle,
    required this.errorStyle,
    required this.textFillColor,
    required this.disabledTextFieldBorderColor,
    required this.enabledTextFieldBorderColor,
    required this.focusedTextFieldBorderColor,
    required this.errorBorderColor,
    required this.hintStyle,
  });
}

class CheckboxStyle {
  final Color activeColor;
  final Color checkColor;
  final Color borderColor;
  final TextStyle textStyle;

  CheckboxStyle({required this.activeColor, required this.checkColor, required this.borderColor, required this.textStyle});
}

class CustomAppBarStyle {
  final Color backgroundColor;
  final Color borderColor;
  final Color whiteColor;
  final TextStyle titleStyle;
  final TextStyle subTitleStyle;
  final TextStyle searchHintStyle;
  final TextStyle backTextStyle;
  final Color transparentColor;
  final TextStyle companyNameStyle;
  final TextStyle companyAddressStyle;
  final TextStyle badgeTextStyle;

  CustomAppBarStyle({
    required this.backgroundColor,
    required this.borderColor,
    required this.whiteColor,
    required this.titleStyle,
    required this.subTitleStyle,
    required this.searchHintStyle,
    required this.backTextStyle,
    required this.transparentColor,
    required this.companyNameStyle,
    required this.companyAddressStyle,
    required this.badgeTextStyle,
  });
}

class AuthModuleStyle {
  final Color backgroundColor;
  final TextStyle titleTextStyle;
  final TextStyle subTitleStyle;
  final TextStyle subTitleHighlightStyle;
  final TextStyle labelStyle;
  final TextStyle linkStyle;
  final TextStyle richTextStyle;
  final TextStyle skipTextStyle;
  final TextStyle donHaveAccountTextStyle;
  final TextStyle signUpTextStyle;

  final TextStyle textFieldMessageStyle;
  final TextStyle backToLoginTextStyle;
  final TextStyle buttonLabelTextStyle;
  final Color uploadImageBackgroundColor;
  final Color uploadImageBorderColor;
  final Color primaryColor;
  final Color highLightColor;
  final Color errorColor;
  final TextStyle appbarTitleStyle;
  final TextStyle welcomeBackStyle;
  final TextStyle descriptionStyle;
  final TextStyle disableButtonTextStyle;
  final TextStyle addEmployeeTitleStyle;
  final TextStyle addEmployeeRoleStyle;
  final Color addCustomerBackgroundColor;
  final Color redColor;
  final Color disableButtonColor;
  final Color blackColor;
  final TextStyle redButtonTextStyle;
  final TextStyle orContinueTextStyle;
  final TextStyle registerTextStyle;
  final TextStyle welcomeTitleTextStyle;
  final Color gradientStartColor;
  final Color gradientEndColor;
  final TextStyle secondsTextStyle;
  final TextStyle popUpTextTitleStyle;
  final TextStyle popUpTextSubTitleStyle;
  final Color otpRoundColor;
  final TextStyle sendUpdatesStyle;
  // Splash specific styles
  final List<Color> splashGradientColors;
  final Color splashCircleBgColor;
  final Color splashShadowColor;
  final TextStyle splashTitleTextStyle;
  final TextStyle splashSubtitleTextStyle;
  // Login specific styles
  final Color loginLogoBgColor;
  final Color loginLogoShadowColor;
  final TextStyle loginSubtitleTextStyle;
  final TextStyle loginTermsTextStyle;
  final Color loginButtonBgColor;
  // Profile specific styles
  final Color profileBackgroundColor;
  final Color profileHeaderGradientStartColor;
  final Color profileHeaderGradientEndColor;
  final Color profileHeaderShadowColor;
  final Color profileAvatarGradientStartColor;
  final Color profileAvatarGradientEndColor;
  final Color profileAvatarShadowColor;
  final TextStyle profileAvatarInitialsTextStyle;
  final TextStyle profileNameTextStyle;
  final Color profileEmailIconColor;
  final TextStyle profileEmailTextStyle;
  final Color profileDetailsBgColor;
  final Color profileDetailsShadowColor;
  final Color profileDetailIconBgColor;
  final Color profileDetailIconColor;
  final TextStyle profileDetailTitleTextStyle;
  final TextStyle profileDetailValueTextStyle;
  final Color profileDividerColor;
  final Color profileSignOutBgColor;
  final TextStyle profileSignOutTextStyle;

  AuthModuleStyle({
    required this.labelStyle,
    required this.linkStyle,
    required this.backgroundColor,
    required this.titleTextStyle,
    required this.subTitleStyle,
    required this.subTitleHighlightStyle,
    required this.richTextStyle,
    required this.skipTextStyle,
    required this.donHaveAccountTextStyle,
    required this.signUpTextStyle,
    required this.textFieldMessageStyle,
    required this.backToLoginTextStyle,
    required this.buttonLabelTextStyle,
    required this.uploadImageBackgroundColor,
    required this.uploadImageBorderColor,
    required this.primaryColor,
    required this.highLightColor,
    required this.errorColor,
    required this.appbarTitleStyle,
    required this.welcomeBackStyle,
    required this.descriptionStyle,
    required this.disableButtonTextStyle,
    required this.addEmployeeTitleStyle,
    required this.addEmployeeRoleStyle,
    required this.addCustomerBackgroundColor,
    required this.redColor,
    required this.disableButtonColor,
    required this.blackColor,
    required this.redButtonTextStyle,
    required this.orContinueTextStyle,
    required this.registerTextStyle,
    required this.welcomeTitleTextStyle,
    required this.gradientStartColor,
    required this.gradientEndColor,
    required this.secondsTextStyle,
    required this.popUpTextTitleStyle,
    required this.popUpTextSubTitleStyle,
    required this.otpRoundColor,
    required this.sendUpdatesStyle,
    required this.splashGradientColors,
    required this.splashCircleBgColor,
    required this.splashShadowColor,
    required this.splashTitleTextStyle,
    required this.splashSubtitleTextStyle,
    required this.loginLogoBgColor,
    required this.loginLogoShadowColor,
    required this.loginSubtitleTextStyle,
    required this.loginTermsTextStyle,
    required this.loginButtonBgColor,
    required this.profileBackgroundColor,
    required this.profileHeaderGradientStartColor,
    required this.profileHeaderGradientEndColor,
    required this.profileHeaderShadowColor,
    required this.profileAvatarGradientStartColor,
    required this.profileAvatarGradientEndColor,
    required this.profileAvatarShadowColor,
    required this.profileAvatarInitialsTextStyle,
    required this.profileNameTextStyle,
    required this.profileEmailIconColor,
    required this.profileEmailTextStyle,
    required this.profileDetailsBgColor,
    required this.profileDetailsShadowColor,
    required this.profileDetailIconBgColor,
    required this.profileDetailIconColor,
    required this.profileDetailTitleTextStyle,
    required this.profileDetailValueTextStyle,
    required this.profileDividerColor,
    required this.profileSignOutBgColor,
    required this.profileSignOutTextStyle,
  });
}

class RadioButtonStyle {
  final TextStyle textStyle;

  RadioButtonStyle({required this.textStyle});
}

class CustomPageIndicatorStyle {
  final Color borderColor;
  final Color textColor;
  final TextStyle textStyle;
  final Color dropDownBackgroundColor;

  CustomPageIndicatorStyle({
    required this.borderColor,
    required this.textColor,
    required this.textStyle,
    required this.dropDownBackgroundColor,
  });
}

class SmartDropDownStyle {
  final Color borderColor;
  final Color backgroundColor;
  final Color selectedBorderColor;
  final Color unSelectedBorderColor;
  final TextStyle titleTextStyle;
  final TextStyle labelStyle;
  final TextStyle selectedTitleTextStyle;

  SmartDropDownStyle({
    required this.backgroundColor,
    required this.borderColor,
    required this.selectedBorderColor,
    required this.unSelectedBorderColor,
    required this.titleTextStyle,
    required this.labelStyle,
    required this.selectedTitleTextStyle,
  });
}

class SelectionButtonStyle {
  final Color selectedButtonColor;
  final Color unselectedButtonColor;
  final Color selectedButtonBorderColor;
  final Color unselectedButtonBorderColor;
  final Color selectedButtonIconColor;
  final Color unselectedButtonIconColor;
  final TextStyle selectedButtonTextStyle;
  final TextStyle unselectedButtonTextStyle;

  SelectionButtonStyle({
    required this.selectedButtonColor,
    required this.unselectedButtonColor,
    required this.selectedButtonBorderColor,
    required this.unselectedButtonBorderColor,
    required this.selectedButtonIconColor,
    required this.unselectedButtonIconColor,
    required this.selectedButtonTextStyle,
    required this.unselectedButtonTextStyle,
  });
}

class ImageCarouselStyle {
  final Color dotColor;
  final Color selectedDotColor;

  ImageCarouselStyle({required this.dotColor, required this.selectedDotColor});
}

class SmartImageTitleColumnStyle {
  final TextStyle titleStyle;
  final TextStyle subTitleStyle;

  SmartImageTitleColumnStyle({required this.titleStyle, required this.subTitleStyle});
}

class SwitchStyle {
  final Color trackColor;
  final Color thumbColor;
  final Color activeTrackColor;
  final Color inactiveTrackColor;
  final Color inactiveThumbColor;

  SwitchStyle({
    required this.trackColor,
    required this.thumbColor,
    required this.activeTrackColor,
    required this.inactiveTrackColor,
    required this.inactiveThumbColor,
  });
}

class NoDataFoundStyle {
  final TextStyle titleStyle;
  final TextStyle subTitleStyle;

  NoDataFoundStyle({required this.titleStyle, required this.subTitleStyle});
}

class ConfirmCancelPopupStyle {
  final Color detailBgColor;
  final Color whiteColor;
  final TextStyle headerTitleStyle;
  final TextStyle subTitleStyle;
  final TextStyle itemsTitleStyle;
  final TextStyle qtyTitleStyle;

  ConfirmCancelPopupStyle({
    required this.detailBgColor,
    required this.whiteColor,
    required this.headerTitleStyle,
    required this.subTitleStyle,
    required this.itemsTitleStyle,
    required this.qtyTitleStyle,
  });
}

class NoInternetScreenStyle {
  final TextStyle noInternetTitleStyle;
  final TextStyle noInternetSubtitleStyle;

  NoInternetScreenStyle({required this.noInternetTitleStyle, required this.noInternetSubtitleStyle});
}

class ShowDoubleActionDialogStyle {
  final TextStyle titleStyle;
  final TextStyle contentStyle;
  final TextStyle okButtonStyle;

  ShowDoubleActionDialogStyle({required this.titleStyle, required this.contentStyle, required this.okButtonStyle});
}

class SmartTileLineStepperStyle {
  final Color completedIndicatorColor;
  final Color upcomingIndicatorColor;
  final Color upcomingColor;
  final TextStyle titleStyle;
  final TextStyle subtitleStyle;
  final Color whiteColor;

  SmartTileLineStepperStyle({
    required this.completedIndicatorColor,
    required this.upcomingIndicatorColor,
    required this.upcomingColor,
    required this.titleStyle,
    required this.subtitleStyle,
    required this.whiteColor,
  });
}

class CountryPickerStyle {
  final Color backgroundColor;
  final Color searchBorderColor;
  final Color inputBorderColor;
  final Color dropDownIconColor;
  final TextStyle inputTextStyle;
  final TextStyle inputLableStyle;

  CountryPickerStyle({
    required this.backgroundColor,
    required this.searchBorderColor,
    required this.inputBorderColor,
    required this.dropDownIconColor,
    required this.inputTextStyle,
    required this.inputLableStyle,
  });
}

class ProductMenuBottomSheetStyle {
  final Color backgroundColor;
  final Color primaryColor;
  final TextStyle subTotalStyle;
  final TextStyle moreDetailsStyle;
  final TextStyle totalAmountStyle;
  final TextStyle imageLabelStyle;
  final TextStyle diamondTitleStyle;
  final TextStyle diamondValueStyle;

  ProductMenuBottomSheetStyle({
    required this.backgroundColor,
    required this.primaryColor,
    required this.subTotalStyle,
    required this.moreDetailsStyle,
    required this.totalAmountStyle,
    required this.imageLabelStyle,
    required this.diamondTitleStyle,
    required this.diamondValueStyle,
  });
}

class SmartTabBarStyle {
  final TextStyle selectedTabTextStyle;
  final TextStyle unselectedTabTextStyle;
  final Color primaryColor;
  final Color tabDividerColor;
  final Color labelColor;
  final Color unselectedLabelColor;

  SmartTabBarStyle({
    required this.selectedTabTextStyle,
    required this.unselectedTabTextStyle,
    required this.primaryColor,
    required this.tabDividerColor,
    required this.labelColor,
    required this.unselectedLabelColor,
  });
}

class SmartDialogStyle {
  final Color backgroundColor;
  final Color logoutButtonColor;
  final Color primaryColor;
  final TextStyle titleStyle;
  final TextStyle subTitleStyle;
  final TextStyle cancelTitleStyle;

  SmartDialogStyle({
    required this.backgroundColor,
    required this.logoutButtonColor,
    required this.primaryColor,
    required this.titleStyle,
    required this.subTitleStyle,
    required this.cancelTitleStyle,
  });
}

class HomePageStyle {
  final TextStyle titleStyle;
  final TextStyle surveyTypeStyle;
  final TextStyle backStyle;
  final Color surveyTypeBgColor;
  final Color whiteColor;
  final Color backColor;
  // Search bar styles
  final Color searchIconColor;
  final Color searchBoxShadowColor;
  // Location info styles
  final Color locationBgColor;
  final TextStyle locationTextStyle;
  // Hotel card styles
  final Color cardShadowColor;
  final Color placeholderBgColor;
  final Color errorGradientStartColor;
  final Color errorGradientEndColor;
  final Color errorIconColor;
  final TextStyle hotelNameStyle;
  // Hotel detail styles
  final Color locationIconColor;
  final Color locationTextColor;
  final Color ratingBgColor;
  final Color ratingIconColor;
  final TextStyle ratingTextStyle;
  final TextStyle stateTextStyle;
  final TextStyle fromLabelStyle;
  final TextStyle priceTextStyle;
  final Color arrowBgColor;
  final Color arrowIconColor;
  // Filter dropdown styles
  final Color filterBgColor;
  final Color filterBorderColor;
  final Color filterIconColor;
  final TextStyle filterTextStyle;

  HomePageStyle({
    required this.titleStyle,
    required this.surveyTypeStyle,
    required this.backStyle,
    required this.surveyTypeBgColor,
    required this.whiteColor,
    required this.backColor,
    required this.searchIconColor,
    required this.searchBoxShadowColor,
    required this.locationBgColor,
    required this.locationTextStyle,
    required this.cardShadowColor,
    required this.placeholderBgColor,
    required this.errorGradientStartColor,
    required this.errorGradientEndColor,
    required this.errorIconColor,
    required this.hotelNameStyle,
    required this.locationIconColor,
    required this.locationTextColor,
    required this.ratingBgColor,
    required this.ratingIconColor,
    required this.ratingTextStyle,
    required this.stateTextStyle,
    required this.fromLabelStyle,
    required this.priceTextStyle,
    required this.arrowBgColor,
    required this.arrowIconColor,
    required this.filterBgColor,
    required this.filterBorderColor,
    required this.filterIconColor,
    required this.filterTextStyle,
  });
}

class NotificationModuleStyle {
  final Color backgroundColor;
  final Color primaryColor;
  final Color blackColor;
  final TextStyle titleStyle;
  final TextStyle subTitleStyle;
  final Color borderColor;

  NotificationModuleStyle({
    required this.backgroundColor,
    required this.primaryColor,
    required this.titleStyle,
    required this.subTitleStyle,
    required this.borderColor,
    required this.blackColor,
  });
}

class ProfileModuleStyle {
  final TextStyle titleStyle;
  final TextStyle subTitleStyle;
  final TextStyle headerStyle;
  final TextStyle deleteStyle;
  final TextStyle buttonTitleStyle;
  final Color dividerColor;
  final Color buttonBgColor;
  final Color rewardBgColor;
  final Color whiteColor;
  final Color primaryColor;
  final TextStyle redeemPointsTitleStyle;
  final TextStyle numberOfRedeemPointsStyle;
  final TextStyle couponTitleStyle;
  final TextStyle stepTitleStyle;
  final TextStyle helpSupportTitleStyle;
  final TextStyle helpSupportSubTitleStyle;
  final TextStyle helpSupportHeaderTitleStyle;
  final TextStyle helpSupportQuestionTitleStyle;
  final TextStyle helpSupportAnswerTitleStyle;
  final TextStyle nameStyle;
  final Color codeBgColor;
  final Color color1A9ACDFA;

  ProfileModuleStyle({
    required this.titleStyle,
    required this.subTitleStyle,
    required this.deleteStyle,
    required this.headerStyle,
    required this.buttonTitleStyle,
    required this.dividerColor,
    required this.buttonBgColor,
    required this.rewardBgColor,
    required this.whiteColor,
    required this.primaryColor,
    required this.redeemPointsTitleStyle,
    required this.numberOfRedeemPointsStyle,
    required this.couponTitleStyle,
    required this.stepTitleStyle,
    required this.helpSupportTitleStyle,
    required this.helpSupportSubTitleStyle,
    required this.helpSupportHeaderTitleStyle,
    required this.codeBgColor,
    required this.helpSupportQuestionTitleStyle,
    required this.helpSupportAnswerTitleStyle,
    required this.nameStyle,
    required this.color1A9ACDFA,
  });
}

class QuestionsModuleStyle {
  final TextStyle messageStyle;
  final Color messageSenderBgColor;
  final Color messageReceiverBgColor;
  final Color messageSenderIconBgColor;
  final TextStyle typeMessageStyle;
  final Color sendMessageIconBgColor;
  final TextStyle optionTextStyle;
  final TextStyle completedMessageStyle;
  final TextStyle sliderLabelStyle;
  final TextStyle creditedStyle;
  final Color optionBorderColor;
  final Color primaryColor;
  final Color typeMessageBgColor;

  QuestionsModuleStyle({
    required this.messageStyle,
    required this.messageSenderBgColor,
    required this.messageReceiverBgColor,
    required this.messageSenderIconBgColor,
    required this.typeMessageStyle,
    required this.completedMessageStyle,
    required this.sliderLabelStyle,
    required this.creditedStyle,
    required this.sendMessageIconBgColor,
    required this.optionTextStyle,
    required this.optionBorderColor,
    required this.primaryColor,
    required this.typeMessageBgColor,
  });
}

class SearchResultsStyle {
  final TextStyle headerTextStyle;
  final TextStyle cityTextStyle;
  final TextStyle addressTextStyle;
  final Color starIconColor;
  final TextStyle ratingTextStyle;
  final TextStyle priceTextStyle;
  final Color cardShadowColor;

  SearchResultsStyle({
    required this.headerTextStyle,
    required this.cityTextStyle,
    required this.addressTextStyle,
    required this.starIconColor,
    required this.ratingTextStyle,
    required this.priceTextStyle,
    required this.cardShadowColor,
  });
}
