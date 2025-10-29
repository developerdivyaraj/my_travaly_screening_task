import 'package:my_travaly_screening_task/my_travaly.dart';

class LightModeTheme extends AppTheme {
  final AppColor initColors;

  LightModeTheme(this.initColors);

  @override
  AppColor get colors => initColors;

  @override
  TextStyle get inter400RegularTextStyle => GoogleFonts.inter(fontSize: font_14, fontWeight: FontWeight.w400, color: colors.color1D1D1F);

  @override
  TextStyle get inter500MediumBoldTextStyle => GoogleFonts.inter(fontSize: font_16, fontWeight: FontWeight.w500, color: colors.color1D1D1F);

  @override
  TextStyle get inter600SemiBoldTextStyle => GoogleFonts.inter(fontSize: font_16, fontWeight: FontWeight.w600, color: colors.color1D1D1F);

  @override
  TextStyle get inter700BoldTextStyle => GoogleFonts.inter(fontSize: font_16, fontWeight: FontWeight.w700, color: colors.color1D1D1F);

  @override
  PrimaryButtonStyle get primaryButtonStyle => PrimaryButtonStyle(
    titleStyle: inter600SemiBoldTextStyle.copyWith(fontSize: font_16, color: colors.white),
    titleWhiteStyle: inter600SemiBoldTextStyle.copyWith(fontSize: font_15, color: colors.primary),
    activeBackgroundColor: colors.primary,
    activeWhiteBackgroundColor: colors.white,
    disableBackgroundColor: colors.colorF7F9FA,
    disableTitleStyle: inter500MediumBoldTextStyle.copyWith(color: colors.color8C8C8C, fontSize: font_16),
    activeImageColor: colors.white,
    activeWhiteImageColor: colors.primary,
    disableImageColor: colors.color8C8C8C,
  );

  @override
  TextFieldStyle get textFieldStyle => TextFieldStyle(
    textStyle: inter400RegularTextStyle.copyWith(fontSize: font_16),
    blackColor: colors.color1D1D1F,
    labelStyle: inter400RegularTextStyle.copyWith(fontSize: font_14, color: colors.color1D1D1F),
    errorStyle: inter400RegularTextStyle.copyWith(fontSize: font_12, fontWeight: FontWeight.w400, color: colors.colorF65D3C),
    textFillColor: colors.white,
    disabledTextFieldBorderColor: colors.colorE7ECEF,
    enabledTextFieldBorderColor: colors.colorE7ECEF,
    focusedTextFieldBorderColor: colors.primary,
    errorBorderColor: colors.colorE7ECEF,
    hintStyle: inter400RegularTextStyle.copyWith(fontSize: font_16, color: colors.color363636),
  );

  @override
  CheckboxStyle get checkboxStyle => CheckboxStyle(
    activeColor: colors.primary,
    checkColor: colors.white,
    borderColor: colors.colorD3DAE0,
    textStyle: inter400RegularTextStyle,
  );

  @override
  CustomAppBarStyle get appBarStyle => CustomAppBarStyle(
    backgroundColor: colors.color006666,
    whiteColor: colors.white,
    titleStyle: inter700BoldTextStyle.copyWith(fontSize: font_25, color: colors.color21282F),
    subTitleStyle: inter400RegularTextStyle.copyWith(fontSize: font_16, color: colors.color363636),
    searchHintStyle: inter400RegularTextStyle.copyWith(fontSize: font_14, color: colors.white),
    backTextStyle: inter400RegularTextStyle.copyWith(fontSize: font_16),
    borderColor: colors.color0CF52B,
    transparentColor: colors.transparent,
    companyNameStyle: inter700BoldTextStyle.copyWith(fontSize: font_18, color: colors.white),
    badgeTextStyle: inter600SemiBoldTextStyle.copyWith(fontSize: font_10, color: colors.black),
    companyAddressStyle: inter400RegularTextStyle.copyWith(
      fontSize: font_12,
      color: colors.white.withValues(alpha: opacity_06),
    ),
  );

