import 'package:my_travaly_screening_task/my_travaly.dart';

class ErrorDetailWrapper {
  List<ErrorDetail>? errors;
  String? _message;
  int? code;

  ErrorDetailWrapper({this.errors, String? message, this.code}) : _message = message;

  ErrorDetailWrapper.fromJson(Map<String, dynamic> json) {
    code = json['statusCode']?.toString().toInt;
    _message = json['message'];
    if (json['errors'] != null && json['errors'] is List) {
      errors = <ErrorDetail>[];
      json['errors'].forEach((v) {
        errors!.add(ErrorDetail.fromJson(v));
      });
    }
  }

  String? get errorMessage => _message ?? errors?.map((e) => e.message).join(', ');

  set message(String? message) => _message = message;
}

/// Class to handle detailed error information
class ErrorDetail {
  String? message;
  int? code;
  String? sqlMessage;
  String? sql;
  List<String>? stack;

  ErrorDetail({this.message, this.code, this.sqlMessage, this.sql, this.stack});

  ErrorDetail.fromJson(Map<String, dynamic> json) {
    message = json['message'];
    code = json['code']?.toString().toInt;
    sqlMessage = json['sqlMessage'];
    sql = json['sql'];

    if (json['stack'] != null && json['stack'] is List) {
      stack = List<String>.from(json['stack']);
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['message'] = message;
    if (code != null) data['code'] = code;
    if (sqlMessage != null) data['sqlMessage'] = sqlMessage;
    if (sql != null) data['sql'] = sql;
    if (stack != null) data['stack'] = stack;
    return data;
  }

  @override
  String toString() {
    return 'ErrorDetail{message: $message, code: $code}';
  }
}
