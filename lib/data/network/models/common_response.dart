import 'package:my_travaly_screening_task/my_travaly.dart';

/// Common response model
class CommonResponse<T> {
  int? statusCode;
  String? message;
  dynamic responseData;
  List<ErrorDetail>? errors;
  bool success = false;
  int? total;
  int? page;
  int? limit;
  int? totalPages;

  CommonResponse({
    this.statusCode,
    this.message,
    this.responseData,
    this.errors,
    this.success = false,
    this.total,
    this.page,
    this.limit,
    this.totalPages,
  });

  bool get isSuccess => success || statusCode == 200 || statusCode == 201;

  bool get isTokenExpired => statusCode == 401;

  bool get isNotFound => statusCode == 404;

  CommonResponse.fromJson(Map<String, dynamic> json) {
    success = json['success'] ?? json['status'] ?? false;
    statusCode = (json['statusCode'] ?? json['responseCode'])?.toString().toInt;

    // Handle errors if present
    if (json.containsKey('errors') && json['errors'] != null) {
      errors = <ErrorDetail>[];
      if (json['errors'] is List) {
        json['errors'].forEach((error) {
          errors!.add(ErrorDetail.fromJson(error));
        });
      }
    } else {
      try {
        message = json['message'] ?? json['data']['message'];
      } catch (e) {
        message = '';
      }
    }

    // Handle data if present
    if (json.containsKey('data') && json['data'] != null) {
      if ((json['data'] is Map) && (json['data'] as Map).containsKey('result') && json['data']['result'] != null) {
        responseData = getResponseData(json['data']['result']);
      } else {
        responseData = getResponseData(json['data']);
      }
    }

    // Set appropriate message from errors if not already set
    if (message == null && errors != null && errors!.isNotEmpty) {
      message = errors!.map((error) => error.message).join(', ');
    }
    total = json['total'];
    page = json['page'];
    limit = json['limit'];
    totalPages = json['totalPages'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['success'] = success;
    data['statusCode'] = statusCode;
    data['message'] = message;

    if (responseData != null) {
      data['data'] = responseData is List ? responseData.map((item) => item.toJson()).toList() : responseData.toJson();
    }

    if (errors != null) {
      data['errors'] = errors!.map((error) => error.toJson()).toList();
    }
    data['total'] = total;
    data['page'] = page;
    data['limit'] = limit;
    data['totalPages'] = totalPages;

    return data;
  }

  @override
  String toString() {
    return 'CommonResponse{success: $success, statusCode: $statusCode, message: $message, responseData: $responseData, errors: $errors, total: $total, page: $page, limit: $limit, totalPages: $totalPages}';
  }

  /// To get response data either in list or models
  dynamic getResponseData(dynamic json) {
    if (json is List) {
      List<T> list = [];
      for (var element in json) {
        list.add(getModelValue(element));
      }
      return list;
    } else {
      return getModelValue(json);
    }
  }

  /// To retrieve generic specific model value from json
  dynamic getModelValue(dynamic json) {
    switch (T) {
      case const (UserResponse):
        return UserResponse.fromJson(json);

      case const (RefreshTokenModel):
        return RefreshTokenModel.fromJson(json);

      //HotelModel
      case const (HotelModel):
        return HotelModel.fromJson(json);

      case const (Map<String, dynamic>):
        return json;

      case const (String):
        return json.toString();

      default:
        throw SmartException(message: 'Specific model retrieve error.....', code: 0);
    }
  }

  /// Create a CommonResponse from an error
  static CommonResponse<T> fromError<T>(dynamic error) {
    // Handle SQL errors or other structured errors
    if (error is Map<String, dynamic>) {
      return CommonResponse<T>.fromJson(error);
    }

    // Handle simple string errors or exceptions
    return CommonResponse<T>(statusCode: 500, message: error.toString(), success: false);
  }
}
