import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:hajj_tracking_app/features/auth/domain/repo/auth_repository.dart';
import 'package:hajj_tracking_app/features/auth/domain/request/user_data_request.dart';
import 'package:hajj_tracking_app/features/auth/domain/response/user_data_response.dart';
import 'package:hajj_tracking_app/utils/common_methods.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../../../config/app_routes.dart';
import '../../../../../core/data/data_source/network/api_callBack.dart';
import '../../../../../core/domain/utils/request_obj.dart';
import '../../../../../core/representation/progress_dialog.dart';
import '../../../../../utils/shared_prefrences_helper.dart';

class ProfileController extends GetxController{


  SharedPreferences preferences;
  AuthRepository authRepository;

  ProfileController({
    required this.authRepository,
    required this.preferences});

}