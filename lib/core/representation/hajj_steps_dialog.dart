import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hajj_tracking_app/config/colors.dart';
import 'package:hajj_tracking_app/features/groups/domain/models/hajj_steps_model.dart';

import '../../config/strings.dart';
import '../../utils/common_methods.dart';
import 'app_texts.dart';

class HajjStepsDialog extends StatelessWidget {
  final String groupType;
  final String currentStep;

  const HajjStepsDialog({super.key, required this.groupType, required this.currentStep});

  @override
  Widget build(BuildContext context) {
    return Dialog(
      insetPadding: const EdgeInsets.symmetric(horizontal: 25.0, vertical: 30.0),
      alignment: AlignmentDirectional.center,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(10),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Row(
              children: [
                Container(
                    margin: const EdgeInsets.symmetric(horizontal: 10),
                    padding: const EdgeInsets.all(8),
                    child: AppText(size: 16, text: tr(Strings.currentStep), color: colorPrimary,)
                ),
                Expanded(child: Container()),

                IconButton(
                  icon: Icon(CupertinoIcons.clear_circled, size: 25, color: Colors.black),
                  onPressed: () {
                    Navigator.pop(context); // Close the bottom sheet
                  },
                )

              ],
            ),

            SizedBox(height: 10),

            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: _buildParents(getStepsListByGroup(groupType, currentStep))),

            SizedBox(height: 10),
          ],
        ),
      ),
    );
  }



  Widget treeItem(HajjStepsModel treeItem, bool selectedItem) {
    var paddingStart = int.tryParse(treeItem.order!)! * 25.0;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Container(
          padding: EdgeInsetsDirectional.only(start: 5),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              CircleAvatar(
                radius: 13,
                backgroundColor: treeItem.isDoneFlag == '1' ? Colors.lightGreenAccent  : (treeItem.isCurrent == '1' ? Colors.green : Colors.grey.shade300),
                child:
                treeItem.isDoneFlag == '1' ? Icon(Icons.check, color: Colors.white): AppText(text: treeItem.order!, size: 10,),
              ),
              treeItem.isLastFlag == '0' ?
              Container(
                height: 10,
                margin: EdgeInsets.symmetric(vertical: 4),
                width: 1,
                color: Colors.grey.shade300) : Container()
            ],
          ),
        ),

        const SizedBox(width: 20,),

        AppText(
            size: 13,
            text: tr(treeItem.name ?? ''),
            color: Colors.black,
            isBold: treeItem.isCurrent == '1'),
      ],
    );
  }

  List<Widget> _buildParents(List<HajjStepsModel> list) {
    return List.generate(list.length, (index) => treeItem(list[index], false));
  }

  List<HajjStepsModel> getStepsListByGroup(String groupType, String current) {
    List<HajjStepsModel> list = [];
    List<HajjStepsModel> listAll = getStepsList();
    list.assignAll(listAll.toList().where((element) => element.type == groupType).toList());

    for (HajjStepsModel model in list) {
      var odrd = double.tryParse(model.order!);
      var crnt = double.tryParse(current);

      if (odrd == crnt) {
        model.isDoneFlag = '0';
        model.isCurrent = '1';
      } else if (odrd! > crnt!) {
        model.isDoneFlag = '0';
        model.isCurrent = '0';
      } else if (odrd < crnt) {
        model.isDoneFlag = '1';
        model.isCurrent = '0';
      }
    }
    return list;
  }
}
