import 'package:my_travaly_screening_task/my_travaly.dart';

class SmartStep {
  final Widget title;
  final String? subtitle; // 👈 added
  final Widget content;
  final TextStyle? titleStyle;

  SmartStep({
    required this.title,
    this.subtitle, // 👈 added
    required this.content,
    this.titleStyle,
  });
}

class SmartTileLineStepper extends StatefulWidget {
  final int currentStep;
  final List<SmartStep> steps;
  final Color? activeColor;
  final Color? completedColor;
  final Color? upcomingColor;
  final bool isDashedLine;

  final Widget? completedIcon; // 👈 added
  final Widget? upcomingIcon; // 👈 added

  const SmartTileLineStepper({
    super.key,
    required this.currentStep,
    required this.steps,
    this.activeColor,
    this.completedColor,
    this.upcomingColor,
    this.isDashedLine = true,
    this.completedIcon,
    this.upcomingIcon,
  });

  @override
  State<SmartTileLineStepper> createState() => _SmartTileLineStepperState();
}

class _SmartTileLineStepperState extends State<SmartTileLineStepper> {
  final GlobalKey<AnimatedListState> _listKey = GlobalKey<AnimatedListState>();
  final List<int> _visibleSteps = [];

  @override
  void initState() {
    super.initState();
    _animateSteps();
  }

  Future<void> _animateSteps() async {
    for (int i = 0; i < widget.steps.length; i++) {
      await Future.delayed(const Duration(milliseconds: 300));
      _visibleSteps.add(i);
      _listKey.currentState?.insertItem(i);
    }
  }

  @override
  Widget build(BuildContext context) {
    final SmartTileLineStepperStyle style = AppTheme.of(context).smartTileLineStepperStyle;
    return AnimatedList(
      key: _listKey,
      shrinkWrap: true,
      padding: EdgeInsets.zero,
      physics: const NeverScrollableScrollPhysics(),
      initialItemCount: _visibleSteps.length,
      itemBuilder: (context, index, animation) {
        final SmartStep step = widget.steps[index];
        final currentStep = widget.currentStep;
        final bool isCompleted = index < currentStep;
        final bool isActive = index == currentStep;
        final bool isUpcoming = index > currentStep;

        return SizeTransition(
          sizeFactor: animation,
          child: _buildSmartStep(
            style: style,
            title: step.title,
            content: step.content,
            isActive: isActive,
            isCompleted: isCompleted,
            isUpcoming: isUpcoming,
            activeColor: widget.activeColor,
            completedColor: widget.completedColor,
            upcomingColor: widget.upcomingColor,
            index: index,
            showDivider: index < (widget.steps.length - 1),
            stepItem: step,
            isDashedLine: widget.isDashedLine,
          ),
        );
      },
    );
  }

  Widget _buildSmartStep({
    required bool isActive,
    required bool isCompleted,
    required bool isUpcoming,
    required Widget title,
    required Widget content,
    required bool showDivider,
    required int index,
    required SmartTileLineStepperStyle style,
    required SmartStep stepItem,
    bool isDashedLine = true,
    Color? activeColor,
    Color? completedColor,
    Color? upcomingColor,
  }) {
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              _buildIcon(
                isActive,
                isCompleted,
                isUpcoming,
                style,
                activeColor: activeColor,
                completedColor: completedColor,
                upcomingColor: upcomingColor,
                completedIcon: widget.completedIcon,
                upcomingIcon: widget.upcomingIcon,
              ),
              if (showDivider)
                _buildDivider(
                  style,
                  isActive: isActive,
                  isCompleted: isCompleted,
                  isUpcoming: isUpcoming,
                  completedColor: completedColor,
                  upcomingColor: upcomingColor,
                  isDashedLine: isDashedLine,
                ),
            ],
          ),
          SizedBox(width: 10.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [title, SizedBox(height: size_4.h), content, if (showDivider) SizedBox(height: size_16.h)],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildIcon(
    bool isActive,
    bool isCompleted,
    bool isUpcoming,
    SmartTileLineStepperStyle style, {
    Color? activeColor,
    Color? completedColor,
    Color? upcomingColor,
    Widget? completedIcon,
    Widget? upcomingIcon,
  }) {
    Color getColor() {
      if (isCompleted) return completedColor ?? style.completedIndicatorColor;
      if (isActive) return activeColor ?? style.completedIndicatorColor;
      if (isUpcoming) return upcomingColor ?? style.upcomingIndicatorColor;
      return style.completedIndicatorColor;
    }

    // Use external icons if provided
    if (isCompleted && completedIcon != null) {
      return Container(margin: EdgeInsets.all(space_02.w), alignment: Alignment.center, child: completedIcon);
    }
    if (isUpcoming && upcomingIcon != null) return upcomingIcon;

    // Default fallback icons
    Widget getDefaultIcon() {
      if (!isUpcoming) {
        return Container(
          height: size_20.w,
          width: size_20.w,
          margin: EdgeInsets.all(space_02.w),
          decoration: BoxDecoration(shape: BoxShape.circle, border: Border.all(color: getColor(), width: 1.w)),
          alignment: Alignment.center,
          child: Container(height: size_12.w, width: size_12.w, decoration: BoxDecoration(shape: BoxShape.circle, color: getColor())),
        );
      }
      return Container(
        height: size_24.w,
        width: size_24.w,
        alignment: Alignment.center,
        child: Container(height: size_12.w, width: size_12.w, decoration: BoxDecoration(color: getColor(), shape: BoxShape.circle)),
      );
    }

    return getDefaultIcon();
  }

  Widget _buildDivider(
    SmartTileLineStepperStyle style, {
    required bool isActive,
    required bool isCompleted,
    required bool isUpcoming,
    Color? activeColor,
    Color? completedColor,
    Color? upcomingColor,
    bool isDashedLine = true,
  }) {
    Color getDividerColor() {
      if (isCompleted) return completedColor ?? style.completedIndicatorColor;
      if (isActive) return activeColor ?? style.upcomingIndicatorColor;
      if (isUpcoming) return upcomingColor ?? style.upcomingIndicatorColor;
      return style.completedIndicatorColor;
    }

    return Expanded(
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 6.h),
        child:
            isDashedLine
                ? CustomPaint(painter: DashedLinePainter(color: getDividerColor()))
                : Container(width: 1.w, color: getDividerColor()),
      ),
    );
  }
}

class DashedLinePainter extends CustomPainter {
  final Color color;

  DashedLinePainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    var paint =
        Paint()
          ..color = color
          ..strokeWidth = 1.w;

    var max = size.height;
    var dashWidth = 4.w;
    var dashSpace = 0.w;
    double startY = 0.w;
    while (startY < max) {
      canvas.drawLine(Offset(0.w, startY), Offset(0.w, startY + dashWidth), paint);
      startY += dashWidth + dashSpace;
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return false;
  }
}
