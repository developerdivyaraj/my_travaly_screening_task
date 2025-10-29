import 'package:my_travaly_screening_task/my_travaly.dart';
import 'dart:developer' as smart_logger;
import 'package:http/http.dart' as http;

/// ApiService class implements ApiProvider interface to handle all HTTP requests
/// This service provides methods for GET, POST, PUT, PATCH, DELETE and multipart requests
/// with appropriate error handling and authentication management
class ApiService implements ApiProvider {
  /// Returns common headers for API requests, including authentication tokens
  ///
  /// @param additionalHeaders Optional headers to merge with common headers
  /// @return Map of HTTP headers with authentication tokens if available
  Map<String, String> _getCommonHeaders({Map<String, String>? additionalHeaders}) {
    // Get stored authentication tokens
    String? token = StorageManager.instance.getAuthToken();

    // Create base headers map with content type and tokens
    Map<String, String> headers = {
      'Content-Type': 'application/json',
      if (token.isNotNullNorEmpty) HttpHeaders.authorizationHeader: 'Bearer $token',
    };

    // Add any additional headers i f provided
    if (additionalHeaders != null) {
      headers.addAll(additionalHeaders);
    }

    return headers;
  }

  /// Return curl command for API requests
  String _generateCurlCommand({required String method, required Uri uri, required Map<String, String> headers, dynamic body}) {
    final buffer = StringBuffer();

    buffer.write('curl -X $method');

    headers.forEach((key, value) {
      buffer.write(' -H "$key: $value"');
    });

    if (body != null) {
      final bodyString = body is String ? body : jsonEncode(body);
      buffer.write(" -d '${bodyString.replaceAll("'", "\\'")}'");
    }

    buffer.write(' "$uri"');
    return buffer.toString();
  }

  /// Core method to send HTTP requests using the http package
  /// Handles internet connectivity check, request preparation, and response parsing
  ///
  /// @param method The HTTP method type (_ApiType enum)
  /// @param url The API endpoint URL
  /// @param query Optional query parameters
  /// @param body Optional request body
  /// @param headers Optional additional headers
  /// @param withFullResponse Whether to return full response or just response data
  /// @return Either an error wrapper or the response data/full response
  Future<Either<ErrorDetailWrapper, dynamic>?> _sendRequest<T>(
    _ApiType method,
    String url, {
    Map<String, dynamic>? query,
    dynamic body,
    Map<String, String>? headers,
    bool withFullResponse = false,
    int retryCount = 0,
    bool showLoader = false,
  }) async {
    try {
      if (showLoader) AppController.instance.showLoading(true);

      // Check internet connectivity before making request
      if (!await ConnectivityManager().checkInternet()) {
        return Left(ErrorDetailWrapper(code: 0, message: LocaleKeys.checkInternet.tr));
      }

      // Build full URL with query parameters if provided
      final Uri uri = Uri.parse(url).replace(queryParameters: query);

      // Log request details for debugging
      smart_logger.log(
        'Request URL: $uri method: ${method.toString().split('.').last} headers: ${_getCommonHeaders(additionalHeaders: headers)} Body: ${body != null ? jsonEncode(body) : 'null'} Query: ${jsonEncode(query)}',
      );

      // Prepare request headers
      final requestHeaders = _getCommonHeaders(additionalHeaders: headers);
      final curl = _generateCurlCommand(method: method.name.toUpperCase(), uri: uri, headers: requestHeaders, body: body);

      smart_logger.log('CURL: $curl');
      // Initialize response variable
      http.Response response;

      // Send request based on HTTP method type
      switch (method) {
        case _ApiType.get:
          response = await http.get(uri, headers: requestHeaders);
          break;
        case _ApiType.post:
          response = await http.post(uri, headers: requestHeaders, body: body != null ? jsonEncode(body) : null);
          break;
        case _ApiType.put:
          response = await http.put(uri, headers: requestHeaders, body: body != null ? jsonEncode(body) : null);
          break;
        case _ApiType.patch:
          response = await http.patch(uri, headers: requestHeaders, body: body != null ? jsonEncode(body) : null);
          break;
        case _ApiType.delete:
          response = await http.delete(uri, headers: requestHeaders, body: body != null ? jsonEncode(body) : null);
          break;
      }

      // Log response details for debugging
      smart_logger.log('Request URL: $uri Response: ${response.body} StatusCode: ${response.statusCode}');

      // Parse response body into JSON
      final json = jsonDecode(response.body);
      final commonResponse = CommonResponse<T>.fromJson(json);

      if (commonResponse.isNotFound) {
        StorageManager.instance.clearSession();
        Get.offAllNamed(AppRoutes.loginPage);
      }

      // Handle token expiration with automatic token regeneration //commonResponse.isTokenExpired &&
      if (commonResponse.isTokenExpired && StorageManager.instance.getUserDetails()?.refreshToken != null) {
        // Attempt to regenerate the authentication token
      }

      // Return response data based on success and desired format
      return commonResponse.isSuccess
          ? withFullResponse
                ? Right(commonResponse) // Return full response object
                : Right(commonResponse.responseData) // Return just the data portion
          : Left(ErrorDetailWrapper.fromJson(json)); // Return error details
    } on SmartException catch (e) {
      // Handle application-specific exceptions
      return Left(ErrorDetailWrapper(code: e.code, message: e.message));
    } catch (e) {
      // Handle unexpected errors
      return Left(ErrorDetailWrapper(code: 0, message: LocaleKeys.somethingWrong.tr));
    } finally {
      if (showLoader) AppController.instance.showLoading(false);
    }
  }

