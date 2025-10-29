import 'package:my_travaly_screening_task/my_travaly.dart';

/// SmartViewBuilder<T>
/// A reusable widget that switches UI based on [SmartModel]'s RxStatus
/// Supports customizable loader, error, and empty states
class SmartViewBuilder<T> extends StatelessWidget {
  /// The model that holds both data and RxStatus
  final SmartModel<T> smartModel;

  /// Builder function when status is success and data is ready
  final Widget Function(T data) onSuccess;

  /// Optional custom loader
  final Widget? loader;

  /// Optional error builder
  final Widget Function(String error)? errorBuilder;

  /// Optional retry callback
  final VoidCallback? onRetry;

  /// Optional UI when data is empty (e.g. empty list)
  final Widget Function()? emptyBuilder;

  const SmartViewBuilder({
    super.key,
    required this.smartModel,
    required this.onSuccess,
    this.loader,
    this.errorBuilder,
    this.onRetry,
    this.emptyBuilder,
  });

  @override
  Widget build(BuildContext context) {

    return Obx(() {
      final current = smartModel.status.value;

      // Loading
      if (current.isLoading) {
        return loader ?? const Center(child: SmartCircularProgressIndicator());
      }

      // Error
      if (current.isError) {
        final errorMessage = current.errorMessage ?? LocaleKeys.somethingWentWrong.tr;

        if (errorBuilder != null) {
          return errorBuilder!(errorMessage);
        }

        return Center(
          child: SmartColumn(
            mainAxisAlignment: MainAxisAlignment.center,
            padding: EdgeInsets.all(width_8),
            spacing: height_8,
            children: [
              SmartText(errorMessage, textAlign: TextAlign.center),
              if (onRetry != null)
                SmartButton(onTap: onRetry!, title: LocaleKeys.retry.tr),
            ],
          ),
        );
      }


      // Success
      if (current.isSuccess && smartModel.data.value != null) {
        final value = smartModel.data.value as T;

        // Check if it's an empty list
        if (value is List && value.isEmpty) {
          return emptyBuilder?.call() ??
              NoDataFoundWidget();
        }

        return onSuccess(value);
      }

      // Fallback
      return const SizedBox.shrink();

    });
  }
}
