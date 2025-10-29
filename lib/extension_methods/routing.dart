import 'package:my_travaly_screening_task/my_travaly.dart';

extension GetXRouteData on GetInterface {
  Map<RoutesData, dynamic>? get routesData => Get.arguments as Map<RoutesData, dynamic>?;
}

enum RoutesData { screenType, formUrlData, formStatus }

class RouteParam {
  RouteParam._();

  static const String videoUrl = 'videoUrl';
  static const String surveyData = 'surveyData';
  static const String isSurveyCompleted = 'isSurveyCompleted';
  static const String isProfileUpdated = 'isProfileUpdated';
  static const String surveyId = 'surveyId';
  static const String question = 'question';
  static const String answer = 'answer';

}
