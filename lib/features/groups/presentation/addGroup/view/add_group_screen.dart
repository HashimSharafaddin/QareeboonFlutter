import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hajj_tracking_app/config/colors.dart';
import '../../../../../config/app_dimensions.dart';
import '../../../../../config/strings.dart';
import '../../../../../core/representation/app_texts.dart';
import '../../../../../core/representation/custom_input_widget.dart';
import '../../../../../core/representation/main_button.dart';
import '../viewController/add_group_controller.dart';


class AddGroupScreen extends StatefulWidget {
  const AddGroupScreen({super.key});

  @override
  AddGroupScreenState createState() => AddGroupScreenState();

}


class AddGroupScreenState extends State<AddGroupScreen> {

  AddGroupController ctrl = Get.find();
  int selectedGroupType = 1;


  @override
  void initState() {
     super.initState();
  }

  @override
  void dispose() {
    super.dispose();
  }


  @override
  Widget build(BuildContext context) {
    return
      Scaffold(
          backgroundColor: Colors.white,
          appBar: AppBar(
            title: Text(tr(Strings.addGroup)),
            leading: IconButton(
              color: Colors.white,
              icon: const Icon(Icons.arrow_back_ios_rounded),
              onPressed: () {
                Get.back();
              },
            ),
            elevation: 0,
          ),

          body: SafeArea(
            child:
            Stack(
              children: [
                screenBody(context)
                ],
            )),


    );
  }







  final _formKey = GlobalKey<FormState>();


  var groupNameTextCtrl = TextEditingController();
  var groupDescTextCtrl = TextEditingController();
  var groupCircleAreaTextCtrl = TextEditingController();


  screenBody(BuildContext context){

    return
      // Expanded(
      //   child:
      Form(
          key: _formKey,
          child: ListView(
              padding: const EdgeInsets.symmetric(vertical: 10,horizontal: 20),
              scrollDirection: Axis.vertical,
              children: [



                const SizedBox(height: 10),
                Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [

                    const SizedBox(height: 10),

                    AppText(text: tr(Strings.groupTypeName), color: Colors.black, size: 15,),

                    const SizedBox(height: 15),

                    Row(
                      children: [

                        Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Radio(
                                value: 1,
                                groupValue: selectedGroupType,
                                fillColor: MaterialStateColor.resolveWith((states) => colorPrimary),
                                onChanged: (int? value) {
                                  selectedGroupType = value!;
                                  setState(() {});
                                }),
                            AppText(size: 14, text: tr(Strings.ritualHajj), color: Colors.black87),
                          ],
                        ),

                        const SizedBox(width: 10),

                        Row(
                          mainAxisAlignment:
                          MainAxisAlignment.start,
                          children: [
                            Radio(
                                value: 2,
                                groupValue: selectedGroupType,
                                fillColor: MaterialStateColor.resolveWith((states) => colorPrimary),
                                onChanged: (int? value) {
                                  selectedGroupType = value!;
                                  setState(() {});
                                }),
                            AppText(
                                size: 14,
                                text: tr(Strings.ritualUmrah),
                                color: Colors.black87),
                          ],
                        ),
                      ],
                    )


                  ],
                ),

                const SizedBox(height: 15),




                CustomInputWidget(
                    keyboardType: TextInputType.text,
                    kController: groupNameTextCtrl,
                    action: TextInputAction.next,
                    hintText: tr(Strings.groupName),
                    validator: (value) {
                      if(value==null || value.isEmpty) {return tr(Strings.enterValue);}
                      return null;
                    },
                    onSaved: (newValue) {}),

                SizedBox(height: AppDimensions.getHeight(context, 1),),



                // CustomInputWidget(
                //     kController: groupDescTextCtrl,
                //     keyboardType: TextInputType.text,
                //     action: TextInputAction.next,
                //     hintText: tr(Strings.description),
                //     validator: (value) {
                //       if(value==null || value.isEmpty) {return tr(Strings.enterValue);}
                //       return null;
                //     },
                //     onSaved: (newValue) {}),
                //
                // SizedBox(height: AppDimensions.getHeight(context, 1),),



                CustomInputWidget(
                    keyboardType: TextInputType.number,
                    action: TextInputAction.done,
                    hintText: tr(Strings.circleArea),
                    kController: groupCircleAreaTextCtrl,
                    validator: (value) {
                      if(value==null || value.isEmpty) {return tr(Strings.enterValue);}
                      return null;
                    },
                    onSaved: (newValue) {}),

                SizedBox(height: AppDimensions.getHeight(context, 3),),



                MainButton(
                    text: tr(Strings.save),
                    onTap: () {

                      if(_formKey.currentState!.validate()){
                        ctrl.startAddNewGroup(
                            groupNameTextCtrl.text,
                            "",
                            groupCircleAreaTextCtrl.text,
                          selectedGroupType.toString()
                        );
                      }

                    }),

                SizedBox(height: AppDimensions.getHeight(context, 1),),


              ]
          )
      );

  }

}

