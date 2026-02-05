import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:hajj_tracking_app/config/app_routes.dart';
import 'package:hajj_tracking_app/config/strings.dart';
import 'package:hajj_tracking_app/features/auth/domain/models/user.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../../../core/data/data_source/network/api_callBack.dart';
import '../../../../../core/domain/utils/request_obj.dart';
import '../../../../../core/representation/progress_dialog.dart';
import '../../../../../utils/common_methods.dart';
import '../../../../../utils/shared_prefrences_helper.dart';
import '../../../domain/repo/auth_repository.dart';
import '../../../domain/request/user_data_request.dart';
import '../../../domain/response/user_data_response.dart';

class LoginController extends GetxController{


  SharedPreferences preferences;
  AuthRepository authRepository;

  LoginController({required this.authRepository, required this.preferences});


  doLogin(String username, String mobile,  String password){
    var req = UserDataRequest(
      mobile: mobile,
      username: mobile,
      password: password,
      firebaseToken: '',
    );
    checkLogin(req);
  }


  Future<void> checkLogin(UserDataRequest request) async {

    openProgressDialog(tr(Strings.login));
    authRepository.checkLogin(RequestObj(value: request),
        callBack: ApiCallBack<UserDataResponse>(
            onSuccess: (p0) {
              saveUser(p0.userData!);

              if(p0.groupData!=null){
                var creator = '${p0.userData!.uID}' ==  p0.groupData!.createdUserID;
                saveGroup(p0.groupData!, creator);
              }

              hideProgressDialog().then((value) {
                Get.offAllNamed(routeMapScreen);
              });

            },
            onError: (msg) {
              hideProgressDialog();
              CommonMethods.showMySnackBar(Get.overlayContext!, Text(msg.ErrMsg));

            }
            )
    );
  }





  Future<void> openProgressDialog(String? title) async {
    Get.dialog(
      barrierDismissible: false,
      ProgressDialog(title: title!),
      transitionCurve: Curves.easeInBack,
    );
  }

  Future<void> hideProgressDialog() async {
    if(Get.isDialogOpen!) {
      Get.back();
    }
  }


}