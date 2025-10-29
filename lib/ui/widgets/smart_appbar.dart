import 'package:my_travaly_screening_task/my_travaly.dart';

class SmartAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String? title;
  final String? leadingImage;
  final List<Widget>? actions;
  final Color? backgroundColor;
  final double? appBarHeight;
  final VoidCallback? onBack;
  final VoidCallback? onSearch;
  final VoidCallback? onFavorite;
  final VoidCallback? onThreeDotAction;
  final VoidCallback? onNotification;
  final VoidCallback? onProfile;
  final Widget? child;
  final TextStyle? titleStyle;
  final TextStyle? subtitleStyle;
  final bool isCenter;
  final bool isBack;
  final bool isSkip;
  final bool isBorder;
  final bool showGradient;
  final bool showNotificationBadge;
  final bool showProfileAvatar;
  final double? optionalEndSpacing;
  final EdgeInsets? padding;
  final String? subtitle;

  SmartAppBar({
    super.key,
    this.title,
    this.leadingImage,
    this.actions,
    this.backgroundColor,
    this.onSearch,
    this.onFavorite,
    this.titleStyle,
    this.subtitleStyle,
    this.subtitle,
    this.isCenter = false,
    this.isBack = true,
    this.isBorder = true,
    this.padding,
    this.appBarHeight,
    this.onBack,
    this.child,
    this.optionalEndSpacing,
    this.isSkip = false,
    this.onThreeDotAction,
    this.showGradient = false,
    this.showNotificationBadge = false,
    this.showProfileAvatar = false,
    this.onNotification,
    this.onProfile,
  }) {
    if (isSkip) {
      if (!isBack) {
        throw Exception('if isSkip is set to true then isBack must be set to true');
      }
      if (onBack == null) {
        throw Exception('if isSkip is set to true then onBack must be set');
      }
    }
  }

  final double height = AppBar().preferredSize.height;

  @override
  Widget build(BuildContext context) {
    final theme = AppTheme.of(context);
    final CustomAppBarStyle style = theme.appBarStyle;
    final colors = theme.colors;
    return AppBar(
      automaticallyImplyLeading: false,
      centerTitle: isCenter,
      backgroundColor: showGradient ? colors.white : (backgroundColor ?? style.backgroundColor),
      systemOverlayStyle: showGradient 
          ? SystemUiOverlayStyle(
              statusBarIconBrightness: Brightness.dark,
              statusBarBrightness: Brightness.light,
            )
          : SystemUiOverlayStyle(
              statusBarIconBrightness: Brightness.light,
              statusBarBrightness: Brightness.dark,
            ),
      surfaceTintColor: showGradient ? colors.white : (backgroundColor ?? style.backgroundColor),
      toolbarHeight: appBarHeight ?? 72.h,
      elevation: 0,
      titleSpacing: 0,
      flexibleSpace: showGradient
          ? Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    colors.colorD0E3FF,
                    colors.white,
                  ],
                ),
              ),
            )
          : null,
      title: _buildTitle(style, context),
      actions: _buildActions(context),
    );
  }

  Widget leadingIcon(BuildContext context, CustomAppBarStyle style) {
    final localColors = AppTheme.of(context).colors;
    if (!isBack && leadingImage?.isNotEmpty == true) {
      return SmartImage(path: leadingImage!, height: 22.h, width: 17.w);
    } else if (showGradient && !isBack) {
      // Show attractive icon with branding when using gradient
      return Container(
        margin: EdgeInsetsDirectional.only(start: 20.w),
        padding: EdgeInsets.all(size_8.w),
        decoration: BoxDecoration(
          color: localColors.color081F5C,
          borderRadius: BorderRadius.circular(radius_8),
          boxShadow: [
            BoxShadow(
              color: localColors.primary.withValues(alpha: 0.3),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Icon(
          Icons.hotel,
          color: localColors.white,
          size: 24,
        ),
      );
    } else if (isBack) {
      return SmartRow(
        onTap: onBack ?? () => Get.back(),
        padding: EdgeInsetsDirectional.only(start: 19.w, end: 12.w, top: 10.h, bottom: 10.h),
        color: style.transparentColor,
        children: [Opacity(opacity: isSkip ? 0 : 1, child: SmartImage(path: AppImages.icBack, width: 24.w, height: 24.w))],
      );
    } else {
      return const SizedBox.shrink();
    }
  }

  Widget _buildTitle(CustomAppBarStyle style, BuildContext context) {
    final localColors = AppTheme.of(context).colors;
    return SmartRow(
      mainAxisAlignment: isCenter ? MainAxisAlignment.center : MainAxisAlignment.start,
      children: [
        if (!isBack && !showGradient) SizedBox(width: 20.w),
        leadingIcon(context, style),
        if ((isBack || leadingImage?.isNotEmpty == true || showGradient) && title != null) SizedBox(width: size_12.w),
        if (title != null)
          showGradient && subtitle != null
              ? Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      SmartText(
                        title!,
                        style: titleStyle ??
                            TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: localColors.color081F5C,
                            ),
                      ),
                      SmartText(
                        subtitle!,
                        style: subtitleStyle ??
                            TextStyle(
                              fontSize: 11,
                              color: localColors.color6E6E73,
                            ),
                      ),
                    ],
                  ),
                )
              : Expanded(
                  child: SmartText(
                    textAlign: isCenter ? TextAlign.center : TextAlign.start,
                    title!,
                    style: style.titleStyle.merge(titleStyle),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
      ],
    );
  }

  List<Widget> _buildActions(BuildContext context) {
    final colors = AppTheme.of(context).colors;
    final List<Widget> actionsList = [];
    // Workaround for non-promotion of public fields: assign to local
    final VoidCallback? profileTap = onProfile;
    
    // Notification icon with badge
    if (showNotificationBadge && onNotification != null) {
      actionsList.add(
        Container(
          margin: EdgeInsets.only(right: size_8.w),
          child: Stack(
            children: [
              IconButton(
                icon: Icon(
                  Icons.notifications_outlined,
                  color: colors.color6E6E73,
                ),
                onPressed: onNotification,
              ),
              Positioned(
                right: 8,
                top: 8,
                child: Container(
                  padding: EdgeInsets.all(size_2.w),
                  decoration: BoxDecoration(
                    color: colors.colorFF7B7B,
                    shape: BoxShape.circle,
                  ),
                  constraints: BoxConstraints(
                    minWidth: size_8.w,
                    minHeight: size_8.w,
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    }
    
    // Profile avatar
    if (showProfileAvatar && profileTap != null) {
      actionsList.add(
        Utils.profileAvatar(
          profileTap,
          size: size_32.w,
        ),
      );
    }
    
    if (onSearch != null) actionsList.add(_buildIconButton(onSearch!, AppImages.icSearch, size: width_24));
    if (onFavorite != null) actionsList.add(_buildIconButton(onFavorite!, AppImages.icHeart, size: width_24));
    if (onThreeDotAction != null) actionsList.add(_buildIconButton(onThreeDotAction!, AppImages.icThreeDots, size: width_24));
    if (actions != null) actionsList.add(SizedBox(width: width_18));
    actionsList.addAll(actions ?? []);
    if (optionalEndSpacing != null) actionsList.add(SizedBox(width: optionalEndSpacing));
    return actionsList;
  }

  Widget _buildIconButton(VoidCallback onTap, String assetPath, {double? size}) {
    return Padding(
      padding: EdgeInsets.only(left: 20.w),
      child: InkWell(
        onTap: onTap,
        child: SizedBox(
          height: size?.w,
          width: size?.w,
          child: Center(child: SmartImage(path: assetPath, height: size?.w, width: size?.w)),
        ),
      ),
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(appBarHeight ?? height);
}
