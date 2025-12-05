// import 'package:animated_bottom_navigation_bar/animated_bottom_navigation_bar.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_faysal_game/core/constants/app_colors.dart';
// import 'package:flutter_faysal_game/core/constants/app_text_decor.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';

// class HomeScreenWrapper extends StatelessWidget {
//   const HomeScreenWrapper({
//     super.key,
//     this.color = AppColors.background,
//     required this.child,
//     required this.onFabTap,
//     required this.onBottomTap,
//     required this.activeIndex,
//   });

//   final Color color;
//   final Widget child;

//   /// external callbacks
//   final VoidCallback onFabTap;
//   final Function(int) onBottomTap;
//   final int activeIndex;

//   @override
//   Widget build(BuildContext context) {
//     final List<Map<String, dynamic>> bottomItems = [
//       {'icon': "assets/images/Navicon2.png", 'title': "My Cart"},
//       {'icon': "assets/images/navicon3.png", 'title': "My Order"},
//       {'icon': "assets/images/Navicon4.png", 'title': "Notification"},
//       {'icon': "assets/images/Navicon5.png", 'title': "Profile"},
//     ];

//     /// show FAB only when keyboard closed
//     final bool showFab = MediaQuery.of(context).viewInsets.bottom == 0.0;

//     return Scaffold(
//       extendBody: true,
//       body: Container(
//         height: 812.h,
//         width: 375.w,
//         padding: EdgeInsets.zero,
//         color: color,
//         child: child,
//       ),

//       floatingActionButton: Visibility(
//         visible: showFab,
//         child: FloatingActionButton(
//           backgroundColor: AppColors.background,
//           child: Padding(
//             padding: EdgeInsets.only(top: 8.0.w),
//             child: Image.asset(
//               'assets/images/app_icon.png',
//               width: 40.w,
//               fit: BoxFit.cover,
//             ),
//           ),
//           onPressed: onFabTap,
//         ),
//       ),

//       floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,

//       bottomNavigationBar: AnimatedBottomNavigationBar.builder(
//         height: 70.h,
//         leftCornerRadius: 35.w,
//         rightCornerRadius: 35.w,
//         gapLocation: GapLocation.center,
//         itemCount: bottomItems.length,
//         activeIndex: activeIndex,
//         onTap: onBottomTap,
//         tabBuilder: (index, active) {
//           return BottomNavWidget(
//             active: active,
//             icon: bottomItems[index]['icon'],
//             title: bottomItems[index]['title'],
//           );
//         },
//       ),
//     );
//   }
// }

// class BottomNavWidget extends StatelessWidget {
//   const BottomNavWidget({
//     super.key,
//     required this.title,
//     required this.icon,
//     required this.active,
//   });

//   final String title;
//   final String icon;
//   final bool active;

//   @override
//   Widget build(BuildContext context) {
//     return SizedBox(
//       height: 50.h,
//       child: Column(
//         mainAxisAlignment: MainAxisAlignment.center,
//         children: [
//           Image.asset(
//             icon,
//             width: 20.w,
//             color: active ? AppColors.primary : AppColors.navyButton,
//             fit: BoxFit.cover,
//           ),
//           Text(
//             title,
//             style: AppTextDecor.osSemiBold10black.copyWith(
//               color: active ? AppColors.primary : AppColors.navyButton,
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