  @override
  AuthModuleStyle get authModuleStyle => AuthModuleStyle(
    backgroundColor: colors.white,
    titleTextStyle: inter500MediumBoldTextStyle.copyWith(fontSize: font_30, color: colors.color081F5C),
    subTitleStyle: inter400RegularTextStyle.copyWith(fontSize: font_16, color: colors.color081F5C),
    subTitleHighlightStyle: inter400RegularTextStyle.copyWith(fontSize: font_18, color: colors.color070113),
    labelStyle: inter500MediumBoldTextStyle.copyWith(fontSize: font_14),
    linkStyle: inter400RegularTextStyle.copyWith(fontSize: font_16, color: colors.primary),
    richTextStyle: inter400RegularTextStyle.copyWith(fontSize: font_16, color: colors.color6E6E73),
    donHaveAccountTextStyle: inter400RegularTextStyle.copyWith(fontSize: font_14, color: colors.color081F5C),
    signUpTextStyle: inter400RegularTextStyle.copyWith(fontSize: font_14, color: colors.primary, decoration: TextDecoration.underline),
    skipTextStyle: inter500MediumBoldTextStyle.copyWith(color: colors.color8C8C8C, fontSize: font_16),
    uploadImageBackgroundColor: colors.colorEFF7FF,
    uploadImageBorderColor: colors.colorD2D2D7,
    textFieldMessageStyle: inter400RegularTextStyle.copyWith(color: colors.color1D1D1F, fontSize: font_12),
    backToLoginTextStyle: inter600SemiBoldTextStyle.copyWith(fontSize: font_15, color: colors.primary),
    primaryColor: colors.primary,
    buttonLabelTextStyle: inter600SemiBoldTextStyle.copyWith(fontSize: font_15, color: colors.colorF5F5F7),
    highLightColor: colors.colorB3866F,
    appbarTitleStyle: inter600SemiBoldTextStyle.copyWith(fontSize: font_18),
    welcomeBackStyle: inter700BoldTextStyle.copyWith(fontSize: font_28),
    descriptionStyle: inter400RegularTextStyle.copyWith(fontSize: font_17, color: colors.color424245),
    disableButtonTextStyle: inter500MediumBoldTextStyle.copyWith(color: colors.color6E6E73, fontSize: font_15),
    addEmployeeTitleStyle: inter600SemiBoldTextStyle.copyWith(fontSize: font_20),
    addEmployeeRoleStyle: inter400RegularTextStyle.copyWith(fontSize: font_13, color: colors.color424245),
    addCustomerBackgroundColor: colors.colorF5F5F7,
    errorColor: colors.colorFF333A,
    redColor: colors.colorFF333A,
    disableButtonColor: colors.colorF5F5F7,
    blackColor: colors.black,
    redButtonTextStyle: inter600SemiBoldTextStyle.copyWith(fontSize: font_15, color: colors.colorFF333A),
    orContinueTextStyle: inter400RegularTextStyle.copyWith(
      fontSize: font_15,
      color: colors.black.withValues(alpha: opacity_05),
    ),
    registerTextStyle: inter600SemiBoldTextStyle.copyWith(fontSize: font_14, color: colors.primary),
    welcomeTitleTextStyle: inter700BoldTextStyle.copyWith(fontSize: font_35, color: colors.white),
    gradientStartColor: colors.color222222,
    gradientEndColor: colors.color18152B,
    secondsTextStyle: inter400RegularTextStyle.copyWith(fontSize: font_15, color: colors.primary),
    popUpTextTitleStyle: inter700BoldTextStyle.copyWith(fontSize: font_20),
    popUpTextSubTitleStyle: inter400RegularTextStyle.copyWith(
      fontSize: font_13,
      color: colors.black.withValues(alpha: opacity_05),
    ),
    otpRoundColor: colors.colorD0D5DD,
    sendUpdatesStyle: inter400RegularTextStyle.copyWith(fontSize: font_14, color: colors.color667085),
    splashGradientColors: [
      Color(0xFFFF6F61), // Brand coral
      Color(0xFFFF8C7D), // Lighter coral
      Color(0xFFFF9F91), // Even lighter
      Color(0xFFFFAFA5), // Soft coral
    ],
    splashCircleBgColor: colors.white,
    splashShadowColor: colors.black.withValues(alpha: 0.2),
    splashTitleTextStyle: GoogleFonts.poppins(fontSize: size_28.sp, fontWeight: FontWeight.bold, color: colors.white),
    splashSubtitleTextStyle: GoogleFonts.poppins(fontSize: size_14.sp, color: colors.white.withValues(alpha: 0.8)),
    loginLogoBgColor: colors.white,
    loginLogoShadowColor: colors.black.withValues(alpha: 0.2),
    loginSubtitleTextStyle: inter400RegularTextStyle.copyWith(fontSize: size_16.sp, color: colors.white.withValues(alpha: 0.9)),
    loginTermsTextStyle: inter400RegularTextStyle.copyWith(fontSize: size_12.sp, color: colors.white.withValues(alpha: 0.7)),
    loginButtonBgColor: colors.primary,
    profileBackgroundColor: colors.colorF5F5F6,
    profileHeaderGradientStartColor: colors.colorD0E3FF,
    profileHeaderGradientEndColor: colors.colorF5F5F6,
    profileHeaderShadowColor: colors.black.withValues(alpha: 0.05),
    profileAvatarGradientStartColor: colors.color081F5C,
    profileAvatarGradientEndColor: colors.primary,
    profileAvatarShadowColor: colors.primary.withValues(alpha: 0.3),
    profileAvatarInitialsTextStyle: inter700BoldTextStyle.copyWith(fontSize: font_28, color: colors.white),
    profileNameTextStyle: inter700BoldTextStyle.copyWith(fontSize: 22, color: Colors.black87),
    profileEmailIconColor: colors.color6E6E73,
    profileEmailTextStyle: inter400RegularTextStyle.copyWith(fontSize: 14, color: colors.color6E6E73),
    profileDetailsBgColor: colors.white,
    profileDetailsShadowColor: colors.black.withValues(alpha: 0.05),
    profileDetailIconBgColor: colors.colorD0E3FF,
    profileDetailIconColor: colors.color081F5C,
    profileDetailTitleTextStyle: inter400RegularTextStyle.copyWith(fontSize: 12, color: colors.color6E6E73),
    profileDetailValueTextStyle: inter500MediumBoldTextStyle.copyWith(fontSize: 16, color: colors.color21282F),
    profileDividerColor: colors.colorE7ECEF,
    profileSignOutBgColor: colors.colorFF7B7B.withValues(alpha: 0.1),
    profileSignOutTextStyle: inter600SemiBoldTextStyle.copyWith(fontSize: 16, color: colors.colorFF7B7B),
  );

