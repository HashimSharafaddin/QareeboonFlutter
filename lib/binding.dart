import 'package:get/get.dart';
import 'package:hajj_tracking_app/features/auth/presentation/login/viewController/login_controller.dart';
import 'package:hajj_tracking_app/features/auth/presentation/profile/viewController/profile_controller.dart';
import 'package:hajj_tracking_app/features/auth/presentation/register/viewController/register_controller.dart';
import 'package:hajj_tracking_app/features/groups/data/repository/groups_repository_impl.dart';
import 'package:hajj_tracking_app/features/groups/presentation/addGroup/viewController/add_group_controller.dart';
import 'package:hajj_tracking_app/features/map/presentation/gatheringPoints/viewController/gather_point_controller.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'core/data/data_source/network/client/dio_client.dart';
import 'core/data/data_source/network/request_manager.dart';
import 'features/auth/data/repository/auth_repository_impl.dart';
import 'features/groups/presentation/groupInfo/viewController/group_info_controller.dart';
import 'features/map/data/repository/map_repository_impl.dart';
import 'features/map/presentation/mapScreen/viewController/map_scrn_controller.dart';
import 'features/groups/presentation/messaging/viewController/messaging_controller.dart';

Future<void> init() async {

  final sharedPreferences = await SharedPreferences.getInstance();

  Get.put(sharedPreferences);


  Get.lazyPut(() => Api(preferences: Get.find()), fenix: true);


  Get.lazyPut(() => RequestManager(api: Get.find()), fenix: true);


  Get.lazyPut(() => MapRepositoryImpl(requestManager: Get.find()), fenix: true);
  Get.lazyPut(() => AuthRepositoryImpl(requestManager: Get.find()), fenix: true);
  Get.lazyPut(() => GroupsRepositoryImpl(requestManager: Get.find()), fenix: true);


  Get.lazyPut(() => RegisterController(authRepository: Get.find<AuthRepositoryImpl>(), preferences: Get.find()), fenix: true);
  Get.lazyPut(() => LoginController(authRepository: Get.find<AuthRepositoryImpl>(), preferences: Get.find()), fenix: true);
  Get.lazyPut(() => ProfileController(authRepository: Get.find<AuthRepositoryImpl>(), preferences: Get.find()), fenix: true);


  Get.lazyPut(() => MapScreenController(
      mapRepository: Get.find<MapRepositoryImpl>(),
      groupRepository: Get.find<GroupsRepositoryImpl>(),
      preferences: Get.find()), fenix: true);

  Get.lazyPut(() => GatheringPointsController(mapRepository: Get.find<MapRepositoryImpl>()), fenix: true);

  Get.lazyPut(() => MessagingController(repository: Get.find<GroupsRepositoryImpl>()), fenix: true);

  Get.lazyPut(() => AddGroupController(groupRepository: Get.find<GroupsRepositoryImpl>(), preferences: Get.find()), fenix: true);
  Get.lazyPut(() => GroupInfoController(groupRepository: Get.find<GroupsRepositoryImpl>()), fenix: true);

}