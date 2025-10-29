import 'package:my_travaly_screening_task/my_travaly.dart';

/// Define own methods of all types of api's. Like., GET, POST..etc
abstract class ApiProvider {
  Future<Either<ErrorDetailWrapper, dynamic>?> getMethod<T>(
      String url, {
        Map<String, dynamic>? query,
        Map<String, String>? headers,
      });

  Future<Either<ErrorDetailWrapper, dynamic>?> postMethod<T>(
      String url,
      dynamic body, {
        Map<String, String>? headers,
      });

  Future<Either<ErrorDetailWrapper, dynamic>?> putMethod<T>(
      String url,
      dynamic body, {
        Map<String, String>? headers,
      });

  Future<Either<ErrorDetailWrapper, dynamic>?> updateMethod<T>(
      String url,
      dynamic body, {
        Map<String, String>? headers,
      });

  Future<Either<ErrorDetailWrapper, dynamic>?> deleteMethod<T>(
      String url, {
        Map<String, dynamic>? query,
      });

  Future<Either<ErrorDetailWrapper, dynamic>?> postMultipartMethod<T>(
      String url,
      Map<String, dynamic> body, {
        Map<String, String>? headers,
        List<ModelMultiPartFile>? files,
      });

  Future<Either<ErrorDetailWrapper, dynamic>?> updateMultipartMethod<T>(
      String url,
      Map<String, dynamic> body, {
        Map<String, String>? headers,
        List<ModelMultiPartFile>? files,
      });
}
