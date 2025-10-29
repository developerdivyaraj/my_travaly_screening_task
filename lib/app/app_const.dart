import 'package:my_travaly_screening_task/my_travaly.dart';

class AppConst {
  AppConst._();

  static Size designSize = const Size(390, 844);
  static const double defaultScrollControlDisabledMaxHeightRatio = 9.0 / 16.0;
  static const String appName = 'Smart App';
  static const String themeDark = 'dark';
  static const String themeLight = 'light';
  static const String themeSystem = 'system';
  static const String googleApiKey = '';
  static const int otpLength = 4;
  static const String padding = "padding";
  static const String margin = "margin";
  static const String listStyleType = 'list-style-type';
  static const String listStylePosition = 'list-style-position';
  static const String color = "color";
  static const String htmlPaddingValue = '0 0 10px 0';
  static const String htmlColorValue = '#00000080';
  static const String htmlFontValue = '14px';
  static const String qualificationDescHtmlListPadding = '0 0 0 30px';
  static const String qualificationDescHtmlListColor = '#000000';
  static const String qualificationDescHtmlListFont = '16px';
  static const String qualificationDescULHtmlListMargin = '0 0 12px 0';
  static const String qualificationDescULHtmlListPadding = '0';
  static const String htmlLiKey = 'li';
  static const String htmlULKey = 'ul';
  static const String fontSize = "font-size";
  static const String english = "English";
  static const String arabic = "عربي";
  static const String englishCode = "en";
  static const String arabicCode = "ar";
  static const String pdf = "pdf";
  static const int limit = 10;

  static const String termsAndCondition = 'https://pub.dev/packages/webview_flutte';
  static const String privacyPolicy = 'https://inappwebview.dev/docs/debugging-webviews';

  static const String dummyProfileImage = 'https://i.ibb.co/MDs3bQcP/image.png';
  static const String appImageBaseUrl = 'https://tentpoll.bytestechnolab.net';

  static const int transitionDuration = 350;

  /// This is Indiki Api Key Need to Change
  static Country defaultCountry = Country.from(
    json: {
      "e164_cc": "966",
      "iso2_cc": "SA",
      "e164_sc": 0,
      "geographic": true,
      "level": 1,
      "name": "Saudi Arabia",
      "example": "512345678",
      "display_name": "Saudi Arabia (SA) [+966]",
      "full_example_with_plus_sign": "+966512345678",
      "display_name_no_e164_cc": "Saudi Arabia (SA)",
      "e164_key": "966-SA-0",
    },
  );

  static const String tempSelections = "tempSelections";

  // Hotel API Configuration
  static const String hotelApiBaseUrl = 'https://api.mytravaly.com/public/v1';
  static const String hotelApiToken = '71523fdd8d26f585315b4233e39d9263';

  // Google Sign In Configuration
  // For demo purposes - frontend only implementation
  // In production, replace with actual client IDs from Google Cloud Console
  static const String? googleSignInClientId = null; // Will use default config
  static const String? googleSignInServerClientId = "119542057504-p7gslhv31gh3hardpfkn8cn4dnoq12i4.apps.googleusercontent.com"; // Optional: For server-side auth
}
