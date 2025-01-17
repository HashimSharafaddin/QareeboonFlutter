import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hajj_tracking_app/config/colors.dart';
import 'package:hajj_tracking_app/utils/shared_prefrences_helper.dart';
import '../../../../../config/app_routes.dart';
import '../../../../../config/strings.dart';
import '../../../../../core/representation/app_texts.dart';
import '../../../../../core/representation/custom_input_widget.dart';
import '../../../../../core/representation/main_button.dart';
import '../viewController/profile_controller.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});


  @override
  ProfileScreenState createState() => ProfileScreenState();

}


class ProfileScreenState extends State<ProfileScreen> {
  final ProfileController ctrl = Get.find();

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

    if(user!=null){
      uFNameTextCtrl.text = user.firstName ?? '';
      uLNameTextCtrl.text = user.lastName ?? '';
      mobileTextCtrl.text = user.mobile ?? '';
      emailTextCtrl.text = user.email ?? '';
      ageTextCtrl.text = user.age ?? '';
    }
  }


  @override
  Widget build(BuildContext context) {

    return
      Scaffold(
          backgroundColor: Colors.white,
          appBar: AppBar(
            title: AppText(text: Strings.accountInfo, size: 22, color: Colors.white),
            leading: IconButton(
              color: Colors.white,
              icon: const Icon(Icons.arrow_back_ios_rounded),
              onPressed: () {Get.back();},
            ),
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
                              topLabel: Strings.fName,
                              isEditable: isEdit,
                              validator: (value) {
                                if (value == null ||
                                    value.isEmpty)
                                  return  Strings.enterValue;
                                return null;
                              },
                              onSaved: (newValue) {}),

                          SizedBox(height: 15),

                          CustomInputWidget(
                              kController: uLNameTextCtrl,
                              topLabel: Strings.lName,
                              isEditable: isEdit,
                              validator: (value) {
                                if (value == null ||
                                    value.isEmpty)
                                  return  Strings.enterValue;
                                return null;
                              },
                              onSaved: (newValue) {}),

                          const SizedBox(height: 15),

                          CustomInputWidget(
                              kController: mobileTextCtrl,
                              topLabel: Strings.mobile,
                              isEditable: isEdit,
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
                              topLabel: Strings.email,
                              isEditable: isEdit,
                              validator: (value) {
                                if (value == null || value.isEmpty)
                                  return  Strings.enterValue;
                                return null;
                              },
                              keyboardType: TextInputType.number,
                              onSaved: (newValue) {}),

                          const SizedBox(height: 15),
                          
                          CustomInputWidget(
                              kController: ageTextCtrl,
                              topLabel: Strings.age,
                              isEditable: isEdit,
                              validator: (value) {
                                if (value == null || value.isEmpty)
                                  return  Strings.enterValue;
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
            text: Strings.logOut,
            onTap: () {
              deleteExistUser();
              Get.offAndToNamed(routeLoginScreen);
            })


    // isEdit?
    // Row(
    //   children: [
    //     Flexible(child:
    //     MainButton(
    //       color: colorPrimary,
    //       text: Strings.save,
    //       onTap: () {
    //
    //         if(_formKey.currentState!.validate()){
    //
    //         }
    //
    //       })
    //     ),
    //
    //
    //     SizedBox(width: 15,),
    //
    //     Flexible(child:
    //     MainButton(
    //       color: colorPrimaryDark,
    //       text: 'الغاء',
    //       onTap: () {
    //         setState(() {
    //           isEdit = false;
    //         });
    //         _defineUserDataFields();
    //
    //       })
    //     ),
    //
    //
    //
    //   ],
    // )
    // :
    // Row(
    //   children: [
    //     Flexible(child:
    //     MainButton(
    //         color: Colors.red,
    //         text: Strings.logOut,
    //         onTap: () {
    //
    //           deleteExistUser();
    //           Get.offAndToNamed(routeLoginScreen);
    //
    //
    //         })
    //     ),
    //
    //
    //     SizedBox(width: 15,),
    //
    //     Flexible(child:
    //     MainButton(
    //         color: colorPrimaryDark,
    //         text: 'تعديل',
    //         onTap: () {
    //
    //           setState(() {
    //             isEdit = true;
    //           });
    //
    //
    //         })
    //     ),
    //
    //
    //
    //   ],
    // )
    //
    );

  }



}
