class SmartException implements Exception {
  final String message;
  final int code;

  SmartException({required this.message, required this.code});

  @override
  String toString() {
    return 'SmartException{message: $message, code: $code}';
  }
}
