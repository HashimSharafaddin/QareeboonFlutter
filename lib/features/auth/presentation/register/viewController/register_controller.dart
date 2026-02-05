import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:hajj_tracking_app/config/strings.dart';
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

class RegisterController extends GetxController{


  SharedPreferences preferences;
  AuthRepository authRepository;

  RegisterController({
    required this.authRepository,
    required this.preferences});


  doRegister(String fName, String lName, String mobile,  String email, String age, String password){
    var req = UserDataRequest(
      firstName: fName,
      lastName: lName,
      mobile: mobile,
      email: email,
      age: age,
      gender: '1',
      password: password,
      firebaseToken: '');

    register(req);
  }


  Future<void> register(UserDataRequest request) async {

    openProgressDialog();

    authRepository.register(RequestObj(value: request), callBack: ApiCallBack<UserDataResponse>(
            onSuccess: (p0) {
              saveUser(p0.userData!);
              hideProgressDialog().then((value) {
                Get.offAllNamed(routeMapScreen);
                // Get.offAndToNamed(routeMapScreen);
              });
            },
            onError: (msg) {
              hideProgressDialog();
              CommonMethods.showMySnackBar(Get.overlayContext!, Text(msg.ErrMsg));
            })
    );
  }





  Future<void> openProgressDialog() async {
    Get.dialog(
      barrierDismissible: false,
      ProgressDialog(title: tr(Strings.register)),
      transitionCurve: Curves.easeInBack,
    );
  }

  Future<void> hideProgressDialog() async {
    if(Get.isDialogOpen!) {
      Get.back();
    }
  }


}