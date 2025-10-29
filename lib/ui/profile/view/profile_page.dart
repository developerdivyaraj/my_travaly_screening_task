import 'package:my_travaly_screening_task/my_travaly.dart';

class ProfilePage extends GetView<ProfileController> {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    final style = AppTheme.of(context).authModuleStyle;
    return Scaffold(
      backgroundColor: style.profileBackgroundColor,
      appBar: SmartAppBar(
        title: LocaleKeys.myProfile.tr,
        subtitle: LocaleKeys.viewAndManageYourAccount.tr,
        isBack: true,
        showGradient: true,
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: SmartCircularProgressIndicator());
        }

        if (controller.user.value == null) {
          return Center(
            child: NoDataFoundWidget(
              text: LocaleKeys.noProfileData.tr,
              subText: LocaleKeys.unableToLoadUserProfile.tr,
            ),
          );
        }

        return SingleChildScrollView(
          child: Column(
            children: [
              _buildProfileHeader(context),
              SizedBox(height: size_20.h),
              _buildUserDetails(context),
              SizedBox(height: size_20.h),
              _buildSignOutButton(context),
              SizedBox(height: size_30.h),
            ],
          ),
        );
      }),
    );
  }

  Widget _buildProfileHeader(BuildContext context) {
    final style = AppTheme.of(context).authModuleStyle;
    return Container(
      margin: EdgeInsets.all(size_16.w),
      padding: EdgeInsets.all(size_20.w),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            style.profileHeaderGradientStartColor,
            style.profileHeaderGradientEndColor,
          ],
        ),
        borderRadius: BorderRadius.circular(radius_20),
        boxShadow: [
          BoxShadow(
            color: style.profileHeaderShadowColor,
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: SmartRow(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // Profile Avatar
          Container(
            width: size_80.w,
            height: size_80.h,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                style.profileAvatarGradientStartColor,
                style.profileAvatarGradientEndColor,
                ],
              ),
              boxShadow: [
                BoxShadow(
                color: style.profileAvatarShadowColor,
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Center(
              child: SmartText(
                controller.getUserInitials(),
                style: style.profileAvatarInitialsTextStyle,
              ),
            ),
          ),
          SizedBox(width: size_16.w),
          
          // User Name and Email
          Expanded(
            child: SmartColumn(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SmartText(controller.user.value?.name ?? '', style: style.profileNameTextStyle),
                SizedBox(height: size_4.h),
                SmartRow(
                  children: [
                    Icon(
                      Icons.email_outlined,
                      size: 14.w,
                      color: style.profileEmailIconColor,
                    ),
                    SizedBox(width: size_4.w),
                    Expanded(
                      child: SmartText(controller.user.value?.email ?? '', style: style.profileEmailTextStyle, overflow: TextOverflow.ellipsis),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildUserDetails(BuildContext context) {
    final style = AppTheme.of(context).authModuleStyle;
    return Container(
      margin: EdgeInsets.symmetric(horizontal: size_16.w),
      decoration: BoxDecoration(
        color: style.profileDetailsBgColor,
        borderRadius: BorderRadius.circular(radius_16),
        boxShadow: [
          BoxShadow(
            color: style.profileDetailsShadowColor,
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          _buildDetailItem(
            context: context,
            icon: Icons.person_outline,
            title: LocaleKeys.name.tr,
            value: controller.user.value?.name ?? 'N/A',
          ),
          _buildDivider(context),
          _buildDetailItem(
            context: context,
            icon: Icons.email_outlined,
            title: LocaleKeys.email.tr,
            value: controller.user.value?.email ?? 'N/A',
          ),
          if (controller.user.value?.gender != null && controller.user.value!.gender!.isNotEmpty) ...[
            _buildDivider(context),
            _buildDetailItem(
              context: context,
              icon: Icons.person,
              title: LocaleKeys.gender.tr,
              value: controller.user.value!.gender!,
            ),
          ],
          if (controller.user.value?.dateOfBirth != null && 
              controller.user.value!.dateOfBirth!.isNotEmpty) ...[
            _buildDivider(context),
            _buildDetailItem(
              context: context,
              icon: Icons.calendar_today_outlined,
              title: LocaleKeys.dateOfBirth.tr,
              value: controller.formatDate(controller.user.value!.dateOfBirth) ?? 'N/A',
            ),
          ],
          if (controller.user.value?.languageName != null && 
              controller.user.value!.languageName!.isNotEmpty) ...[
            _buildDivider(context),
            _buildDetailItem(
              context: context,
              icon: Icons.language_outlined,
              title: LocaleKeys.primaryLanguage.tr,
              value: controller.user.value!.languageName!,
            ),
          ],
          if (controller.user.value?.totalPoint != null && 
              controller.user.value!.totalPoint! > 0) ...[
            _buildDivider(context),
            _buildDetailItem(
              context: context,
              icon: Icons.stars_outlined,
              title: LocaleKeys.rewardPoints.tr,
              value: '${controller.user.value!.totalPoint}',
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildDetailItem({
    required BuildContext context,
    required IconData icon,
    required String title,
    required String value,
  }) {
    final style = AppTheme.of(context).authModuleStyle;
    return Padding(
      padding: EdgeInsets.all(size_16.w),
      child: SmartRow(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: EdgeInsets.all(size_8.w),
            decoration: BoxDecoration(
              color: style.profileDetailIconBgColor,
              borderRadius: BorderRadius.circular(radius_8),
            ),
            child: Icon(
              icon,
              size: 20,
              color: style.profileDetailIconColor,
            ),
          ),
          SizedBox(width: size_12.w),
          Expanded(
            child: SmartColumn(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SmartText(
                  title,
                  style: style.profileDetailTitleTextStyle,
                ),
                SizedBox(height: size_2.h),
                SmartText(
                  value,
                  style: style.profileDetailValueTextStyle,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDivider(BuildContext context) {
    final style = AppTheme.of(context).authModuleStyle;
    return Divider(
      height: 1,
      thickness: 1,
      color: style.profileDividerColor,
      indent: size_56.w,
      endIndent: size_16.w,
    );
  }

  Widget _buildSignOutButton(BuildContext context) {
    final style = AppTheme.of(context).authModuleStyle;
    return Container(
      margin: EdgeInsets.symmetric(horizontal: size_16.w),
      child: SmartButton(
        onTap: () => controller.signOut(),
        title: LocaleKeys.signOut.tr,
        width: double.infinity,
        height: size_50.h,
        activeBackgroundColor: style.profileSignOutBgColor,
        titleStyle: style.profileSignOutTextStyle,
      ),
    );
  }
}

