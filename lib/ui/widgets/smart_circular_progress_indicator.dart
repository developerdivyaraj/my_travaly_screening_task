import 'package:my_travaly_screening_task/my_travaly.dart';

class SmartCircularProgressIndicator extends StatelessWidget {
  final EdgeInsetsGeometry? padding;
  final double? size;
  final double strokeWidth;
  final Animation<Color?>? valueColor;

  const SmartCircularProgressIndicator({super.key, this.padding, this.size, this.strokeWidth = 4, this.valueColor});

  @override
  Widget build(BuildContext context) {
    Widget child = CircularProgressIndicator(color: AppTheme.of(context).colors.primary, strokeWidth: strokeWidth, valueColor: valueColor);
    return Container(alignment: Alignment.center, width: size, height: size, padding: padding ?? EdgeInsets.all(16.w), child: child);
  }
}
