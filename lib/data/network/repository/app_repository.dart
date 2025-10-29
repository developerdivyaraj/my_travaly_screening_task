import 'package:my_travaly_screening_task/my_travaly.dart';

class AppRepository extends ApiService {
  // Singleton instance of AppRepository
  static final AppRepository instance = AppRepository._internal();

  // Private constructor for singleton
  AppRepository._internal();

  // Singleton factory for AppRepository
  factory AppRepository() => instance;

  Future<Either<ErrorDetailWrapper, List<HotelModel>>?> getPopularStays({
    required int limit,
    required String entityType,
    required Map<String, dynamic> filter,
    required String currency,
    int page = 1,
  }) async {
    final visitorToken = StorageManager.instance.getVisitorToken();
    if (visitorToken == null) {
      return Left(ErrorDetailWrapper(code: 0, message: 'Visitor token not found'));
    }

    final body = {
      'action': 'popularStay',
      'popularStay': {'limit': limit, 'page': page, 'entityType': entityType, 'filter': filter, 'currency': currency},
    };

    final headers = {'authtoken': AppConst.hotelApiToken, 'visitortoken': visitorToken, 'Content-Type': 'application/json'};

    final response = await postMethod<Map<String, dynamic>>(ApiClient.deviceRegister(), body, headers: headers, withFullResponse: true);

    return response?.fold((l) => Left(l), (r) {
      final data = r.responseData;
      // Handle both cases: already parsed List<HotelModel> or raw List<Map>
      if (data is List<HotelModel>) {
        return Right(data);
      }
      if (data is List) {
        final List<HotelModel> hotels = data.map((item) => HotelModel.fromJson(item as Map<String, dynamic>)).toList();
        return Right(hotels);
      }
      return Left(ErrorDetailWrapper(code: r.statusCode ?? 0, message: r.message ?? 'Invalid response'));
    });
  }

  Future<Either<ErrorDetailWrapper, List<CurrencyModel>>?> getCurrencyList({String baseCode = 'INR'}) async {
    final visitorToken = StorageManager.instance.getVisitorToken();
    if (visitorToken == null) {
      return Left(ErrorDetailWrapper(code: 0, message: 'Visitor token not found'));
    }

    final body = {
      'action': 'getCurrencyList',
      'getCurrencyList': {'baseCode': baseCode},
    };

    final headers = {'authtoken': '71523fdd8d26f585315b4233e39d9263', 'visitortoken': visitorToken, 'Content-Type': 'application/json'};

    final response = await postMethod<Map<String, dynamic>>(ApiClient.deviceRegister(), body, headers: headers, withFullResponse: true);

    return response?.fold((l) => Left(l), (r) {
      final data = r.responseData;
      if (data is Map && data['currencyList'] is List) {
        final List<CurrencyModel> currencies = (data['currencyList'] as List)
            .map((item) => CurrencyModel.fromJson(item as Map<String, dynamic>))
            .toList();
        return Right(currencies);
      }
      return Left(ErrorDetailWrapper(code: r.statusCode ?? 0, message: r.message ?? 'Invalid response'));
    });
  }

}
