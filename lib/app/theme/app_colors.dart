import 'package:my_travaly_screening_task/my_travaly.dart';

AppColor colors(BuildContext context) => Theme.of(context).colors;

/// To get Light and dark mode.[AppThemes]
class AppThemes {
  late ThemeData selectedColor;
  AppColor appColor = AppColor(
    primary: Color(0xFFFF6F61), // Brand coral color
    white: Color(0xFFFFFFFF),
    transparent: Color(0x00000000),
    colorF65D3C: Color(0xFFF65D3C),
    brandCoral: Color(0xFFFF6F61),
    color303538: Color(0xFF303538),
    colorD3DAE0: Color(0xFFD3DAE0),
    colorF7F9FA: Color(0xFFF7F9FA),
    color8C8C8C: Color(0xFF8C8C8C),
    colorC5DEEB: Color(0xFFC5DEEB),
    black: Color(0xFF000000),
    color0CF52B: Color(0xFF0CF52B),
    color1D1D1F: Color(0xFF1D1D1F),
    colorF5F5F7: Color(0xFFF5F5F7),
    colorF5F5F5: Color(0xFFF5F5F5),
    color424245: Color(0xFF424245),
    colorD2D2D7: Color(0xFFD2D2D7),
    color911CD2: Color(0xFF911CD2),
    colorFF0000: Color(0xFFFF0000),
    colorFFFF00: Color(0xFFFFFF00),
    color1546E3: Color(0xFF1546E3),
    color34C759: Color(0xFF34C759),
    color6E6E73: Color(0xFF6E6E73),
    color30D158: Color(0xFF30D158),
    color231F20: Color(0xFF231F20),
    colorEEEAE5: Color(0xFFEEEAE5),
    colorB3866F: Color(0xFFB3866F),
    colorF5F2EF: Color(0xFFF5F2EF),
    colorF2E6DF: Color(0xFFF2E6DF),
    colorFFBF9F: Color(0xFFFFBF9F),
    colorEFF7FF: Color(0xFFEFF7FF),
    colorFF333A: Color(0xFFFF333A),
    color4195F6: Color(0xFF4195F6),
    colorD5D5DD: Color(0xFFD5D5DD),
    colorAFB2B8: Color(0xFFAFB2B8),
    color667085: Color(0xFF667085),
    color222222: Color(0xFF222222),
    color18152B: Color(0xFF18152B),
    colorE7E9F2: Color(0xFFE7E9F2),
    color101828: Color(0xFF101828),
    colorF5F7FB: Color(0xFFF5F7FB),
    color1C1F26: Color(0xFF1C1F26),
    colorE68646: Color(0xFFE68646),
    color2A8523: Color(0xFF2A8523),
    colorE64686: Color(0xFFE64686),
    colorD3F2F2: Color(0xFFD3F2F2),
    color006666: Color(0xFF006666),
    colorF4F4F4: Color(0xFFF4F4F4),
    color2D264B: Color(0xFF2D264B),
    color898989: Color(0xFF898989),
    colorF8F7F7: Color(0xFFF8F7F7),
    colorF6F8F9: Color(0xFFF6F8F9),
    colorD9D9D9: Color(0xFFD9D9D9),
    color047857: Color(0xFF047857),
    colorD92D20: Color(0xFFD92D20),
    colorD0D5DD: Color(0xFFD0D5DD),
    color344054: Color(0xFF344054),
    colorDDDDDD: Color(0xFFDDDDDD),
    colorE64646: Color(0xFFE64646),
    color827D7D: Color(0xFF827D7D),
    color191D23: Color(0xFF191D23),
    color808080: Color(0xFF808080),
    colorFAFCFF: Color(0xFFFAFCFF),
    color081F5C: Color(0xFF081F5C),
    color070113: Color(0xFF070113),
    color363636: Color(0xFF363636),
    colorE7ECEF: Color(0xFFE7ECEF),
    color21282F: Color(0xFF21282F),
    colorD0E3FF: Color(0xFFD0E3FF),
    colorFF7B7B: Color(0xFFFF7B7B),
    colorCEF9EC: Color(0xFFCEF9EC),
    colorF5F5F6: Color(0xFFF5F5F6),
    colorEDF1F6: Color(0xFFEDF1F6),
    colorD6E9FF: Color(0xFFD6E9FF),
    color1A9ACDFA: Color(0x1A9ACDFA),
  );

  ThemeData light({MaterialColor? theme}) {
    return ThemeData(
      useMaterial3: true,
      primaryColor: appColor.primary,
      scaffoldBackgroundColor: appColor.white,
      dividerTheme: DividerThemeData(color: appColor.colorD3DAE0, space: 1.h),
      colorScheme: ColorScheme.fromSeed(seedColor: appColor.primary, primary: appColor.primary),
      tabBarTheme: TabBarThemeData(indicatorColor: appColor.primary),
      textSelectionTheme: TextSelectionThemeData(
        selectionHandleColor: appColor.primary,
        cursorColor: appColor.primary,
        selectionColor: appColor.primary,
      ),
    )..addThemeConfig(appColor);
  }

