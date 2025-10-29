import 'package:my_travaly_screening_task/my_travaly.dart';

extension ListExtensions<T> on List<T> {
  T get randomValue {
    return this[Random().nextInt(length)];
  }
}

extension NullListExtensions on List? {
  /// Returns `true` if this string is `null` or empty.
  bool get isNullOrEmpty {
    return this?.isEmpty ?? true;
  }

  /// Returns `true` if this string is not `null` and not empty.
  bool get isNotNullNorEmpty {
    return this?.isNotEmpty ?? false;
  }
}
