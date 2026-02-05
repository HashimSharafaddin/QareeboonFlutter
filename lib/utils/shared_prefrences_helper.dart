import 'package:get/get.dart';
import 'package:hajj_tracking_app/features/groups/domain/models/group_data.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../features/auth/domain/models/user.dart';



const String isFirstOpenPref = 'isFirstOpenPref';
const String isUserLoggedInPref = 'isUserLoggedInPref';
const String isUserInGroupPref = 'isUserInGroupPref';
const String isUserGroupCreatorPref = 'isUserGroupCreatorPref';

const String userIDPref = 'userIDPref';
const String userFNamePref = 'userFNamePref';
const String userLNamePref = 'userLNamePref';
const String userMobilePref = 'userMobilePref';
const String userEmailPref = 'userEmailPref';
const String userGenderPref = 'userGenderPref';
const String userAgePref = 'userAgePref';
const String userImgFilePref = 'userImgFilePref';
const String userGCodePref = 'userGCodePref';


const String grpCodePref = 'grpCodePref';
const String grpIDPref = 'grpIDPref';
const String grpNamePref = 'grpNamePref';
const String grpCurrentStepPref = 'grpCurrentStepPref';
const String grpTypePref = 'grpTypePref';
const String grpTypeNamePref = 'grpTypePref';


const String gatherPointExistPref = 'gatherPointExistPref';

const String manualAddressPref = 'manualAddressPref';

const String localeLanguageCodePref = 'localeLanguageCodePref';
const String localeCountryCodePref = 'localeCountryCodePref';

Future<String> getSavedLocaleLanguageCode() async {
  final prefs = await SharedPreferences.getInstance();
  return prefs.getString(localeLanguageCodePref) ?? 'ar';
}

Future<String?> getSavedLocaleCountryCode() async {
  final prefs = await SharedPreferences.getInstance();
  return prefs.getString(localeCountryCodePref);
}

Future<void> saveLocale(String languageCode, [String? countryCode]) async {
  final prefs = await SharedPreferences.getInstance();
  await prefs.setString(localeLanguageCodePref, languageCode);
  if (countryCode != null && countryCode.isNotEmpty) {
    await prefs.setString(localeCountryCodePref, countryCode);
  } else {
    await prefs.remove(localeCountryCodePref);
  }
}

/// No-op for compatibility; locale is persisted via [saveLocale] and read via [getSavedLocaleLanguageCode].
// void setLocaleIdentifier(String languageCode) {}

saveUser(UserModel model){

  SharedPreferences prefs = Get.find();
  prefs.setInt(userIDPref, model.uID);
  prefs.setString(userFNamePref, model.firstName!);
  prefs.setString(userLNamePref, model.lastName!);
  prefs.setString(userMobilePref, model.mobile!);
  prefs.setString(userEmailPref, model.email!);
  prefs.setString(userGenderPref, model.gender!);
  prefs.setString(userAgePref, model.age!);
  prefs.setString(userImgFilePref, model.userImgFileName ?? '');
  prefs.setBool(isUserLoggedInPref, true);
}



UserModel getUser(){
  SharedPreferences prefs = Get.find();
  var user = UserModel(
    uID: prefs.getInt(userIDPref)!,
    firstName: prefs.getString(userFNamePref)!,
    lastName: prefs.getString(userLNamePref)!,
    mobile: prefs.getString(userMobilePref)!,
    email: prefs.getString(userEmailPref)!,
    gender: prefs.getString(userGenderPref)!,
    age: prefs.getString(userAgePref)!,
    userImgFileName: prefs.getString(userImgFilePref)!,
  );
  return user;
}


saveGroup(GroupDataModel model, bool isCreator){
  SharedPreferences prefs = Get.find();
  prefs.setString(grpIDPref, model.gId!);
  prefs.setString(grpCodePref, model.gCode!);
  prefs.setString(grpNamePref, model.gName!);
  prefs.setString(grpTypePref, model.groupType!);
  prefs.setString(grpTypeNamePref, model.groupTypeName ?? '');
  prefs.setString(grpCurrentStepPref, model.currentStep!);
  prefs.setBool(isUserInGroupPref, true);
  prefs.setBool(isUserGroupCreatorPref, isCreator);
}


GroupDataModel getGroup(){
  SharedPreferences prefs = Get.find();
  var group = GroupDataModel(
    gId: prefs.getString(grpIDPref)!,
    gCode: prefs.getString(grpCodePref)!,
    gName: prefs.getString(grpNamePref)!,
    groupType: prefs.getString(grpTypePref)!,
    currentStep: prefs.getString(grpCurrentStepPref)!,
    groupTypeName: prefs.getString(grpTypeNamePref)!,

  );
  return group;
}

deleteExistGroup(){
  SharedPreferences prefs = Get.find();
  prefs.setString(grpIDPref, '');
  prefs.setString(grpCodePref, '');
  prefs.setString(grpNamePref, '');
  prefs.setBool(isUserInGroupPref, false);
  prefs.setBool(isUserGroupCreatorPref, false);
}


updateGatherPointExistence({required bool isExist}){
  SharedPreferences prefs = Get.find();
  prefs.setBool(gatherPointExistPref, isExist);
}


deleteExistUser(){
  SharedPreferences prefs = Get.find();
  prefs.setInt(userIDPref, 0);
  prefs.setString(userFNamePref, '0');
  prefs.setBool(isUserLoggedInPref, false);
}

class SharedPreferencesHelper {
  static final SharedPreferencesHelper instance = SharedPreferencesHelper._init();
  SharedPreferencesHelper._init();

  Future<bool> getShardPreferencesBoolean(String key) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.getBool(key) ?? false;
  }
}