  @override
  RadioButtonStyle get radioButtonStyle => RadioButtonStyle(textStyle: inter400RegularTextStyle.copyWith(fontSize: font_16));

  @override
  SmartDropDownStyle get smartDropDownStyle => SmartDropDownStyle(
    backgroundColor: colors.white,
    titleTextStyle: inter600SemiBoldTextStyle,
    borderColor: colors.colorD3DAE0,
    selectedBorderColor: colors.primary,
    unSelectedBorderColor: colors.colorD3DAE0,
    labelStyle: inter600SemiBoldTextStyle.copyWith(fontSize: font_16, color: colors.color1D1D1F),
    selectedTitleTextStyle: inter600SemiBoldTextStyle.copyWith(color: colors.white),
  );

  @override
  CustomPageIndicatorStyle get customPageIndicatorStyle => CustomPageIndicatorStyle(
    dropDownBackgroundColor: colors.white,
    borderColor: colors.colorD3DAE0,
    textColor: colors.primary,
    textStyle: inter400RegularTextStyle.copyWith(fontSize: font_16),
  );

  @override
  SelectionButtonStyle get selectionButtonStyle => SelectionButtonStyle(
    selectedButtonBorderColor: colors.primary,
    selectedButtonColor: colors.primary,
    selectedButtonIconColor: colors.white,
    selectedButtonTextStyle: inter500MediumBoldTextStyle.copyWith(color: colors.white),
    unselectedButtonBorderColor: colors.colorD3DAE0,
    unselectedButtonColor: colors.white,
    unselectedButtonIconColor: colors.primary,
    unselectedButtonTextStyle: inter500MediumBoldTextStyle.copyWith(color: colors.color1D1D1F),
  );

