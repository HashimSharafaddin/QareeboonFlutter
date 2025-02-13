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
                      child:
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Image.asset(ProjectAssets.icons.logo.path, fit: BoxFit.fill, width: 100,),

                          Image.asset(ProjectAssets.icons.logoLabel.path, fit: BoxFit.fill, width: 60,),
                          SizedBox(height: 15,),

                          AppText(text: Strings.register,color: Colors.white, size: 22, isBold: true,),

                        ])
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
                                // const SizedBox(height: 10),
                                // Row(
                                //   crossAxisAlignment: CrossAxisAlignment.center,
                                //   children: [
                                //
                                //     const SizedBox(height: 10),
                                //
                                //     AppText(text: Strings.gender, color: Colors.black, size: 15,),
                                //
                                //     const SizedBox(height: 15),
                                //
                                //     Row(
                                //       mainAxisAlignment:
                                //           MainAxisAlignment.start,
                                //       children: [
                                //         Radio(
                                //             value: 1,
                                //             groupValue: selectedGender,
                                //             onChanged: (int? value) {
                                //               selectedGender = value!;
                                //               setState(() {});
                                //             }),
                                //         AppText(
                                //             size: 14,
                                //             text: Strings.male,
                                //             color: Colors.black87),
                                //       ],
                                //     ),
                                //
                                //     const SizedBox(height: 15),
                                //
                                //     Row(
                                //       mainAxisAlignment:
                                //           MainAxisAlignment.start,
                                //       children: [
                                //         Radio(
                                //             value: 2,
                                //             groupValue: selectedGender,
                                //             onChanged: (int? value) {
                                //               selectedGender = value!;
                                //               setState(() {});
                                //             }),
                                //         AppText(
                                //             size: 14,
                                //             text: Strings.female,
                                //             color: Colors.black87),
                                //       ],
                                //     ),
                                //   ],
                                // ),
                                //
                                // const SizedBox(height: 15),


                                Row(
                                  children: [
                                    Flexible(
                                        child: CustomInputWidget(
                                            kController: uFNameTextCtrl,
                                            hintText: Strings.fName,
                                            action: TextInputAction.next,
                                            validator: (value) {
                                              if (value == null ||
                                                  value.isEmpty)
                                                return  Strings.enterValue;
                                              return null;
                                            },
                                            onSaved: (newValue) {})),

                                    const SizedBox(width: 15),

                                    Flexible(
                                        child: CustomInputWidget(
                                            kController: uLNameTextCtrl,
                                            hintText: Strings.lName,
                                            action: TextInputAction.next,
                                            validator: (value) {
                                              if (value == null || value.isEmpty)
                                                return  Strings.enterValue;
                                              return null;
                                            },
                                            onSaved: (newValue) {})),
                                  ],
                                ),


                                const SizedBox(height: 15),

                                CustomInputWidget(
                                    kController: ageTextCtrl,
                                    action: TextInputAction.next,
                                    hintText: Strings.age,
                                    validator: (value) {
                                      if (value == null || value.isEmpty)
                                        return  Strings.enterValue;
                                      return null;
                                    },
                                    keyboardType: TextInputType.number,
                                    onSaved: (newValue) {}),



                                const SizedBox(height: 15),

                                CustomInputWidget(
                                    kController: emailTextCtrl,
                                    hintText: Strings.email,
                                    action: TextInputAction.next,
                                    keyboardType: TextInputType.emailAddress,
                                    validator: (value) {
                                      if (value == null || value.isEmpty) {
                                        return  Strings.enterValue;
                                      }
                                      else if (!RegExp(r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$').hasMatch(value)) {
                                        return  Strings.enterValue;
                                      }

                                      return null;
                                    },
                                    onSaved: (newValue) {}),

                                const SizedBox(height: 15),

                                CustomInputWidget(
                                    kController: mobileTextCtrl,
                                    action: TextInputAction.next,
                                    hintText: Strings.mobile,
                                    validator: (value) {
                                      if (value == null || value.isEmpty)
                                        return  Strings.enterValue;
                                      return null;
                                    },
                                    keyboardType: TextInputType.number,
                                    onSaved: (newValue) {}),

                                const SizedBox(height: 15),



                                CustomInputWidget(
                                    kController: uPasswordTextCtrl,
                                    obscureText: true,
                                    hintText: Strings.password,
                                    action: TextInputAction.done,
                                    validator: (value) {
                                      if (value == null || value.isEmpty) return  Strings.enterValue;
                                      if (value.length<6) return  Strings.passwordLengthMsg;
                                      return null;
                                    },
                                    onSaved: (newValue) {}),

                                const SizedBox(height: 20),

                                MainButton(
                                    text: Strings.register,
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

                                const SizedBox(height: 20),
                              ]),
                        )
                    // )
                ),
              // ),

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
          margin: EdgeInsets.symmetric(vertical: 15,horizontal: 8),
          child:

          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              AppText(text: Strings.loginLbl, size: 20, color: Colors.black ),
              SizedBox(width: 5,),

              InkWell(child: AppText(text: Strings.login, size: 22, color: colorPrimary, ),
                onTap: () {
                  Get.offAndToNamed(routeLoginScreen);
                },
              ),

            ],
          )

      );
  }




}
