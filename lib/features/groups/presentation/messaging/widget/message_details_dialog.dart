import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:hajj_tracking_app/features/groups/domain/models/message_model.dart';
import 'package:hajj_tracking_app/features/map/presentation/gatheringPoints/viewController/gather_point_controller.dart';
import '../../../../../config/app_dimensions.dart';
import '../../../../../config/colors.dart';
import '../../../../../config/strings.dart';
import '../../../../../core/representation/app_texts.dart';
import '../../../../../core/representation/custom_input_widget.dart';

import '../viewController/messaging_controller.dart';


class MessageDetailsDialog extends StatefulWidget {


  final MessageModel model;
  final int msgType;

  const MessageDetailsDialog({required this.model, required this.msgType, super.key});

  @override
  MessageDetailsDialogState createState() => MessageDetailsDialogState();
}

class MessageDetailsDialogState extends State<MessageDetailsDialog> {


  final titleTextCtrl = TextEditingController();
  final msgBodyTextCtrl = TextEditingController();

  @override
  void initState() {
    super.initState();

    titleTextCtrl.text = widget.model.title!;
    msgBodyTextCtrl.text = widget.model.body!;
  }


  @override
  Widget build(BuildContext context) {

    return
      Dialog(
        insetPadding: const EdgeInsets.symmetric(horizontal: 25.0, vertical: 30.0),
        child:
        Padding(padding: const EdgeInsets.all(15),
          child:
          Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
            Row(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const SizedBox(width: 5,),
                   Icon(CupertinoIcons.mail, size: 35, color: colorPrimary,),

                  // Text(Strings.messages, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),), // Localized title
                  Spacer(),


                  IconButton(
                    icon: Icon(CupertinoIcons.clear_circled, size: 25, color: Colors.black),
                    onPressed: () {
                      Navigator.pop(context); // Close the bottom sheet
                    },
                  ),

                  const SizedBox(width: 5,),

                ]
            ),


              SizedBox(height: AppDimensions.getHeight(context, 2),),



              Padding(
                padding: EdgeInsets.all(10),
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [



                    Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        AppText(
                            text: widget.msgType == MessagingController.inboxMsg ? '${Strings.from} : ' : '${Strings.to} : ',
                            size: 14,
                            color: Colors.grey),

                        SizedBox(width: 4,),

                        Flexible(
                          child: AppText(
                              text: widget.msgType == MessagingController.inboxMsg ? widget.model.fromMemberName : widget.model.toMemberName,
                              size: 16,
                              color: Colors.black),
                        ),
                        
                        Expanded(child: Container()),

                      ],
                    ),


                    SizedBox(height: AppDimensions.getHeight(context, 1.5),),


                    



                    SizedBox(height: AppDimensions.getHeight(context, 2.5),),



                    CustomInputWidget(
                        keyboardType: TextInputType.text,
                        kController: titleTextCtrl,
                        topLabel: Strings.msgTitle,
                        action: TextInputAction.next,
                        isEditable: false,
                        onSaved: (newValue) {}),

                    SizedBox(height: AppDimensions.getHeight(context, 2),),

                    CustomInputWidget(
                      kController: msgBodyTextCtrl,
                      topLabel: Strings.msgContent,
                      maxLines: 5,
                      isEditable: false,
                      validator: (value) {
                        if(value==null||value.isEmpty) return  Strings.enterValue;
                        return null;
                      },
                      onSaved: (newValue) {},
                    ),

                    SizedBox(height: AppDimensions.getHeight(context, 2),),
                  ]
              )
              ),
            ],
          ),
        )
    );
  }

}

