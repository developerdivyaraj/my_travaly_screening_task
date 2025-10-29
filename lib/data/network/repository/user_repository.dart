import 'package:my_travaly_screening_task/my_travaly.dart';

/// User related all api will be done here
class UserRepository extends ApiService {
  // Static instance of the class
  static final UserRepository instance = UserRepository._internal();

  // Private constructor
  UserRepository._internal();

  // Factory method to return the same instance
  factory UserRepository() => instance;

  Future<Either<ErrorDetailWrapper, String>?> registerDevice({required Map<String, dynamic> deviceRegister}) async {
    final body = {'action': 'deviceRegister', 'deviceRegister': deviceRegister};

    // Static token header required by the API
    final headers = {'authtoken': AppConst.hotelApiToken, 'Content-Type': 'application/json'};

    final response = await postMethod<Map<String, dynamic>>(ApiClient.deviceRegister(), body, headers: headers, withFullResponse: true);

    return response?.fold((l) => Left(l), (r) {
      final data = r.responseData;
      if (data is Map && data['visitorToken'] is String) {
        return Right(data['visitorToken'] as String);
      }
      return Left(ErrorDetailWrapper(code: r.statusCode ?? 0, message: r.message ?? 'Invalid response'));
    });
  }
}
