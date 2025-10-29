import 'package:my_travaly_screening_task/my_travaly.dart';

class CommonAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String? title;
  final String? subtitle;
  final bool showBackButton;
  final bool showCloseButton;
  final bool showNotificationIcon;
  final String? profileImageUrl;
  final VoidCallback? onBackPressed;
  final VoidCallback? onClosePressed;
  final VoidCallback? onNotificationPressed;
  final VoidCallback? onProfilePressed;
  final Color? backgroundColor;
  final Color? textColor;
  final double? elevation;
  final Widget? customLogo;
  final TextStyle? textStyle;
  final TextStyle? subTitleStyle;

  const CommonAppBar({
    super.key,
    this.title,
    this.subtitle,
    this.showBackButton = false,
    this.showCloseButton = false,
    this.showNotificationIcon = false,
    this.profileImageUrl,
    this.onBackPressed,
    this.onClosePressed,
    this.onNotificationPressed,
    this.onProfilePressed,
    this.backgroundColor,
    this.textColor,
    this.elevation,
    this.customLogo,
    this.textStyle,
    this.subTitleStyle,
  });

  @override
  Widget build(BuildContext context) {
    final CustomAppBarStyle style = AppTheme.of(context).appBarStyle;
    return AppBar(
      backgroundColor: backgroundColor ?? Colors.white,
      elevation: elevation ?? 0,
      leading: _buildLeadingWidget(context),
      title: _buildTitleWidget(style),
      centerTitle: true,
      actions: _buildActions(),
      automaticallyImplyLeading: false,
      toolbarHeight: 80.h,
    );
  }

  Widget? _buildLeadingWidget(BuildContext context) {
    if (showBackButton) {
      return SmartImage(path: AppImages.icBack, onTap: onBackPressed ?? () => Get.back(), size: size_32.w, alignment: Alignment.center);
    }

    if (showCloseButton) {
      return SmartImage(path: AppImages.icClose, onTap: onClosePressed ?? () => Get.back(), size: size_32.w, alignment: Alignment.center);
    }

    if (showNotificationIcon) {
      return SmartImage(path: AppImages.icNotification, onTap: onNotificationPressed, size: size_24.w, alignment: Alignment.center);
    }

    return null;
  }

  Widget? _buildTitleWidget(CustomAppBarStyle style) {
    if (customLogo != null) {
      return customLogo;
    }

    if (title != null) {
      if (subtitle != null) {
        return SmartColumn(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SmartText(title!, style: textStyle ?? style.titleStyle),
            SmartText(subtitle!, style: subTitleStyle ?? style.subTitleStyle),
          ],
        );
      } else {
        return SmartText(title!, style: textStyle ?? style.titleStyle);
      }
    }

    return null;
  }

  List<Widget> _buildActions() {
    List<Widget> actions = [];

    if (profileImageUrl != null) {
      actions.add(Utils.reactiveProfileAvatar(onProfilePressed!, size: size_32));
    }

    return actions;
  }

  @override
  Size get preferredSize => Size.fromHeight(80.h);
}

// Usage Examples:

