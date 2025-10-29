import 'package:my_travaly_screening_task/my_travaly.dart';

/// All routes for app pages are defined here
class AppRoutes {
  static const initialRoute = '/';
  static const loginPage = '/loginPage';
  static const signUpPage = '/signUpPage';
  static const googleSignInPage = '/googleSignIn';
  static const homePage = '/home';
  static const searchResultsPage = '/searchResults';
  static const profilePage = '/profile';

  static Route<dynamic> generateRoute(RouteSettings settings) {
    const transition = Transition.rightToLeft;
    const duration = Duration(milliseconds: AppConst.transitionDuration);

    printWrapped('\x1B[32m${'Navigating to ----> ${settings.name}'}\x1B[0m');

    switch (settings.name) {
      case AppRoutes.initialRoute:
        return GetPageRoute(
          routeName: AppRoutes.initialRoute,
          page: () => const SplashPage(),
          binding: SplashBinding(),
          settings: settings,
          transition: transition,
          transitionDuration: duration,
        );

      case AppRoutes.loginPage:
        return GetPageRoute(
          routeName: AppRoutes.loginPage,
          page: () => const LoginPage(),
          binding: LoginBinding(),
          settings: settings,
          transition: transition,
          transitionDuration: duration,
        );

      // case AppRoutes.googleSignInPage:
      //   return GetPageRoute(
      //     routeName: AppRoutes.googleSignInPage,
      //     page: () => const GoogleSignInPage(),
      //     binding: GoogleSignInBinding(),
      //     settings: settings,
      //     transition: transition,
      //     transitionDuration: duration,
      //   );

      case AppRoutes.homePage:
        return GetPageRoute(
          routeName: AppRoutes.homePage,
          page: () => const HomePage(),
          binding: HomeBinding(),
          settings: settings,
          transition: transition,
          transitionDuration: duration,
        );

      case AppRoutes.searchResultsPage:
        return GetPageRoute(
          routeName: AppRoutes.searchResultsPage,
          page: () => const SearchResultsPage(),
          binding: SearchResultsBinding(),
          settings: settings,
          transition: transition,
          transitionDuration: duration,
        );

      case AppRoutes.profilePage:
        return GetPageRoute(
          routeName: AppRoutes.profilePage,
          page: () => const ProfilePage(),
          binding: ProfileBinding(),
          settings: settings,
          transition: transition,
          transitionDuration: duration,
        );

      default:
        return GetPageRoute(
          page: () => Scaffold(body: Center(child: SmartText("Undefined route"))),
          transition: transition,
          transitionDuration: duration,
        );
    }
  }
}

/// Route argument keys
class AppRouteArgs {
  AppRouteArgs._();

  static const String query = 'query';
  static const String hotels = 'hotels';
}
