import 'package:flutter/cupertino.dart';
import 'package:get/get_navigation/src/routes/get_route.dart';
import 'package:get/get_navigation/src/routes/transitions_type.dart';
import 'package:hajj_tracking_app/features/auth/presentation/login/view/login_screen.dart';
import 'package:hajj_tracking_app/features/auth/presentation/register/view/register_screen.dart';
import 'package:hajj_tracking_app/features/groups/presentation/groupInfo/view/group_info_screen.dart';
import 'package:hajj_tracking_app/features/map/presentation/mapScreen/view/map_screen.dart';
import 'package:hajj_tracking_app/features/groups/presentation/messaging/view/messaging_screen.dart';
import 'package:hajj_tracking_app/features/splash/splash_screen.dart';
import '../features/auth/presentation/profile/view/profile_screen.dart';
import '../features/groups/presentation/addGroup/view/add_group_screen.dart';
import '../features/groups/presentation/addGroup/view/join_group_screen.dart';
import '../features/map/presentation/gatheringPoints/view/add_gather_point_screen.dart';
import '../features/onboarding/onboarding_screen.dart';

const String routeOnBoardingScreen = '/onboarding';
const String routeLoginScreen = '/login';
const String routeRegisterScreen = '/register';
const String routeMapScreen = '/map';
const String routeProfileScreen = '/profile';
const String routeAddGroupScreen = '/addGroup';
const String routeGroupInfoScreen = '/groupInfo';
const String routeJoinGroupScreen = '/joinGroup';
const String addGatherPointScreen = '/addGatherPoint';
const String messagingScreen = '/messages';

var transitionTime = const Duration(milliseconds: 200);

final List<GetPage> appPages = [
  GetPage(name: '/', page: () => SplashScreen()),

  GetPage(
      name: routeOnBoardingScreen,
      page: () =>  OnboardingScreen(),
      transition: Transition.fadeIn,
      transitionDuration: const Duration(milliseconds: 400)),

  GetPage(
      name: routeLoginScreen,
      page: () =>  LoginScreen(),
      transition: Transition.fadeIn,
      transitionDuration: const Duration(milliseconds: 400)),

  GetPage(
    name: routeRegisterScreen,
    page: () =>  RegisterScreen(),
    transition: Transition.fadeIn,
    transitionDuration: transitionTime,
  ),

  GetPage(
    name: routeMapScreen,
    page: () =>  MapScreen(),
    transition: Transition.fadeIn,
    transitionDuration: transitionTime,
  ),

  GetPage(
    name: routeAddGroupScreen,
    page: () =>  AddGroupScreen(),
    transition: Transition.fadeIn,
    transitionDuration: transitionTime,
  ),

  GetPage(
    name: routeProfileScreen,
    page: () =>  ProfileScreen(),
    transition: Transition.fadeIn,
    transitionDuration: transitionTime,
  ),

  GetPage(
    name: routeGroupInfoScreen,
    page: () =>  GroupInfoScreen(),
    transition: Transition.fadeIn,
    transitionDuration: transitionTime,
  ),

  GetPage(
    name: routeJoinGroupScreen,
    page: () =>  JoinGroupScreen(),
    transition: Transition.fadeIn,
    transitionDuration: transitionTime,
  ),

  GetPage(
    name: addGatherPointScreen,
    page: () =>  AddGatherPointScreen(),
    transition: Transition.fadeIn,
    transitionDuration: transitionTime,
  ),

  GetPage(
    name: messagingScreen,
    page: () =>  MessagingScreen(),
    transition: Transition.fadeIn,
    transitionDuration: transitionTime,
  ),

];

Route getReportsRoute(Widget page) {
  return PageRouteBuilder(
    pageBuilder: (context, animation, secondaryAnimation) => page,
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      return FadeTransition(
        opacity: animation,
        child: child,
      );
    },
  );
}
