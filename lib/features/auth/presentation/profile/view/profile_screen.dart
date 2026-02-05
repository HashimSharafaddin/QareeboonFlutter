import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hajj_tracking_app/utils/shared_prefrences_helper.dart';
import '../../../../../config/app_routes.dart';
import '../../../../../config/strings.dart';
import '../../../../../core/representation/app_texts.dart';
import '../../../../../core/representation/custom_input_widget.dart';
import '../../../../../core/representation/language_picker_dialog.dart';
import '../../../../../core/representation/main_button.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});


  @override
  ProfileScreenState createState() => ProfileScreenState();

}


class ProfileScreenState extends State<ProfileScreen> {

  bool isEdit = false;


  final _formKey = GlobalKey<FormState>();
  var uFNameTextCtrl = TextEditingController();
  var uLNameTextCtrl = TextEditingController();
  var uNameTextCtrl = TextEditingController();
  var mobileTextCtrl = TextEditingController();
  var emailTextCtrl = TextEditingController();
  var ageTextCtrl = TextEditingController();
  var uPasswordTextCtrl = TextEditingController();

  
  
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _defineUserDataFields();
  }




  _defineUserDataFields(){
    var user = getUser();

    uFNameTextCtrl.text = user.firstName ?? '';
    uLNameTextCtrl.text = user.lastName ?? '';
    mobileTextCtrl.text = user.mobile ?? '';
    emailTextCtrl.text = user.email ?? '';
    ageTextCtrl.text = user.age ?? '';
    }


  @override
  Widget build(BuildContext context) {

    return
      Scaffold(
          backgroundColor: Colors.white,
          appBar: AppBar(
            title: Text(tr(Strings.accountInfo)),
            leading: IconButton(
              color: Colors.white,
              icon: const Icon(Icons.arrow_back_ios_rounded),
              onPressed: () => Get.back(),
            ),
            actions: [
              IconButton(
                icon: const Icon(Icons.language, color: Colors.white, size: 24),
                onPressed: () => showLanguagePickerDialog(context),
              ),
            ],
          ),


        body:
        LayoutBuilder(builder: (context, constraints) {
          return ListView(
            padding: EdgeInsets.all(10),
            children: [
          
              Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                  child:
          
                  Form(
                    key: _formKey,
                    child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        mainAxisSize: MainAxisSize.min,
                        children: [


                          const SizedBox(height: 15),

                          CustomInputWidget(
                              kController: uFNameTextCtrl,
                              topLabel: tr(Strings.fName),
                              isEditable: false,
                              validator: (value) {
                                if (value == null || value.isEmpty) return tr(Strings.enterValue);
                                return null;
                              },
                              onSaved: (newValue) {}),

                          SizedBox(height: 15),

                          CustomInputWidget(
                              kController: uLNameTextCtrl,
                              topLabel: tr(Strings.lName),
                              isEditable: false,
                              validator: (value) {
                                if (value == null || value.isEmpty) return tr(Strings.enterValue);
                                return null;
                              },
                              onSaved: (newValue) {}),

                          const SizedBox(height: 15),

                          CustomInputWidget(
                              kController: mobileTextCtrl,
                              topLabel: tr(Strings.mobile),
                              isEditable: false,
                              validator: (value) {
                                if (value == null || value.isEmpty) return tr(Strings.enterValue);
                                return null;
                              },
                              keyboardType: TextInputType.number,
                              onSaved: (newValue) {}),

                          const SizedBox(height: 15),

                          CustomInputWidget(
                              kController: emailTextCtrl,
                              topLabel: tr(Strings.email),
                              isEditable: false,
                              validator: (value) {
                                if (value == null || value.isEmpty) return tr(Strings.enterValue);
                                return null;
                              },
                              keyboardType: TextInputType.number,
                              onSaved: (newValue) {}),

                          const SizedBox(height: 15),

                          CustomInputWidget(
                              kController: ageTextCtrl,
                              topLabel: tr(Strings.age),
                              isEditable: false,
                              validator: (value) {
                                if (value == null || value.isEmpty)
                                  return tr(Strings.enterValue);
                                return null;
                              },
                              keyboardType: TextInputType.number,
                              onSaved: (newValue) {}),
                          
                          
          
                          const SizedBox(height: 20),
                        ]),
                  )
              ),
              
            ],
          );
        }),

        bottomNavigationBar: footerWidget() ,
      );
  }

  footerWidget(){
    return
    Container(
        padding: EdgeInsets.symmetric(vertical: 15,horizontal: 8),
        child: MainButton(
            color: Colors.red,
            text: tr(Strings.logOut),
            onTap: () {
              deleteExistUser();
              deleteExistGroup();
              Get.offAllNamed(routeLoginScreen);
            })
    );

  }



}
