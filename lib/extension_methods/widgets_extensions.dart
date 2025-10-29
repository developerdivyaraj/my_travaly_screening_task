import 'package:my_travaly_screening_task/my_travaly.dart';

extension SizeBoxExtension on num {
  /// Returns a `SizedBox` with height equal to the given number.
  SizedBox get height => SizedBox(height: toDouble());

  /// Returns a `SizedBox` with width equal to the given number.
  SizedBox get width => SizedBox(width: toDouble());
}

extension FadeSlideExtension on Widget {
  Widget fadeSlide({double delay = zero}) {
    return animate(delay: Duration(milliseconds: (delay * delayDuration500double).round()))
        .fadeIn(duration: const Duration(milliseconds: delayDuration500int), curve: Curves.easeIn)
        .slideY(begin: -defaultSlideY, end: zero, duration: const Duration(milliseconds: delayDuration500int), curve: Curves.easeOut);
  }
}
