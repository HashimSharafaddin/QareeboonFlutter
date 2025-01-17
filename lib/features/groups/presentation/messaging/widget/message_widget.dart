import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:hajj_tracking_app/features/groups/domain/models/message_model.dart';
import 'package:hajj_tracking_app/features/groups/presentation/messaging/viewController/messaging_controller.dart';
import '../../../../../config/colors.dart';
import '../../../../../core/representation/app_texts.dart';

class MessageWidget extends StatelessWidget {
 final int viewType;
 final MessageModel messageModel;
 final MessageItemClick msgClick;

  const MessageWidget({
    required this.viewType,
    required this.messageModel,
    required this.msgClick,
    Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return


      Container(
      color: (viewType == MessagingController.inboxMsg && (messageModel.status!) == '0') ? colorPrimaryDark.withOpacity(0.05) : Colors.transparent,
      width: double.infinity,
      child:

      Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          InkWell(
            onTap: () {
              msgClick.onMsgSelected(messageModel);
            },
            child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 8, vertical: 8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.start,
                      mainAxisSize: MainAxisSize.max,
                      children: [
                        Container(
                          alignment: AlignmentDirectional.topStart,
                          width: 8, height: 8,
                          decoration: BoxDecoration(
                            color: (viewType == MessagingController.inboxMsg && (messageModel.status!) == '0') ? CupertinoColors.activeBlue : Colors.transparent,
                            borderRadius: BorderRadius.circular(50.0),
                          ),
                          // margin: EdgeInsets.symmetric(horizontal:  5),
                        ),



                        Container(
                          alignment: AlignmentDirectional.topCenter,
                          margin: EdgeInsets.symmetric(horizontal: 10),
                          // padding:  EdgeInsets.all(10),
                          width: 35, height: 35,
                          decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: Colors.white,
                              border: Border.all(color: Colors.grey, width: 0.5)),
                          child: Center(child: Icon(Icons.person, color: colorPrimary,)),
                        ),


                        AppText(
                          text: viewType == MessagingController.inboxMsg ? messageModel.fromMemberName : messageModel.toMemberName,
                          color:
                          (viewType == MessagingController.inboxMsg && (messageModel.status!) == '0') ?
                          Colors.black87 : Color(0xFF918F8F),
                          size: 14,
                          isBold: true,
                        ),

                        Expanded(child: Container()),

                        AppText(
                          text: messageModel.msgDate,
                          size: 12,
                          color: Color(0xFF918F8F),
                          isBold: false,
                        ),
                      ],
                    ),



                    Container(
                      margin: EdgeInsetsDirectional.only(start: 65),
                      // height: 45,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Expanded(
                            child: Column(
                              mainAxisSize: MainAxisSize.max,
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  messageModel.title.toString(),
                                  maxLines: 1,
                                  style: TextStyle(color: Color(0xFF918F8F), fontSize: 12, fontWeight: FontWeight.bold),
                                ),

                                SizedBox(height: 2,),

                                Text(messageModel.body.toString(), maxLines: 1, style: TextStyle(color: Color(0xFF918F8F), fontSize: 12),)
                              ],
                            ),
                          ),
                          Visibility(
                              visible: viewType == MessagingController.sentMsg,
                              child: Icon(
                                (messageModel.status!) == '0'
                                    ? Icons.mark_email_unread_rounded
                                    : Icons.mark_email_read,
                                size: 15,
                                color: Colors.green,
                              ))
                        ],
                      ),
                    ),
                  ],
                )),
          ),
          Align(
              alignment: Alignment.bottomCenter,
              child: Container(
                color: Color(0xFFEDEDED),
                height: 1,
                width: double.maxFinite,
              )),
        ],
      ),

      // ),
    );
  }
}

class MessageItemClick {
  final void Function(MessageModel) onMsgSelected;

  MessageItemClick({required this.onMsgSelected});
}
