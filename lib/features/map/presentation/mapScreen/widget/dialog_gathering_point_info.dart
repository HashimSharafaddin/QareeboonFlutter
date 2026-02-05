import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hajj_tracking_app/config/colors.dart';
import 'package:hajj_tracking_app/features/map/domain/models/gathering_point.dart';
import 'package:hajj_tracking_app/features/map/presentation/mapScreen/viewController/map_scrn_controller.dart';
import '../../../../../config/app_dimensions.dart';
import '../../../../../config/strings.dart';
import '../../../../../core/representation/app_texts.dart';
import '../../../../../core/representation/custom_input_widget.dart';
import '../../../../../core/representation/main_button.dart';

class GatheringPointDataDialog extends  StatefulWidget {


  final GatheringPointModel model;
  final bool isCreator;

  const GatheringPointDataDialog({super.key, required this.model, required this.isCreator});

  @override
  GatheringPointDataDialogState createState() => GatheringPointDataDialogState();
}

class GatheringPointDataDialogState extends State<GatheringPointDataDialog> {

  MapScreenController ctrl = Get.find();




  final nameTextCtrl = TextEditingController();
  final descTextCtrl = TextEditingController();
  final timeTextCtrl = TextEditingController();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ctrl.isDataSuccess.listen((p0) {
        if (p0 && mounted) {
          Navigator.pop(context);
        }
      });
    });

    timeTextCtrl.text =widget.model.gatheringDate!;
    nameTextCtrl.text =widget.model.pName!;
    descTextCtrl.text =widget.model.pDescription!;
  }


  @override
  Widget build(BuildContext context) {
    return Dialog(
      insetPadding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 5.0),
      alignment: AlignmentDirectional.center,
      shape: RoundedRectangleBorder(side: const BorderSide(color: Colors.white), borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: EdgeInsets.all(10),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: double.infinity,
              padding: EdgeInsets.symmetric(horizontal: 5),
              child: Row(
                children: [
                  AppText(size: 16, text: tr(Strings.gatheringPoint), color: colorPrimary, isBold: true,),
                  Expanded(child: Container()),
                  IconButton(
                      icon: Icon(CupertinoIcons.clear_circled, size: 25, color: Colors.black),
                      onPressed: () {Navigator.pop(context); // Close the bottom sheet
                      })
                ],
              ),
            ),


            SizedBox(height: AppDimensions.getHeight(context, 2),),

            CustomInputWidget(
                kController: nameTextCtrl,
                topLabel: tr(Strings.pointName),
                isEditable: false,
                onSaved: (newValue) {}),

            SizedBox(height: AppDimensions.getHeight(context, 2),),



            CustomInputWidget(
                kController: descTextCtrl,
                topLabel: tr(Strings.description),
                isEditable: false,
                onSaved: (newValue) {}),


            SizedBox(height: AppDimensions.getHeight(context, 1),),



            CustomInputWidget(
                kController: timeTextCtrl,
                topLabel: tr(Strings.time),
                isEditable: false,
                onSaved: (newValue) {}),


            SizedBox(height: AppDimensions.getHeight(context, 2),),



            widget.isCreator?

            Obx(() =>

                Padding(padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 10),
                    child:
                    ctrl.isDataLoading.value?
                    CircularProgressIndicator():
                    MainButton(
                        text: tr(Strings.confirmGatheringMembers),
                        onTap: () {
                          ctrl.updateGatherPoint(widget.model.id!);
                        }
                    )
                )
            ) :Container()


          ],
        ),
      ),
    );
  }



}