  @override
  ImageCarouselStyle get imageCarouselStyle => ImageCarouselStyle(dotColor: colors.colorC5DEEB, selectedDotColor: colors.primary);

  @override
  SmartImageTitleColumnStyle get smartImageTitleColumnStyle => SmartImageTitleColumnStyle(
    titleStyle: inter500MediumBoldTextStyle.copyWith(fontSize: font_14),
    subTitleStyle: inter400RegularTextStyle.copyWith(fontSize: font_12, color: colors.color8C8C8C),
  );

  @override
  SwitchStyle get switchStyle => SwitchStyle(
    activeTrackColor: colors.color34C759,
    inactiveTrackColor: colors.color8C8C8C,
    thumbColor: colors.white,
    trackColor: colors.colorD3DAE0,
    inactiveThumbColor: colors.color34C759,
  );

  @override
  NoDataFoundStyle get noDataFoundStyle => NoDataFoundStyle(
    titleStyle: inter500MediumBoldTextStyle.copyWith(fontSize: font_24),
    subTitleStyle: inter400RegularTextStyle.copyWith(fontSize: font_16, color: colors.color8C8C8C),
  );

  @override
  ConfirmCancelPopupStyle get confirmCancelPopupStyle => ConfirmCancelPopupStyle(
    detailBgColor: colors.colorF7F9FA,
    whiteColor: colors.white,
    headerTitleStyle: inter600SemiBoldTextStyle.copyWith(fontSize: font_18, color: colors.color1D1D1F),
    subTitleStyle: inter400RegularTextStyle.copyWith(fontSize: font_16, color: colors.color8C8C8C),
    itemsTitleStyle: inter400RegularTextStyle.copyWith(color: colors.color8C8C8C),
    qtyTitleStyle: inter400RegularTextStyle.copyWith(fontSize: font_16),
  );

  @override
  NoInternetScreenStyle get noInternetScreenStyle => NoInternetScreenStyle(
    noInternetTitleStyle: inter400RegularTextStyle.copyWith(fontSize: font_28),
    noInternetSubtitleStyle: inter400RegularTextStyle.copyWith(fontSize: font_16, color: colors.color8C8C8C),
  );

  @override
  ShowDoubleActionDialogStyle get showDoubleActionDialogStyle => ShowDoubleActionDialogStyle(
    titleStyle: inter500MediumBoldTextStyle,
    contentStyle: inter400RegularTextStyle,
    okButtonStyle: inter500MediumBoldTextStyle.copyWith(color: colors.primary),
  );

  @override
  SmartTileLineStepperStyle get smartTileLineStepperStyle => SmartTileLineStepperStyle(
    completedIndicatorColor: colors.primary,
    upcomingIndicatorColor: colors.color8C8C8C,
    upcomingColor: colors.color6E6E73,
    titleStyle: inter600SemiBoldTextStyle,
    subtitleStyle: inter400RegularTextStyle.copyWith(color: colors.color8C8C8C),
    whiteColor: colors.white,
  );

  @override
  CountryPickerStyle get countryPickerStyle => CountryPickerStyle(
    backgroundColor: colors.white,
    searchBorderColor: colors.primary.withValues(alpha: opacity_02),
    dropDownIconColor: colors.color667085,
    inputBorderColor: colors.colorD3DAE0,
    inputTextStyle: inter400RegularTextStyle,
    inputLableStyle: inter400RegularTextStyle.copyWith(fontSize: font_14, fontWeight: FontWeight.w400, color: colors.color303538),
  );

  @override
  ProductMenuBottomSheetStyle get productMenuBottomSheetStyle => ProductMenuBottomSheetStyle(
    backgroundColor: colors.white,
    primaryColor: colors.primary,
    subTotalStyle: inter400RegularTextStyle.copyWith(fontSize: font_14, color: colors.color8C8C8C),
    moreDetailsStyle: inter400RegularTextStyle,
    totalAmountStyle: inter600SemiBoldTextStyle.copyWith(fontSize: font_20),
    imageLabelStyle: inter400RegularTextStyle,
    diamondTitleStyle: inter400RegularTextStyle.copyWith(fontSize: font_16, color: colors.color8C8C8C),
    diamondValueStyle: inter600SemiBoldTextStyle.copyWith(fontSize: font_16),
  );