  /// Performs an HTTP GET request
  ///
  /// @param url The API endpoint URL
  /// @param query Optional query parameters
  /// @param headers Optional additional headers
  /// @param withFullResponse Whether to return full response or just response data
  /// @return Either an error wrapper or the response data/full response
  @override
  Future<Either<ErrorDetailWrapper, dynamic>?> getMethod<T>(
    String url, {
    Map<String, dynamic>? query,
    Map<String, String>? headers,
    bool withFullResponse = false,
    bool showLoader = false,
  }) async {
    return _sendRequest<T>(_ApiType.get, url, query: query, headers: headers, withFullResponse: withFullResponse, showLoader: showLoader);
  }

  /// Performs an HTTP POST request
  ///
  /// @param url The API endpoint URL
  /// @param body The request body
  /// @param headers Optional additional headers
  /// @param withFullResponse Whether to return full response or just response data
  /// @return Either an error wrapper or the response data/full response
  @override
  Future<Either<ErrorDetailWrapper, dynamic>?> postMethod<T>(
    String url,
    dynamic body, {
    Map<String, String>? headers,
    bool withFullResponse = false,
    Map<String, dynamic>? query,
    bool showLoader = false,
  }) async {
    return _sendRequest<T>(
      _ApiType.post,
      url,
      body: body,
      headers: headers,
      withFullResponse: withFullResponse,
      query: query,
      showLoader: showLoader,
    );
  }

  /// Performs an HTTP PUT request
  ///
  /// @param url The API endpoint URL
  /// @param body The request body
  /// @param headers Optional additional headers
  /// @param withFullResponse Whether to return full response or just response data
  /// @return Either an error wrapper or the response data/full response
  @override
  Future<Either<ErrorDetailWrapper, dynamic>?> putMethod<T>(
    String url,
    dynamic body, {
    Map<String, String>? headers,
    bool withFullResponse = false,
    bool showLoader = false,
  }) async {
    return _sendRequest<T>(_ApiType.put, url, body: body, headers: headers, withFullResponse: withFullResponse, showLoader: showLoader);
  }

  /// Performs an HTTP PUT request (alias for putMethod)
  ///
  /// @param url The API endpoint URL
  /// @param body The request body
  /// @param headers Optional additional headers
  /// @param withFullResponse Whether to return full response or just response data
  /// @return Either an error wrapper or the response data/full response
  @override
  Future<Either<ErrorDetailWrapper, dynamic>?> updateMethod<T>(
    String url,
    dynamic body, {
    Map<String, String>? headers,
    bool withFullResponse = false,
    bool showLoader = false,
  }) async {
    return _sendRequest<T>(_ApiType.patch, url, body: body, headers: headers, withFullResponse: withFullResponse, showLoader: showLoader);
  }

  /// Performs an HTTP DELETE request
  ///
  /// @param url The API endpoint URL
  /// @param body Optional request body
  /// @param query Optional query parameters
  /// @param withFullResponse Whether to return full response or just response data
  /// @return Either an error wrapper or the response data/full response
  @override
  Future<Either<ErrorDetailWrapper, dynamic>?> deleteMethod<T>(
    String url, {
    Map<String, dynamic>? body,
    Map<String, dynamic>? query,
    bool withFullResponse = false,
    bool showLoader = false,
  }) async {
    return _sendRequest<T>(_ApiType.delete, url, body: body, query: query, withFullResponse: withFullResponse, showLoader: showLoader);
  }

