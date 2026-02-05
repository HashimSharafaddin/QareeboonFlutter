import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:hajj_tracking_app/config/app_routes.dart';
import 'package:hajj_tracking_app/config/gen/assets.gen.dart';
import 'package:hajj_tracking_app/core/representation/app_texts.dart';
import 'package:hajj_tracking_app/core/representation/custom_input_widget.dart';
import 'package:hajj_tracking_app/core/representation/language_picker_dialog.dart';
import 'package:hajj_tracking_app/core/representation/main_button.dart';
import '../../../../../config/colors.dart';
import '../../../../../config/strings.dart';
import '../viewController/login_controller.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  LoginScreenState createState() => LoginScreenState();
}

class LoginScreenState extends State<LoginScreen> {
  final LoginController controller = Get.find();

  final _formKey = GlobalKey<FormState>();
  var uNameTextCtrl = TextEditingController();
  var uPasswordTextCtrl = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: LayoutBuilder(builder: (context, constraints) {
        return Container(
          decoration: BoxDecoration(
              image: DecorationImage(image: AssetImage(ProjectAssets.icons.mapBg.path), fit: BoxFit.fitHeight),
              color: Colors.white.withOpacity(0.9)),
          child: ListView(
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
                            // padding: EdgeInsets.zero,
                            icon: const Icon(Icons.language, color: Colors.white, size: 28),
                            onPressed: () => showLanguagePickerDialog(context),
                          ),
                        ),



                        Image.asset(ProjectAssets.icons.logo.path, fit: BoxFit.fill, width: 100,),


                        // Image.asset(
                        //   ProjectAssets.icons.logoLabel.path,
                        //   fit: BoxFit.fill,
                        //   width: 60,
                        // ),

                        SizedBox(height: 5,),

                        AppText(
                          text: tr(Strings.login),
                          color: Colors.white,
                          size: 22,
                          isBold: true,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              SizedBox(height: 5,),
              Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                  child: Form(
                    key: _formKey,
                    child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          CustomInputWidget(
                              kController: uNameTextCtrl,
                              keyboardType: TextInputType.emailAddress,
                              prefixIcon: Icon(
                                Icons.person,
                                color: Colors.black,
                              ),
                              hintText: tr(Strings.emailOrMobile),
                              validator: (value) {
                                if (value == null || value.isEmpty)
                                  return tr(Strings.enterValue);
                                return null;
                              },
                              onSaved: (newValue) {}),
                          SizedBox(
                            height: 20,
                          ),
                          CustomInputWidget(
                              kController: uPasswordTextCtrl,
                              obscureText: true,
                              prefixIcon: Icon(
                                Icons.lock,
                                color: Colors.black,
                              ),
                              hintText: tr(Strings.password),
                              validator: (value) {
                                if (value == null || value.isEmpty)
                                  return tr(Strings.enterValue);
                                return null;
                              },
                              onSaved: (newValue) {}),
                          SizedBox(
                            height: 25,
                          ),
                          MainButton(
                              text: tr(Strings.login),
                              onTap: () {
                                if (_formKey.currentState!.validate()) {
                                  FocusManager.instance.primaryFocus?.unfocus();
                                  controller.doLogin(
                                      uNameTextCtrl.text,
                                      uNameTextCtrl.text,
                                      uPasswordTextCtrl.text);
                                }
                              }),
                          const SizedBox(height: 40,),

                          footerWidget(),

                        ]

                    ),
                  )),
            ],
          ),
        );
      }),
    );
  }

  footerWidget() {
    return Container(
        margin: EdgeInsets.symmetric(vertical: 15, horizontal: 8),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          color: Colors.white.withOpacity(0.8)
        ),
        padding: EdgeInsets.all(10),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            AppText(
              text: tr(Strings.registerLbl),
              size: 18,
              color: Colors.black,
            ),
            SizedBox(width: 5,),
            InkWell(
              child: AppText(
                text: tr(Strings.register),
                size: 20,
                color: colorPrimary,
              ),
              onTap: () {
                Get.offAndToNamed(routeRegisterScreen);
              },
            ),
          ],
        ));
  }
}

class CurvedBackground extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: Size(MediaQuery.of(context).size.width, 300),
      painter: ReversedCurvesPainter(),
    );
  }
}

class ReversedCurvesPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    Paint paint = Paint()
      ..color = Color(0xFFB9E9BE); // Set the background color

    Path path = Path();
    path.moveTo(0, size.height * 0.85); // Start point
    path.quadraticBezierTo(
      size.width * 0.25,
      size.height * 0.7, // Left curve
      size.width * 0.5,
      size.height * 0.85, // Middle point
    );
    path.quadraticBezierTo(
      size.width * 0.75,
      size.height, // Right curve
      size.width,
      size.height * 0.85, // End point
    );
    path.lineTo(size.width, 0);
    path.lineTo(0, 0);
    path.close();

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) {
    return false;
  }
}