  ThemeData dark({MaterialColor? theme}) {
    return ThemeData(
      useMaterial3: true,
      primaryColor: appColor.primary,
      scaffoldBackgroundColor: appColor.white,
      dividerTheme: DividerThemeData(color: appColor.colorD3DAE0, space: 1.h),
      colorScheme: ColorScheme.fromSeed(seedColor: appColor.primary),
      textSelectionTheme: TextSelectionThemeData(
        selectionHandleColor: appColor.primary,
        cursorColor: appColor.primary,
        selectionColor: appColor.primary,
      ),
    )..addThemeConfig(appColor);
  }
}

class AppColor {
  final Color primary;
  final Color white;
  final Color black;
  final Color transparent;
  final Color colorF65D3C;
  final Color brandCoral;
  final Color color303538;
  final Color colorD3DAE0;
  final Color colorF7F9FA;
  final Color color8C8C8C;
  final Color colorC5DEEB;
  final Color color0CF52B;
  final Color color1D1D1F;
  final Color colorF5F5F7;
  final Color colorF5F5F5;
  final Color color424245;
  final Color colorD2D2D7;
  final Color color911CD2;
  final Color colorFF0000;
  final Color color1546E3;
  final Color colorFFFF00;
  final Color color34C759;
  final Color color6E6E73;
  final Color color30D158;
  final Color color231F20;
  final Color colorEEEAE5;
  final Color colorB3866F;
  final Color colorF5F2EF;
  final Color colorF2E6DF;
  final Color colorFFBF9F;
  final Color colorEFF7FF;
  final Color colorFF333A;
  final Color color4195F6;
  final Color colorD5D5DD;
  final Color colorAFB2B8;
  final Color color667085;
  final Color color222222;
  final Color color18152B;
  final Color colorE7E9F2;
  final Color colorF5F7FB;
  final Color color1C1F26;
  final Color colorE68646;
  final Color color2A8523;
  final Color colorE64686;
  final Color color101828;
  final Color colorD3F2F2;
  final Color color006666;
  final Color colorF4F4F4;
  final Color color2D264B;
  final Color color898989;
  final Color colorF8F7F7;
  final Color colorF6F8F9;
  final Color colorD9D9D9;
  final Color color047857;
  final Color colorD92D20;
  final Color colorD0D5DD;
  final Color color344054;
  final Color colorDDDDDD;
  final Color colorE64646;
  final Color color827D7D;
  final Color color191D23;
  final Color color808080;
  final Color colorFAFCFF;
  final Color color081F5C;
  final Color color070113;
  final Color color363636;
  final Color colorE7ECEF;
  final Color color21282F;
  final Color colorD0E3FF;
  final Color colorFF7B7B;
  final Color colorCEF9EC;
  final Color colorF5F5F6;
  final Color colorEDF1F6;
  final Color colorD6E9FF;
  final Color color1A9ACDFA;

  const AppColor({
    required this.primary,
    required this.white,
    required this.colorF65D3C,
    required this.brandCoral,
    required this.color303538,
    required this.colorD3DAE0,
    required this.colorF7F9FA,
    required this.color8C8C8C,
    required this.colorC5DEEB,
    required this.transparent,
    required this.black,
    required this.color0CF52B,
    required this.color1D1D1F,
    required this.colorF5F5F7,
    required this.color424245,
    required this.colorD2D2D7,
    required this.color911CD2,
    required this.colorFF0000,
    required this.color1546E3,
    required this.colorFFFF00,
    required this.color34C759,
    required this.color6E6E73,
    required this.color30D158,
    required this.color231F20,
    required this.colorEEEAE5,
    required this.colorB3866F,
    required this.colorF5F2EF,
    required this.colorF2E6DF,
    required this.colorFFBF9F,
    required this.colorEFF7FF,
    required this.colorFF333A,
    required this.color4195F6,
    required this.colorD5D5DD,
    required this.colorAFB2B8,
    required this.color667085,
    required this.color222222,
    required this.color18152B,
    required this.colorE7E9F2,
    required this.colorF5F7FB,
    required this.color1C1F26,
    required this.colorE68646,
    required this.color2A8523,
    required this.colorE64686,
    required this.color101828,
    required this.colorD3F2F2,
    required this.color006666,
    required this.colorF4F4F4,
    required this.color2D264B,
    required this.colorF5F5F5,
    required this.color898989,
    required this.colorF8F7F7,
    required this.colorF6F8F9,
    required this.colorD9D9D9,
    required this.color047857,
    required this.colorD92D20,
    required this.colorD0D5DD,
    required this.color344054,
    required this.colorDDDDDD,
    required this.colorE64646,
    required this.color827D7D,
    required this.color191D23,
    required this.color808080,
    required this.colorFAFCFF,
    required this.color081F5C,
    required this.color070113,
    required this.color363636,
    required this.colorE7ECEF,
    required this.color21282F,
    required this.colorD0E3FF,
    required this.colorFF7B7B,
    required this.colorCEF9EC,
    required this.colorF5F5F6,
    required this.colorEDF1F6,
    required this.colorD6E9FF,
    required this.color1A9ACDFA,
  });
}

extension ThemeDataExtensions on ThemeData {
  static final Map<InputDecorationThemeData, AppColor> _colors = {};

  void addThemeConfig(AppColor theme) {
    _colors[inputDecorationTheme] = theme;
  }

  static AppColor? empty;

  // AppThemeData get  theme => _themeData[inputDecorationTheme] ?? AppThemeData.empty();
  AppColor get colors => _colors[inputDecorationTheme]!;
}