  /// Performs a multipart POST request to upload files
  ///
  /// @param url The API endpoint URL
  /// @param body The form fields as key-value pairs
  /// @param headers Optional additional headers
  /// @param query Optional query parameters
  /// @param files Optional list of files to upload
  /// @param withFullResponse Whether to return full response or just response data
  /// @return Either an error wrapper or the response data/full response
  @override
  Future<Either<ErrorDetailWrapper, dynamic>?> postMultipartMethod<T>(
    String url,
    Map<String, dynamic> body, {
    Map<String, String>? headers,
    Map<String, dynamic>? query,
    List<ModelMultiPartFile>? files,
    bool withFullResponse = false,
    bool showLoader = false,
  }) async {
    try {
      if (showLoader) AppController.instance.showLoading(true);

      // Check internet connectivity
      if (!await ConnectivityManager().checkInternet()) {
        return Left(ErrorDetailWrapper(code: 0, message: LocaleKeys.checkInternet.tr));
      }

      // Build full URL with query parameters
      final Uri uri = Uri.parse(url).replace(queryParameters: query);

      // Create multipart request for file upload
      var request = http.MultipartRequest('POST', uri);

      // Add headers to the request
      final requestHeaders = _getCommonHeaders(additionalHeaders: headers);
      request.headers.addAll(requestHeaders);

      // Add form fields to the request
      if (body.isNotEmpty) {
        body.forEach((key, value) {
          request.fields[key] = value.toString();
        });
      }

      // Add files to the request if provided
      if (files != null && files.isNotEmpty) {
        for (final file in files) {
          // Create MultipartFile from the file path
          final httpFile = await http.MultipartFile.fromPath('files', file.filePath, filename: file.filePath.split('/').last);
          request.files.add(httpFile);

          // Add API keys from files to headers if needed
          if (file.apiKey.isNotEmpty) {
            request.headers['X-API-KEY'] = file.apiKey;
          }
        }
      }

      // Send the multipart request
      final streamedResponse = await request.send();
      final response = await http.Response.fromStream(streamedResponse);

      // Log response for debugging
      smart_logger.log('Request URL: $uri Response: ${response.body} StatusCode: ${response.statusCode}');

      // Parse response
      final json = jsonDecode(response.body);
      final commonResponse = CommonResponse<T>.fromJson(json);

      // Return response data based on success and desired format
      return commonResponse.isSuccess
          ? withFullResponse
                ? Right(commonResponse) // Return full response object
                : Right(commonResponse.responseData) // Return just the data portion
          : Left(ErrorDetailWrapper.fromJson(json)); // Return error details
    } catch (e) {
      // Handle any exceptions
      return Left(ErrorDetailWrapper(code: 500, message: LocaleKeys.somethingWrong.tr));
    } finally {
      if (showLoader) AppController.instance.showLoading(false);
    }
  }

  /// Performs a multipart PUT request to update files
  ///
  /// @param url The API endpoint URL
  /// @param body The form fields as key-value pairs
  /// @param headers Optional additional headers
  /// @param query Optional query parameters
  /// @param files Optional list of files to upload
  /// @param withFullResponse Whether to return full response or just response data
  /// @return Either an error wrapper or the response data/full response
  @override
  Future<Either<ErrorDetailWrapper, dynamic>?> updateMultipartMethod<T>(
    String url,
    Map<String, dynamic> body, {
    Map<String, String>? headers,
    Map<String, dynamic>? query,
    List<ModelMultiPartFile>? files,
    bool withFullResponse = false,
    bool showLoader = false,
  }) async {
    try {
      if (showLoader) AppController.instance.showLoading(true);

      // Check internet connectivity
      if (!await ConnectivityManager().checkInternet()) {
        return Left(ErrorDetailWrapper(code: 0, message: LocaleKeys.checkInternet.tr));
      }

      // Build full URL with query parameters
      final Uri uri = Uri.parse(url).replace(queryParameters: query);

      // Create multipart request with PUT method
      var request = http.MultipartRequest('PUT', uri);

      // Add headers to the request
      final requestHeaders = _getCommonHeaders(additionalHeaders: headers);
      request.headers.addAll(requestHeaders);

      // Add form fields to the request
      if (body.isNotEmpty) {
        body.forEach((key, value) {
          request.fields[key] = value.toString();
        });
      }

      // Add files to the request if provided
      if (files != null && files.isNotEmpty) {
        for (final file in files) {
          // Note: Here the field name is set to the apiKey of the file
          // This is different from postMultipartMethod where the field name is 'files'
          final httpFile = await http.MultipartFile.fromPath(file.apiKey, file.filePath, filename: file.filePath.split('/').last);
          request.files.add(httpFile);
        }
      }

      // Send the multipart request
      final streamedResponse = await request.send();
      final response = await http.Response.fromStream(streamedResponse);

      // Log response for debugging
      smart_logger.log('Request URL: $uri Response: ${response.body} StatusCode: ${response.statusCode}');

      // Parse response
      final json = jsonDecode(response.body);
      final commonResponse = CommonResponse<T>.fromJson(json);

      // Return response data based on success and desired format
      return commonResponse.isSuccess
          ? withFullResponse
                ? Right(commonResponse) // Return full response object
                : Right(commonResponse.responseData) // Return just the data portion
          : Left(ErrorDetailWrapper.fromJson(json)); // Return error details
    } catch (e) {
      // Handle any exceptions
      return Left(ErrorDetailWrapper(code: 500, message: LocaleKeys.somethingWrong.tr));
    } finally {
      if (showLoader) AppController.instance.showLoading(false);
    }
  }
}

/// Enum representing the different HTTP request methods
/// Used internally by the _sendRequest method
enum _ApiType { get, post, put, patch, delete }

/// Model class for representing a file to be uploaded in multipart requests
/// Contains the file path and the API key to be used as the field name
class ModelMultiPartFile {
  /// The path to the file on the device
  String filePath;

  /// The API key/field name to be used for this file in the request
  String apiKey;

  /// Constructor for ModelMultiPartFile
  ModelMultiPartFile({required this.filePath, required this.apiKey});
}