// 1. TentPoll Home Screen (Image 1)
// class TentPollHomeScreen extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: CommonAppBar(
//         showNotificationIcon: true,
//         customLogo: Row(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             Container(
//               width: 32,
//               height: 32,
//               decoration: BoxDecoration(
//                 color: Colors.blue,
//                 borderRadius: BorderRadius.circular(8),
//               ),
//               child: Icon(
//                 Icons.campaign,
//                 color: Colors.white,
//                 size: 20,
//               ),
//             ),
//             SizedBox(width: 8),
//             Text(
//               'TentPoll',
//               style: TextStyle(
//                 color: Colors.blue,
//                 fontSize: 24,
//                 fontWeight: FontWeight.bold,
//               ),
//             ),
//           ],
//         ),
//         profileImageUrl: 'https://example.com/profile.jpg',
//         onNotificationPressed: () {
//           // Handle notification tap
//           print('Notifications tapped');
//         },
//         onProfilePressed: () {
//           // Handle profile tap
//           print('Profile tapped');
//         },
//       ),
//       body: Center(
//         child: Text('TentPoll Home Content'),
//       ),
//     );
//   }
// }
//
// // 2. My Profile Screen (Image 2)
// class MyProfileScreen extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: CommonAppBar(
//         title: 'My Profile',
//         showBackButton: true,
//         profileImageUrl: 'https://example.com/profile.jpg',
//         onBackPressed: () {
//           Navigator.of(context).pop();
//         },
//         onProfilePressed: () {
//           // Handle profile tap
//           print('Profile tapped');
//         },
//       ),
//       body: Center(
//         child: Text('Profile Content'),
//       ),
//     );
//   }
// }
//
// // 3. Survey Screen (Image 3)
// class SurveyScreen extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: CommonAppBar(
//         title: 'TentPoll Survey',
//         subtitle: 'Survey Questions',
//         showCloseButton: true,
//         profileImageUrl: 'https://example.com/profile.jpg',
//         onClosePressed: () {
//           Navigator.of(context).pop();
//         },
//         onProfilePressed: () {
//           // Handle profile tap
//           print('Profile tapped');
//         },
//       ),
//       body: Center(
//         child: Text('Survey Content'),
//       ),
//     );
//   }
// }
//
// // Alternative with custom styling
// class StyledCommonAppBar extends CommonAppBar {
//   const StyledCommonAppBar({
//     Key? key,
//     String? title,
//     String? subtitle,
//     bool showBackButton = false,
//     bool showCloseButton = false,
//     bool showNotificationIcon = false,
//     String? profileImageUrl,
//     VoidCallback? onBackPressed,
//     VoidCallback? onClosePressed,
//     VoidCallback? onNotificationPressed,
//     VoidCallback? onProfilePressed,
//     Widget? customLogo,
//   }) : super(
//     key: key,
//     title: title,
//     subtitle: subtitle,
//     showBackButton: showBackButton,
//     showCloseButton: showCloseButton,
//     showNotificationIcon: showNotificationIcon,
//     profileImageUrl: profileImageUrl,
//     onBackPressed: onBackPressed,
//     onClosePressed: onClosePressed,
//     onNotificationPressed: onNotificationPressed,
//     onProfilePressed: onProfilePressed,
//     backgroundColor: Colors.white,
//     textColor: Colors.black87,
//     elevation: 1,
//     customLogo: customLogo,
//   );
// }
//
//
// // Usage Examples:
//
// // 1. TentPoll Home Screen (Image 1)
// class TentPollHomeScreen extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: CommonAppBar(
//         showNotificationIcon: true,
//         customLogo: Row(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             Container(
//               width: 32,
//               height: 32,
//               decoration: BoxDecoration(
//                 color: Colors.blue,
//                 borderRadius: BorderRadius.circular(8),
//               ),
//               child: Icon(
//                 Icons.campaign,
//                 color: Colors.white,
//                 size: 20,
//               ),
//             ),
//             SizedBox(width: 8),
//             Text(
//               'TentPoll',
//               style: TextStyle(
//                 color: Colors.blue,
//                 fontSize: 24,
//                 fontWeight: FontWeight.bold,
//               ),
//             ),
//           ],
//         ),
//         profileImageUrl: 'https://example.com/profile.jpg',
//         onNotificationPressed: () {
//           // Handle notification tap
//           print('Notifications tapped');
//         },
//         onProfilePressed: () {
//           // Handle profile tap
//           print('Profile tapped');
//         },
//       ),
//       body: Center(
//         child: Text('TentPoll Home Content'),
//       ),
//     );
//   }
// }
//
// // 2. My Profile Screen (Image 2)
// class MyProfileScreen extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: CommonAppBar(
//         title: 'My Profile',
//         showBackButton: true,
//         profileImageUrl: 'https://example.com/profile.jpg',
//         onBackPressed: () {
//           Navigator.of(context).pop();
//         },
//         onProfilePressed: () {
//           // Handle profile tap
//           print('Profile tapped');
//         },
//       ),
//       body: Center(
//         child: Text('Profile Content'),
//       ),
//     );
//   }
// }
//
// // 3. Survey Screen (Image 3)
// class SurveyScreen extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: CommonAppBar(
//         title: 'TentPoll Survey',
//         subtitle: 'Survey Questions',
//         showCloseButton: true,
//         profileImageUrl: 'https://example.com/profile.jpg',
//         onClosePressed: () {
//           Navigator.of(context).pop();
//         },
//         onProfilePressed: () {
//           // Handle profile tap
//           print('Profile tapped');
//         },
//       ),
//       body: Center(
//         child: Text('Survey Content'),
//       ),
//     );
//   }
// }
