import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:hajj_tracking_app/config/app_dimensions.dart';
import 'package:hajj_tracking_app/features/auth/presentation/register/viewController/register_controller.dart';

import '../../../../../config/app_routes.dart';
import '../../../../../config/colors.dart';
import '../../../../../config/gen/assets.gen.dart';
import '../../../../../config/strings.dart';
import '../../../../../core/representation/app_texts.dart';
import '../../../../../core/representation/custom_input_widget.dart';
import '../../../../../core/representation/language_picker_dialog.dart';
import '../../../../../core/representation/main_button.dart';
import '../../login/view/login_screen.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  RegisterScreenState createState() => RegisterScreenState();
}

class RegisterScreenState extends State<RegisterScreen> {
  final RegisterController ctrl = Get.find();

  final _formKey = GlobalKey<FormState>();
  var uFNameTextCtrl = TextEditingController();
  var uLNameTextCtrl = TextEditingController();
  var uNameTextCtrl = TextEditingController();
  var mobileTextCtrl = TextEditingController();
  var emailTextCtrl = TextEditingController();
  var ageTextCtrl = TextEditingController();
  var uPasswordTextCtrl = TextEditingController();
  var confirmPasswordTextCtrl = TextEditingController();

  int selectedGender = 1;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: LayoutBuilder(builder: (context, constraints) {
        return Container(
          decoration:  BoxDecoration(
              image: DecorationImage(image: AssetImage(ProjectAssets.icons.mapBg.path), fit: BoxFit.fitHeight),
              color: Colors.white.withOpacity(0.9)
          ),
          child:


          ListView(
            padding: EdgeInsets.zero,
            children: [

              Stack(
                alignment: AlignmentDirectional.topCenter,
                children: [
                  CurvedBackground(),
                  SafeArea(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [

                        Align(
                          alignment: AlignmentDirectional.topEnd,
                          child: IconButton(
                            icon: const Icon(Icons.language, color: Colors.white, size: 28),
                            onPressed: () => showLanguagePickerDialog(context),
                          ),
                        ),

                        Image.asset(ProjectAssets.icons.logo.path, fit: BoxFit.fill, width: 100),
                        // Image.asset(ProjectAssets.icons.logoLabel.path, fit: BoxFit.fill, width: 60),
                        SizedBox(height: 5),
                        AppText(text: tr(Strings.register), color: Colors.white, size: 22, isBold: true),
                      ],
                    ),
                  ),
                ]),

                Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                    child:

                        Form(
                          key: _formKey,
                          child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Row(
                                  children: [
                                    Flexible(
                                        child: CustomInputWidget(
                                            kController: uFNameTextCtrl,
                                            hintText: tr(Strings.fName),
                                            action: TextInputAction.next,
                                            validator: (value) {
                                              if (value == null || value.isEmpty)
                                                return tr(Strings.enterValue);
                                              return null;
                                            },
                                            onSaved: (newValue) {})),

                                    const SizedBox(width: 15),

                                    Flexible(
                                        child: CustomInputWidget(
                                            kController: uLNameTextCtrl,
                                            hintText: tr(Strings.lName),
                                            action: TextInputAction.next,
                                            validator: (value) {
                                              if (value == null || value.isEmpty)
                                                return tr(Strings.enterValue);
                                              return null;
                                            },
                                            onSaved: (newValue) {})),
                                  ],
                                ),

                                const SizedBox(height: 15),

                                CustomInputWidget(
                                    kController: ageTextCtrl,
                                    action: TextInputAction.next,
                                    hintText: tr(Strings.age),
                                    validator: (value) {
                                      if (value == null || value.isEmpty)
                                        return tr(Strings.enterValue);
                                      return null;
                                    },
                                    keyboardType: TextInputType.number,
                                    onSaved: (newValue) {}),

                                const SizedBox(height: 15),

                                CustomInputWidget(
                                    kController: emailTextCtrl,
                                    hintText: tr(Strings.email),
                                    action: TextInputAction.next,
                                    keyboardType: TextInputType.emailAddress,
                                    validator: (value) {
                                      if (value == null || value.isEmpty) {
                                        return tr(Strings.enterValue);
                                      }
                                      if (!RegExp(r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$').hasMatch(value)) {
                                        return tr(Strings.enterValue);
                                      }
                                      return null;
                                    },
                                    onSaved: (newValue) {}),

                                const SizedBox(height: 15),

                                CustomInputWidget(
                                    kController: mobileTextCtrl,
                                    action: TextInputAction.next,
                                    hintText: tr(Strings.mobile),
                                    validator: (value) {
                                      if (value == null || value.isEmpty)
                                        return tr(Strings.enterValue);
                                      return null;
                                    },
                                    keyboardType: TextInputType.number,
                                    onSaved: (newValue) {}),

                                const SizedBox(height: 15),

                                CustomInputWidget(
                                    kController: uPasswordTextCtrl,
                                    obscureText: true,
                                    hintText: tr(Strings.password),
                                    action: TextInputAction.done,
                                    validator: (value) {
                                      if (value == null || value.isEmpty) return tr(Strings.enterValue);
                                      if (value.length < 8) return tr(Strings.passwordLengthMsg);
                                      return null;
                                    },
                                    onSaved: (newValue) {}),

                                const SizedBox(height: 15),

                                CustomInputWidget(
                                    kController: confirmPasswordTextCtrl,
                                    obscureText: true,
                                    hintText: tr(Strings.passwordConfirm),
                                    action: TextInputAction.done,
                                    validator: (value) {
                                      if (value == null || value.isEmpty) return tr(Strings.enterValue);
                                      if (value.length < 8) return tr(Strings.passwordLengthMsg);
                                      if (value != uPasswordTextCtrl.text) return  'password mismatch';
                                      return null;
                                    },
                                    onSaved: (newValue) {}),

                                const SizedBox(height: 20),

                                MainButton(
                                    text: tr(Strings.register),
                                    onTap: () {
                                      if (_formKey.currentState!.validate()) {
                                        FocusManager.instance.primaryFocus?.unfocus();
                                        ctrl.doRegister(
                                            uFNameTextCtrl.text,
                                            uLNameTextCtrl.text,
                                            mobileTextCtrl.text,
                                            emailTextCtrl.text,
                                            ageTextCtrl.text,
                                            uPasswordTextCtrl.text);
                                      }
                                    }),

                                const SizedBox(height: 10),
                              ]),
                        )
                    // )
                ),


              footerWidget(),
            ],
          ),
        );
      }),
      // bottomNavigationBar: footerWidget(),
    );
  }




  footerWidget(){
    return
      Container(
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              color: Colors.white.withOpacity(0.8)
          ),
          padding: EdgeInsets.all(10),
          margin: EdgeInsets.symmetric(vertical: 15,horizontal: 8),
          child:

          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              AppText(text: tr(Strings.loginLbl), size: 18, color: Colors.black),
              SizedBox(width: 5),

              InkWell(
                child: AppText(text: tr(Strings.login), size: 20, color: colorPrimary),
                onTap: () {
                  Get.offAndToNamed(routeLoginScreen);
                },
              ),

            ],
          )

      );
  }




}