  @override
  SmartTabBarStyle get smartTabBarStyle => SmartTabBarStyle(
    selectedTabTextStyle: inter500MediumBoldTextStyle.copyWith(color: colors.primary),
    unselectedTabTextStyle: inter600SemiBoldTextStyle,
    primaryColor: colors.primary,
    tabDividerColor: colors.colorD3DAE0,
    labelColor: colors.color303538,
    unselectedLabelColor: colors.color8C8C8C,
  );

  @override
  SmartDialogStyle get smartDialogStyle => SmartDialogStyle(
    backgroundColor: colors.white,
    logoutButtonColor: colors.primary,
    titleStyle: inter600SemiBoldTextStyle.copyWith(fontSize: font_20, color: colors.color1D1D1F),
    subTitleStyle: inter400RegularTextStyle.copyWith(fontSize: font_15, color: colors.color424245),
    primaryColor: colors.primary,
    cancelTitleStyle: inter600SemiBoldTextStyle.copyWith(fontSize: font_15, color: colors.primary),
  );

  @override
  HomePageStyle get homePageStyle => HomePageStyle(
    titleStyle: inter400RegularTextStyle.copyWith(fontSize: font_20, color: colors.color21282F),
    surveyTypeStyle: inter400RegularTextStyle.copyWith(fontSize: font_12, color: colors.primary),
    backStyle: inter400RegularTextStyle.copyWith(fontSize: font_16, color: colors.color21282F),
    surveyTypeBgColor: colors.colorD0E3FF,
    whiteColor: colors.white,
    backColor: colors.black,
    searchIconColor: colors.colorD5D5DD,
    searchBoxShadowColor: colors.black.withValues(alpha: 0.05),
    locationBgColor: colors.colorF5F5F6,
    locationTextStyle: inter400RegularTextStyle.copyWith(fontSize: font_12, color: colors.color6E6E73),
    cardShadowColor: colors.black.withValues(alpha: 0.1),
    placeholderBgColor: colors.colorF4F4F4,
    errorGradientStartColor: colors.colorD0E3FF,
    errorGradientEndColor: colors.colorF5F5F6,
    errorIconColor: colors.color081F5C,
    hotelNameStyle: inter600SemiBoldTextStyle.copyWith(fontSize: font_16),
    locationIconColor: colors.color6E6E73,
    locationTextColor: colors.color6E6E73,
    ratingBgColor: colors.colorFFFF00.withValues(alpha: 0.1),
    ratingIconColor: colors.colorFFFF00,
    ratingTextStyle: inter600SemiBoldTextStyle.copyWith(fontSize: font_12),
    stateTextStyle: inter400RegularTextStyle.copyWith(fontSize: font_12, color: colors.color8C8C8C),
    fromLabelStyle: inter400RegularTextStyle.copyWith(fontSize: font_10, color: colors.color6E6E73),
    priceTextStyle: inter600SemiBoldTextStyle.copyWith(fontSize: font_16, color: colors.color081F5C),
    arrowBgColor: colors.colorD0E3FF,
    arrowIconColor: colors.color081F5C,
    filterBgColor: colors.white,
    filterBorderColor: colors.colorD3DAE0,
    filterIconColor: colors.color6E6E73,
    filterTextStyle: inter400RegularTextStyle.copyWith(fontSize: font_12, color: colors.color21282F),
  );

  @override
  NotificationModuleStyle get notificationStyle => NotificationModuleStyle(
    backgroundColor: colors.white,
    primaryColor: colors.primary,
    titleStyle: inter600SemiBoldTextStyle.copyWith(color: colors.black, fontSize: font_22),
    subTitleStyle: inter400RegularTextStyle.copyWith(color: colors.black, fontSize: font_14),
    borderColor: colors.colorDDDDDD,
    blackColor: colors.black,
  );

