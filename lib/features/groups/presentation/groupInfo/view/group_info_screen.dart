 import 'dart:convert';
import 'dart:typed_data';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hajj_tracking_app/config/colors.dart';
import 'package:hajj_tracking_app/core/representation/hajj_steps_dialog.dart';
import 'package:hajj_tracking_app/features/groups/presentation/groupInfo/widget/member_list_item_widget.dart';
 import '../../../../../config/strings.dart';
import '../../../../../core/representation/app_texts.dart';
import '../../../../../core/representation/battery_icon.dart';
import '../../../../../core/representation/qr_code_dialog.dart';
import '../../../../../utils/common_methods.dart';
import '../../../../map/domain/models/current_location.dart';
import '../viewController/group_info_controller.dart';



class GroupInfoScreen extends StatefulWidget {
  const GroupInfoScreen({super.key});

  @override
  GroupInfoScreenState createState() => GroupInfoScreenState();
}

class GroupInfoScreenState extends State<GroupInfoScreen> {

  GroupInfoController ctrl = Get.find();
  Uint8List? qrCodeImage;


  @override
  void initState() {
     super.initState();
     ctrl.groupData.listen((p0) {
       if(p0!=null){
         setState(() {
           qrCodeImage =  base64Decode(p0.qrCode!);
         });
       }
     });
  }


  @override
  void dispose() {
    super.dispose();
  }


  @override
  Widget build(BuildContext context) {
    return
      Scaffold(
        appBar: AppBar(
          title: AppText(text: Strings.groupInfo, size: 22, color: Colors.white),
          leading: IconButton(
            color: Colors.white,
            icon: const Icon(Icons.arrow_back_ios_rounded),
            onPressed: () {
              Get.back();
            },
          ),
        ),

        body:
          Stack(
            children: [
              Container(
                  padding: EdgeInsets.all(10),
                  child:
                  Obx(() =>
                  ctrl.groupData.value!=null?
                  ListView(
                      children: [
                        SizedBox(height: 10),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Expanded(child:  AppText(text: ctrl.groupData.value!.gName, size: 18, color: Colors.black)),


                            Container(
                              height: 45,
                              width: 45,
                              padding: EdgeInsets.all(4),
                              decoration: BoxDecoration(borderRadius: BorderRadius.circular(8), color: colorPrimaryDark),
                              child:
                              IconButton(
                                  padding: EdgeInsets.zero,
                                  icon: Icon(Icons.qr_code_2_rounded, color: Colors.white,),
                                  onPressed: () {
                                    if(ctrl.groupData.value!=null){
                                      Get.dialog(
                                        QrCodeDialog(qrData: ctrl.groupData.value!.qrCode!),
                                        transitionCurve: Curves.easeInBack,
                                      );
                                    }
                                  })
                            ),

                            SizedBox(width: 10),

                          ],
                        ),

                        SizedBox(height: 20,),



                        Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            AppText(text: '${Strings.circleArea} : ' , size: 14, color: Colors.grey),
                            SizedBox(width: 4,),
                            AppText(text:  '${ctrl.groupData.value!.circleArea } ${Strings.meter}', size: 14, color: Colors.black),
                          ],
                        ),

                         SizedBox(height: 20,),


                        Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            AppText(text: '${Strings.groupTypeName} : ' , size: 14, color: Colors.grey),
                            SizedBox(width: 4,),
                            AppText(text:  '${ctrl.groupData.value!.groupTypeName }', size: 14, color: Colors.black),
                          ],
                        ),


                         SizedBox(height: 15,),


                        Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            AppText(text: '${Strings.currentStep} : ' , size: 14, color: Colors.grey),
                            const SizedBox(width: 4,),
                            AppText(
                                text: getCurrentGroupStepName(int.tryParse(ctrl.groupData.value!.currentStep!)!,ctrl.groupData.value!.groupType!),
                                size: 14, color: Colors.black),

                            SizedBox(width: 15,),

                            IconButton(
                              padding: EdgeInsets.zero,
                                icon: const Icon(Icons.info, color: colorPrimary,),
                                onPressed: () {
                                  Get.dialog(
                                    HajjStepsDialog(
                                        groupType:ctrl.groupData.value!.groupType! ,
                                        currentStep: ctrl.groupData.value!.currentStep!),
                                    transitionCurve: Curves.easeInBack,
                                  );
                                }),

                            Spacer(),

                          ],
                        ),


                        SizedBox(height: 15,),

                        Divider(color: colorPrimary1,thickness: 1,height: 1,),

                        Padding(
                            padding: EdgeInsets.symmetric(vertical: 15),
                            child: AppText(text: Strings.members, size: 16, color: Colors.black)),
                        ctrl.membersList.isNotEmpty?
                        Column(children: getMembersWidget(ctrl.membersList)):Container()
                      ]
                  ) : Container(),
                  )
              ),


              Obx(() => Visibility(
                  visible: ctrl.isDataLoading.value,
                  child: Center(child: CircularProgressIndicator(color: Colors.green,)))
              )
            ],
          )
    );
  }



 List<Widget> getMembersWidget(List<CurrentLocationModel> list){
    return List.generate(list.length, (index) => MemberItemListWidget(model: list[index]));
  }

}