  @override
  ProfileModuleStyle get profileStyle => ProfileModuleStyle(
    titleStyle: inter500MediumBoldTextStyle.copyWith(color: colors.color21282F, fontSize: font_18),
    subTitleStyle: inter400RegularTextStyle.copyWith(color: colors.color21282F, fontSize: font_14),
    dividerColor: colors.colorE7ECEF,
    headerStyle: inter700BoldTextStyle.copyWith(color: colors.color21282F, fontSize: font_20),
    deleteStyle: inter500MediumBoldTextStyle.copyWith(color: colors.colorFF7B7B, fontSize: font_18),
    buttonBgColor: colors.color081F5C,
    primaryColor: colors.primary,
    buttonTitleStyle: inter400RegularTextStyle.copyWith(color: colors.white, fontSize: font_16),
    rewardBgColor: colors.colorCEF9EC,
    redeemPointsTitleStyle: inter400RegularTextStyle.copyWith(color: colors.white, fontSize: font_24),
    numberOfRedeemPointsStyle: inter400RegularTextStyle.copyWith(color: colors.color21282F, fontSize: font_21),
    couponTitleStyle: inter400RegularTextStyle.copyWith(color: colors.black, fontSize: font_16),
    stepTitleStyle: inter500MediumBoldTextStyle.copyWith(color: colors.black, fontSize: font_16),
    codeBgColor: colors.colorD6E9FF,
    helpSupportTitleStyle: inter500MediumBoldTextStyle.copyWith(color: colors.black, fontSize: font_16),
    helpSupportSubTitleStyle: inter400RegularTextStyle.copyWith(color: colors.black, fontSize: font_16),
    helpSupportHeaderTitleStyle: inter700BoldTextStyle.copyWith(color: colors.color21282F, fontSize: font_24),
    whiteColor: colors.white,
    helpSupportQuestionTitleStyle: inter400RegularTextStyle.copyWith(color: colors.black, fontSize: font_16),
    helpSupportAnswerTitleStyle: inter400RegularTextStyle.copyWith(color: colors.black, fontSize: font_14),
    color1A9ACDFA: colors.color1A9ACDFA,
    nameStyle: inter500MediumBoldTextStyle.copyWith(color: colors.white, fontSize: font_16),
  );

  @override
  QuestionsModuleStyle get questionsStyle => QuestionsModuleStyle(
    messageStyle: inter400RegularTextStyle.copyWith(color: colors.color21282F, fontSize: font_16),
    messageSenderBgColor: colors.colorD0E3FF,
    messageReceiverBgColor: colors.colorF5F5F6,
    messageSenderIconBgColor: colors.primary,
    typeMessageStyle: inter400RegularTextStyle.copyWith(color: colors.color363636, fontSize: font_14),
    sendMessageIconBgColor: colors.color081F5C,
    optionTextStyle: inter400RegularTextStyle.copyWith(color: colors.color21282F, fontSize: font_14),
    optionBorderColor: colors.colorD0E3FF,
    primaryColor: colors.primary,
    typeMessageBgColor: colors.colorEDF1F6,
    completedMessageStyle: inter500MediumBoldTextStyle.copyWith(color: colors.color081F5C, fontSize: font_33),
    creditedStyle: inter400RegularTextStyle.copyWith(color: colors.color081F5C, fontSize: font_24),
    sliderLabelStyle: inter500MediumBoldTextStyle.copyWith(color: colors.black, fontSize: font_14),
  );

  @override
  SearchResultsStyle get searchResultsStyle => SearchResultsStyle(
    headerTextStyle: inter600SemiBoldTextStyle.copyWith(fontSize: font_16),
    cityTextStyle: inter400RegularTextStyle.copyWith(fontSize: font_14, color: colors.color6E6E73),
    addressTextStyle: inter400RegularTextStyle.copyWith(fontSize: font_12, color: colors.color8C8C8C),
    starIconColor: colors.colorFFFF00,
    ratingTextStyle: inter600SemiBoldTextStyle.copyWith(fontSize: font_14),
    priceTextStyle: inter600SemiBoldTextStyle.copyWith(fontSize: font_18, color: colors.color081F5C),
    cardShadowColor: colors.black.withValues(alpha: 0.08),
  );
}
